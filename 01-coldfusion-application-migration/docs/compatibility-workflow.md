# Compatibility assessment: Code Analyzer + VS Code

This is a **reproducible workflow**, not an export of actual ODOT analyzer findings.

1. Record source version, target version, application path, and baseline functionality.
2. In the ColdFusion Administrator for the relevant installation, open the Code Analyzer, configure its available analysis options and scan an application copy.
3. Retain the report in a secured project work area (do not publish proprietary paths or production information).
4. Triage findings: verify whether each finding truly affects the chosen source and target versions.
5. Use **VS Code Search in Files** (`Ctrl+Shift+F` on Windows/Linux) with `.cfm, .cfc` files and relevant keywords. Example searches: `cfquery`, `evaluate(`, `createObject(`, `cfinclude`, `application.` and `session.`. These are *search candidates*, not claims that the constructs are unsupported.
6. Reproduce a finding using non-sensitive sample data. Make the smallest justified change.
7. Record changes in `tracking/change-log.csv`, including application identifier, changed file, reason, and test case.
8. Share test cases with QA, compare behavior in DEV and Staging, and monitor Production after approved deployment.

## Example finding classifications

| ID | Search or finding | Classification | Action |
|---|---|---|---|
| DEMO-001 | Page mixes filter logic with presentation | Maintainability improvement | Extract `RequestService.cfc` |
| DEMO-002 | URL filter lacks allowlist | Input validation improvement | Validate against All/Open/Closed |
| DEMO-003 | Database query accepts a status | SQL binding review | Use `cfqueryparam` in optional sample |

**None of DEMO-001 through DEMO-003 is claimed to be a ColdFusion 2021→2023 breaking change.** Actual analyzer output is version-specific and must be checked against Adobe documentation.

Reference: https://cfdownload.adobe.com/pub/adobe/coldfusion/migration_guide/CF2023-migration_guide.pdf
