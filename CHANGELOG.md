# Changelog

## 2026-12-18 — Windows framework source import

- Imported the complete pinned Hermes v1.0.1 source into `framework/windows` with the original MIT notice; verified all 212 file hashes and modes against the source tree.
- Reconciled current optional launcher defaults and portable example paths; historical layouts remain explicitly non-deployable examples. Added Windows-hosted regression CI with a fresh acceptance gate.
- Historical repository and release evidence remain intact. Fresh isolated Windows CI accepted 382 Pester tests (0 failed, 0 skipped), 77 PowerShell syntax checks and 15 module manifests on the compatibility revision. Live deployment is not claimed.

## 2026-12-16
- Established Windows endpoint engineering repository and recorded historical baseline.
- Added read-only audit script; runtime validation remains pending.
- Defined reuse of Project Hermes and separation from cloud and governance work.

- Owner decision: no Hermes integration or re-provisioning; preserve existing laptop customization. Hermes remains an independent project.
