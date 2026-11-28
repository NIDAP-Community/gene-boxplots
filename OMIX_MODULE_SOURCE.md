# Canonical OMIX module source

Canonical [OMIX-Gene-Boxplots](https://github.com/NIDAP-Community/OMIX/tree/main/modules/OMIX-Gene-Boxplots)
follows the [module contract](https://github.com/NIDAP-Community/OMIX/blob/main/docs/module-contract.md).

- Module version: 1.1.0 development; interface version 1.
- Exact source commit: `6fe980d32b00bb9793ecc798689a174ff1559dd6` (local branch codex/paired-boxplots-2026-11-28).
- Previous source: `0ea6223129de6d98d69469027c19fa1887b59f6a`.
- Canonical release tag, adapter release tag and paired AWS deployment: Pending.
- Runtime: `ghcr.io/nidap-community/omix-r-visualization@sha256:1d9f453b49412aa05e9d3420cd4b1b4ea0beac4923cb40572af38b0ae2a46830`. Shared runtime unchanged.

Scientific changes belong in OMIX and must be validated there before refreshing
these exported files. Container entrypoint/result packaging belongs here.
The application entrypoint explicitly defaults statistics_mode to within_plot;
the canonical direct-R and portable CLI default remains precomputed_deg.
No data or results are committed.

| Exported file | SHA-256 |
|---|---|
| `R/Boxplot_with_Stats.R` | `c72e5286e95f35c51f6a633e2a6f86184ea7f350768af11ccf37348c3c5988c1` |
| `R/OMIX_Gene_Boxplots.R` | `4db23c9ce13f245a1d6ad7f001015b07cef7e1e5eb5e9d017bc37309ade8729b` |
| `R/Donor_Paired_Boxplots.R` | `4671161e959ade1faffe56cf3aead2f4efde7936b2f8af5c54cd6f9e828700d9` |
| `scripts/run_gene_boxplots.R` | `182b9f4b82809e04b9a0bc6886fe5b146949894a0b291d6dec6b23b842595ab9` |
| `schemas/interface.yml` | `d80ec671bad94fb75fc9925913a0dd05ae5a2c8a84fb6d8d0093aa2cf6eab920` |
| `module.yml` | `a7291223e33b565549b0e2f591bbe24d3512cb461c4004836039135b90141df4` |
