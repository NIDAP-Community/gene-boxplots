# Gene Boxplots adapter instructions

This repository packages the canonical OMIX Gene Boxplots module. Preserve
scientific source files as exact exports from the commit recorded in
`OMIX_MODULE_SOURCE.md`; implement reusable scientific changes in OMIX first.
Keep adapter input/output translation in `entrypoint.R`, record source and
runtime provenance, and validate source parity, container smoke tests, and
representative canonical-versus-adapter output parity before release. Do not
claim a released image digest or platform registration without verification.
