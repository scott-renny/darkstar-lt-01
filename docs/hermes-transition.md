# Hermes retirement and ownership transition
> **Public sanitization notice:** Internal endpoint and automation-host identifiers have been replaced with role descriptions. Historical commit identifiers and test results are retained, but the original repository URL is intentionally omitted.

Effective 2026-12-18, Project Hermes is retired as an independent project. The Windows endpoint project owns future Windows workstation provisioning, maintenance, customization and recovery engineering.

## Imported source and provenance

- Historical repository: [Project Hermes](https://github.com/scott-renny/project-hermes) (retained, not archived or deleted).
- Pinned source: [0008ce1409dc46845423ec89140c96f3be73d991](https://github.com/scott-renny/project-hermes/tree/0008ce1409dc46845423ec89140c96f3be73d991).
- Imported location: [framework/windows](../framework/windows).
- the exact initial import commit: 212 tracked files (174 text, 38 binary), matching every source blob SHA and file mode. Initial subtree SHA: `26c9c81c2ff67cfee8f1415de18139246183c26c`.
- The original repository retains complete commit history; the Windows endpoint import preserves the exact pinned snapshot and provenance, not a duplicate of its historical commit graph. The [MIT license](../framework/windows/LICENSE) is retained.

The historical v1.0.1 record of 381 Pester passes, zero failures and 15 valid manifests is not acceptance of this import. Initial source integrity and fresh isolated Windows regression acceptance are verified. The [Windows regression workflow](../.github/workflows/windows-framework.yml) runs on a disposable GitHub-hosted Windows runner and does not configure Windows endpoint. The gate requires at least 382 passing tests (381 historical floor plus one new configuration test), no failures and 15 valid module manifests.

## Fresh isolated Windows regression evidence

- Tested revision: `5014b4eaee40bff5a562884337d853fbab854561`.
- GitHub Actions run 50336524218, completed successfully on 2026-12-18 at 11:20 AM Eastern.
- Pester 6.3.0: **382 passed, 0 failed, 0 skipped, 0 inconclusive, 0 not run**; all 77 PowerShell files parsed and 15 module manifests validated.
- All 40 optional launcher actions resolve; four unverified local settings are blank by default. Relative links in the scoped documentation resolve.
- CI emitted an infrastructure dependency warning for the inherited pinned checkout action's Node.js 20 target (runner forced Node.js 24); the job succeeded. Review that pin in ordinary dependency maintenance.

This is repository-level regression acceptance of the tested revision, not evidence of a fresh endpoint audit, real workload reconfiguration, formal GRC control acceptance or recovery test.

## Scope and safety

Keep module names, relative dependencies, profiles and assets coherent; the existing [read-only endpoint audit](../scripts/Get-EndpointBaseline.ps1) remains canonical for baseline collection. The original source snapshot remains unchanged in the initial import commit. A subsequent compatibility revision sanitizes hardcoded workstation paths, updates the default launcher to Windows endpoint and NOSTROMO (no service address assumed), and requires explicit local configuration for governance links and the framework path. The older Rainmeter layout, logos and example.invalid URLs remain historical and are not used by the current installer. No private service URLs, credentials or local-only profiles were imported; no project-history rewrite is implied. Do not execute provisioning, recovery, or customization against the live laptop as part of source migration.

automation platform owns approved orchestration, DARKSTAR-LABS owns lab definitions and evidence, and GRC owns policy and recovery requirements. Future changes to the imported source belong in Windows endpoint, with isolated tests and explicit approval before any live reconfiguration.
