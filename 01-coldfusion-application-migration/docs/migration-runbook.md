# Migration support runbook (example)

## Assessment
- [ ] Inventory application list, owners, dependencies, runtime, and business-critical paths.
- [ ] Request server-team evidence that OS/JVM/web server/database versions and add-on packages are supported on target ColdFusion.
- [ ] Record datasource names, mappings, scheduled tasks, integrations, and required permissions without copying secrets to GitHub.
- [ ] Keep backups, rollback decision points, and versioned change history.

## Application review
- [ ] Run Code Analyzer and preserve findings securely.
- [ ] Search across CFML in VS Code; classify verified incompatibility versus discretionary refactoring.
- [ ] Update affected files and maintain per-application change tracking.
- [ ] Verify database calls and DSN connectivity with the environment owners.

## Environment handoff
- [ ] DEV: deploy approved change set; run smoke tests and collect defects.
- [ ] Staging: repeat business scenarios, check permissions, logs, and integrations.
- [ ] Production: release through approved process; monitor telemetry and defects using FusionReactor; follow rollback plan if criteria require it.

This is a suggested portfolio checklist, not a claim that the user personally installed servers or executed all steps.
