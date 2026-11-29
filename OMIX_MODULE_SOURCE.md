# Canonical OMIX Module Source

## Pinned source snapshot

| Item | Value |
| --- | --- |
| Canonical module | `OMIX-Gene-Boxplots` |
| Canonical path | `modules/OMIX-Gene-Boxplots/` |
| OMIX source commit | `831369598ac789cd25be166698d3d14c1c5f4162` |
| Module version | `1.1.0` |
| Interface version | `1` |
| Canonical tag | Pending; no tag exists for this snapshot |
| Runtime profile | `r-visualization` |

## Imported files

| Canonical file | Repository copy | SHA-256 |
| --- | --- | --- |
| `R/Boxplot_with_Stats.R` | `R/Boxplot_with_Stats.R` | `20ec841cea5bb6d79510e502b317d77a3ff2453278a859d531b7c1fa0dcf15dd` |
| `R/Donor_Paired_Boxplots.R` | `R/Donor_Paired_Boxplots.R` | `4c307a095d419f3838c31b4a0c87d18e2ce2c79d315a54c3ef1acf813885712d` |
| `R/OMIX_Gene_Boxplots.R` | `R/OMIX_Gene_Boxplots.R` | `e0558cfe2a84c09cdaad1fcdec19ca643df2fbf655e3d85ff1ad2081763db56a` |
| `scripts/run_gene_boxplots.R` | `scripts/run_gene_boxplots.R` | `8bd83e06cce445313a1c42ce125e5d1b18c413a0b8ba1ca2a7164443c17ec3dc` |
| `schemas/interface.yml` | `schemas/interface.yml` | `dbccade1ef35d8285592fbc812ea9fe20f400ec37876d0085c8e2bb9b38d007f` |
| `module.yml` | `module.yml` | `a7291223e33b565549b0e2f591bbe24d3512cb461c4004836039135b90141df4` |

The scientific implementation is a pinned OMIX export. Do not edit it in this
repository. Scientific or reusable-interface changes must be made, validated,
and versioned in OMIX before this export is refreshed.

## Runtime source

```text
ghcr.io/nidap-community/omix-r-visualization@sha256:1d9f453b49412aa05e9d3420cd4b1b4ea0beac4923cb40572af38b0ae2a46830
```

The copied `renv.lock` has SHA-256
`ad17b0bec64cad3f97dfcc9e352f183fe99dcf77555b6bab6494ec277aa81b32`.
The derived application image must be validated independently and recorded by
its own immutable digest before use by OncoChat.
