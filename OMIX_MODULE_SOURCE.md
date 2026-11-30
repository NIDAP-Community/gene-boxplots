# Canonical OMIX Module Source

## Pinned source snapshot

| Item | Value |
| --- | --- |
| Canonical module | `OMIX-Gene-Boxplots` |
| Canonical path | `modules/OMIX-Gene-Boxplots/` |
| OMIX source commit | `5092b8760550aff25c5d2510b58330849e9d78c7` |
| Module version | `2.0.0` |
| Interface version | `2` |
| Canonical tag | Pending; no tag exists for this snapshot |
| Runtime profile | `r-visualization` |

## Imported files

| Canonical file | Repository copy | SHA-256 |
| --- | --- | --- |
| `R/Boxplot_with_Stats.R` | `R/Boxplot_with_Stats.R` | `50040fc6677c0bca796b553acd61773dd23127791ca52cb95d6b9ad11783e600` |
| `R/Donor_Paired_Boxplots.R` | `R/Donor_Paired_Boxplots.R` | `c7be483537b4dde238979ce4102eef489a2a223360264e4fad9e51989c77d5c9` |
| `R/OMIX_Gene_Boxplots.R` | `R/OMIX_Gene_Boxplots.R` | `e0558cfe2a84c09cdaad1fcdec19ca643df2fbf655e3d85ff1ad2081763db56a` |
| `scripts/run_gene_boxplots.R` | `scripts/run_gene_boxplots.R` | `8bd83e06cce445313a1c42ce125e5d1b18c413a0b8ba1ca2a7164443c17ec3dc` |
| `schemas/interface.yml` | `schemas/interface.yml` | `fdd0b62dfa154674ec7e32745dfb618b74b6deb3559be660206ececd06d2c9d5` |
| `module.yml` | `module.yml` | `bc2f5b517c4468cd8ef438af524a41a625a01d41c780485d4fc08c4d7f8d70f5` |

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
