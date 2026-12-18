# Hermes retirement and ownership transition

Effective 2026-12-18, Project Hermes is retired as an independent project. LT-01 owns future Windows workstation provisioning, maintenance, customization and recovery engineering.

## Imported source and provenance

- Historical repository: [Project Hermes](https://github.com/scott-renny/project-hermes) (retained, not archived or deleted).
- Pinned source: [0008ce1409dc46845423ec89140c96f3be73d991](https://github.com/scott-renny/project-hermes/tree/0008ce1409dc46845423ec89140c96f3be73d991).
- Imported location: [framework/windows](../framework/windows).
- [Exact initial import commit](https://github.com/scott-renny/darkstar-lt-01/commit/42e8b5d6ad06e86237f4d96049a8d76455a7008d): 212 tracked files (174 text, 38 binary), matching every source blob SHA and file mode. Initial subtree SHA: `26c9c81c2ff67cfee8f1415de18139246183c26c`.
- The original repository retains complete commit history; the LT-01 import preserves the exact pinned snapshot and provenance, not a duplicate of its historical commit graph. The [MIT license](../framework/windows/LICENSE) is retained.

The historical v1.0.1 record of 381 Pester passes, zero failures and 15 valid manifests is not acceptance of this import. Initial source integrity is verified; fresh isolated Windows regression acceptance is pending. The [Windows regression workflow](../.github/workflows/windows-framework.yml) runs on a disposable GitHub-hosted Windows runner and does not configure LT-01. The gate requires at least 382 passing tests (381 historical floor plus one new configuration test), no failures and 15 valid module manifests.

## Scope and safety

Keep module names, relative dependencies, profiles and assets coherent; the existing [read-only endpoint audit](../scripts/Get-EndpointBaseline.ps1) remains canonical for baseline collection. The original source snapshot remains unchanged in the initial import commit. A subsequent compatibility revision sanitizes hardcoded workstation paths, updates the default launcher to LT-01 and NOSTROMO (no service address assumed), and requires explicit local configuration for governance links and the framework path. The older Rainmeter layout, logos and example.invalid URLs remain historical and are not used by the current installer. No private service URLs, credentials or local-only profiles were imported; no project-history rewrite is implied. Do not execute provisioning, recovery, or customization against the live laptop as part of source migration.

AUTO-01 owns approved orchestration, DARKSTAR-LABS owns lab definitions and evidence, and GRC owns policy and recovery requirements. Future changes to the imported source belong in LT-01, with isolated tests and explicit approval before any live reconfiguration.
