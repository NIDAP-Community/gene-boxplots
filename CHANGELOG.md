# Changelog

## 1.1.0 (development)

- Add explicit TCGA donor-paired selection, paired Wilcoxon/t-test options,
  complete-panel matching audits, and optional donor connecting lines.
- Preserve independent/precomputed behavior; make statistics_mode=none skip
  computation instead of merely hiding annotations.
- Preserve metadata as text in the CLI, including tissue code 01 and literal NA.
- Adjustment for paired tests spans the requested genes for one contrast.


## Unreleased

- Initialized a standalone Gene Boxplots application from the pinned OMIX
  module source snapshot.
