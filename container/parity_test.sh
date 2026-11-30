#!/usr/bin/env bash
set -euo pipefail

if [[ "$#" -ne 2 ]]; then
  printf '%s\n' 'Usage: container/parity_test.sh <application-image> <canonical-omix-module-dir>' >&2
  exit 2
fi

script_dir="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
project_dir="$(CDPATH= cd -- "${script_dir}/.." && pwd)"
application_image="$1"
canonical_module_dir="$2"
runtime_image="${GENE_BOXPLOTS_CANONICAL_RUNTIME:-ghcr.io/nidap-community/omix-r-visualization@sha256:1d9f453b49412aa05e9d3420cd4b1b4ea0beac4923cb40572af38b0ae2a46830}"
test -d "${canonical_module_dir}" || { printf 'Canonical module directory does not exist: %s\n' "${canonical_module_dir}" >&2; exit 2; }

parity_root="$(mktemp -d "${TMPDIR:-/tmp}/gene-boxplots-parity.XXXXXX")"
standalone_output="${parity_root}/standalone"
canonical_output="${parity_root}/canonical"
mkdir -p "${canonical_output}"

"${script_dir}/run_docker.sh" "${application_image}" "${project_dir}/test_data" "${standalone_output}" \
  --expression_table /data/expression.tsv --metadata_table /data/sample_metadata.tsv \
  --deg_table /data/deg_results.tsv --genes GeneA --gene_column GeneName \
  --sample_column Sample --category_column Group --statistics_mode precomputed_deg \
  --output_dir /output

docker run --rm --platform "${DOCKER_PLATFORM:-linux/amd64}" --workdir /output \
  --user "$(id -u):$(id -g)" \
  --mount "type=bind,src=$(CDPATH= cd -- "${canonical_module_dir}" && pwd -P),dst=/omix/OMIX-Gene-Boxplots,readonly" \
  --mount "type=bind,src=${project_dir}/test_data,dst=/data,readonly" \
  --mount "type=bind,src=${canonical_output},dst=/output" \
  --entrypoint Rscript "${runtime_image}" --vanilla /omix/OMIX-Gene-Boxplots/scripts/run_gene_boxplots.R \
  --expression_table /data/expression.tsv --metadata_table /data/sample_metadata.tsv \
  --deg_table /data/deg_results.tsv --genes GeneA --gene_column GeneName \
  --sample_column Sample --category_column Group --statistics_mode precomputed_deg --output_dir /output

cmp "${standalone_output}/tables/gene_boxplot_statistics.csv" "${canonical_output}/gene_boxplot_statistics.csv"
cmp "${standalone_output}/tables/gene_boxplot_expression_long.csv" "${canonical_output}/gene_boxplot_expression_long.csv"
cmp "${standalone_output}/tables/gene_boxplot_run_summary.csv" "${canonical_output}/gene_boxplot_run_summary.csv"

for scenario in standard generic; do
if [[ "${scenario}" == generic ]]; then
  metadata=paired-generic-metadata.tsv
  categories=Before,After
else
  metadata=paired-metadata.tsv
  categories=Tumor,Normal
fi
for method in paired-t-test paired-wilcoxon; do
paired_standalone="${parity_root}/${scenario}-${method}-standalone"
paired_canonical="${parity_root}/${scenario}-${method}-canonical"
mkdir -p "${paired_canonical}"
paired_args=(--expression_table /data/paired-expression.tsv --metadata_table "/data/${metadata}"
  --genes GeneA,GeneB --categories "${categories}" --statistics_mode within_plot
  --donor_matching req --statistical_method "${method}" --pvalue_type adjusted
  --connect_pairs true --show_pair_subtitle true --image_dpi 60 --output_dir /output)
"${script_dir}/run_docker.sh" "${application_image}" "${project_dir}/test_data" "${paired_standalone}" "${paired_args[@]}"
docker run --rm --platform "${DOCKER_PLATFORM:-linux/amd64}" --workdir /output \
  --user "$(id -u):$(id -g)" \
  --mount "type=bind,src=$(CDPATH= cd -- "${canonical_module_dir}" && pwd -P),dst=/omix/OMIX-Gene-Boxplots,readonly" \
  --mount "type=bind,src=${project_dir}/test_data,dst=/data,readonly" \
  --mount "type=bind,src=${paired_canonical},dst=/output" \
  --entrypoint Rscript "${runtime_image}" --vanilla /omix/OMIX-Gene-Boxplots/scripts/run_gene_boxplots.R "${paired_args[@]}"
for file in gene_boxplot_statistics.csv gene_boxplot_expression_long.csv gene_boxplot_run_summary.csv \
  gene_boxplot_donor_pairs.csv gene_boxplot_donor_selection_audit.csv gene_boxplot_donor_matching_summary.csv; do
  cmp "${paired_standalone}/tables/${file}" "${paired_canonical}/${file}"
  grep -Fq "\"path\": \"tables/${file}\"" "${paired_standalone}/run_manifest.json"
done
for file in 001_GeneA.png 002_GeneB.png; do
  test -s "${paired_standalone}/figures/gene_boxplots/${file}"
  test -s "${paired_canonical}/gene_boxplots/${file}"
  cmp "${paired_standalone}/figures/gene_boxplots/${file}" "${paired_canonical}/gene_boxplots/${file}"
done
done
done
invalid_input="${parity_root}/invalid-input"
invalid_output="${parity_root}/invalid-output"
mkdir -p "${invalid_input}"
cp "${project_dir}/test_data/paired-expression.tsv" "${invalid_input}/expression.tsv"
awk 'BEGIN {FS=OFS="\t"} NR==2 {$3="NA"} {print}' \
  "${project_dir}/test_data/paired-generic-metadata.tsv" > "${invalid_input}/metadata.tsv"
if "${script_dir}/run_docker.sh" "${application_image}" "${invalid_input}" "${invalid_output}" \
  --expression_table /data/expression.tsv --metadata_table /data/metadata.tsv \
  --genes GeneA,GeneB --categories Before,After --statistics_mode within_plot \
  --donor_matching required --output_dir /output; then
  printf '%s\n' 'Missing donor ID unexpectedly succeeded' >&2
  exit 1
fi
test ! -e "${invalid_output}/run_manifest.json"
printf 'Canonical/standalone Gene Boxplots parity passed: %s\n' "${parity_root}"
