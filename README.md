# Gene Boxplots

`gene-boxplots` is a portable application component for plotting selected
genes across declared sample groups. It is derived from the canonical
[OMIX Gene Boxplots](https://github.com/NIDAP-Community/OMIX/tree/main/modules/OMIX-Gene-Boxplots)
module at a pinned source commit; see [OMIX_MODULE_SOURCE.md](OMIX_MODULE_SOURCE.md).

## Status

The existing independent-group application is deployed in OncoChat. The
1.1.0 paired revision is local development pending build/publication and
OncoChat deployment. No paired capability is implied by the older image.

## Input contract

The canonical interface requires a normalized continuous gene-by-sample
expression table, aligned sample metadata, and one or more gene identifiers.
Raw integer counts are not valid direct input. For OncoChat, the normalized
matrix will be a declared workflow artifact derived from the approved database
source.

The default `within_plot` statistics mode calculates comparisons from the
supplied normalized expression across the selected groups. Provide a
compatible DEG result table and explicitly choose `precomputed_deg` when
model-consistent DEG results, rather than independent within-plot tests, are
intended. Choose `none` to skip statistical testing. The application entrypoint keeps
`within_plot` as its default; direct canonical R/CLI calls retain
`precomputed_deg` and should specify `within_plot` for paired tests.

## Local CLI

```bash
Rscript entrypoint.R \
  --expression_table test_data/expression.tsv \
  --metadata_table test_data/sample_metadata.tsv \
  --genes GeneA \
  --gene_column GeneName \
  --sample_column Sample \
  --category_column Group \
  --statistics_mode within_plot \
  --output_dir results/example
```

The canonical interface and parameter definitions are in
[schemas/interface.yml](schemas/interface.yml). A successful application run
writes a self-describing bundle:

```text
<output_dir>/
├── RUN_METADATA.md
├── run_manifest.json
├── tables/
│   ├── gene_boxplot_expression_long.csv
│   ├── gene_boxplot_run_summary.csv
│   └── gene_boxplot_statistics.csv
├── figures/gene_boxplots/<gene>.png
└── logs/sessionInfo.txt
```

## Container status

The application image will build from the pinned OMIX `r-visualization` runtime
for `linux/amd64`. The helper uses the standard read-only `/data` and writable
`/output` mount contract. Publication is intentionally deferred until source
parity, container, representative-data, and OncoChat acceptance gates pass.

## Donor-paired tumor/normal comparisons (1.1.0)

For TCGA primary tumors versus solid-tissue normals, explicitly request
`statistics_mode=within_plot` and `donor_matching=required`. Metadata needs
`donor_id`, `project_id`, and text `sample_type_code` (`01`/`11`) alongside
the sample and category columns. Supply exactly two categories in the desired
display/contrast order. The first policy supports one project only; it does
not generalize these tissue codes to other datasets or repeated visits.

The application requires unique gene/sample identities and finite expression
for the complete requested gene panel before matching donors. It rejects
multiple eligible samples per donor/tissue rather than selecting arbitrarily.
Unmatched donors and incomplete panels are recorded in the selection audit.
At least `minimum_samples_per_category` pairs must remain (default three).

`statistical_method=auto` resolves to a two-sided paired Wilcoxon signed-rank
test for matched data and ANOVA for independent data. Select `paired-t-test`
explicitly when a paired-mean analysis is appropriate. The Wilcoxon path uses
`exact=FALSE, correct=TRUE` for consistent handling of ties/zero differences;
its null concerns the paired-difference distribution symmetric about zero.
All-zero differences or non-estimable tests return a status and missing p-value,
never a fabricated significance result. No test is selected by its p-value.

Multiple-testing adjustment defaults to BH across the full requested gene
panel for this one paired contrast, including non-estimable hypotheses in the
family size. Raw p-values remain the default display; choose
`pvalue_type=adjusted` to display the adjusted value. The effect summaries are
mean/median donor differences, group1 minus group2; they are not raw-count fold
changes. Precomputed DEG annotations are not accepted in this matched mode.

`connect_pairs=true` joins each donor's two observations. Points use matching
horizontal offsets so lines meet their endpoints, with no vertical jitter.
The plot retains all selected observations. `statistics_mode=none` now truly
skips statistical testing, including in the existing independent workflow.

Additional matched outputs: `gene_boxplot_donor_pairs.csv`,
`gene_boxplot_donor_selection_audit.csv`, and
`gene_boxplot_donor_matching_summary.csv`. The long expression table includes
donor/project/tissue identity. Selection/QC exclusions before input preparation
remain the caller's responsibility.

```bash
Rscript scripts/run_gene_boxplots.R \
  --expression_table /path/to/expression.tsv \
  --metadata_table /path/to/metadata.tsv \
  --genes CD8A,STC1 --categories Primary_tumor,Solid_tissue_normal \
  --statistics_mode within_plot --donor_matching required \
  --statistical_method paired-wilcoxon --connect_pairs true \
  --y_axis_label 'TMM log2CPM' --output_dir /path/to/results
```

Method references: [R Wilcoxon documentation](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/wilcox.test.html)
and [R paired t-test documentation](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/t.test.html).
