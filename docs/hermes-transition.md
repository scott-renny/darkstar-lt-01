# Hermes retirement and ownership transition

Effective 2026-12-18, Project Hermes is retired as an independent project. LT-01 owns future Windows workstation provisioning, maintenance, customization and recovery engineering.

## Imported source and provenance

- Historical repository: [Project Hermes](https://github.com/scott-renny/project-hermes) (retained, not archived or deleted).
- Pinned source: [0008ce1409dc46845423ec89140c96f3be73d991](https://github.com/scott-renny/project-hermes/tree/0008ce1409dc46845423ec89140c96f3be73d991).
- Imported location: [framework/windows](../framework/windows).
- Exact initial import: 212 tracked files (174 text, 38 binary), matching every source blob SHA and file mode. Initial subtree SHA: `26c9c81c2ff67cfee8f1415de18139246183c26c`.
- The original repository retains complete commit history; the LT-01 import preserves the exact pinned snapshot and provenance, not a duplicate of its historical commit graph. The [MIT license](../framework/windows/LICENSE) is retained.

The historical v1.0.1 record of 381 Pester passes, zero failures and 15 valid manifests is not acceptance of this import. Source integrity is verified; fresh isolated Windows regression acceptance is pending.

## Scope and safety

Keep module names, relative dependencies, profiles and assets coherent; the existing [read-only endpoint audit](../scripts/Get-EndpointBaseline.ps1) remains canonical for baseline collection. The imported documents and optional Rainmeter service examples are historical; do not infer that old COC, NetWatch, n8n or assistant placeholders represent active services. No private service URLs, credentials, or workstation-local profiles are imported. Do not execute provisioning, recovery, or customization against the live laptop as part of source migration.

AUTO-01 owns approved orchestration, DARKSTAR-LABS owns lab definitions and evidence, and GRC owns policy and recovery requirements. Future changes to the imported source belong in LT-01, with isolated tests and explicit approval before any live reconfiguration.
