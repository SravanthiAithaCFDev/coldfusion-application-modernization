# Test scenarios and tester handoff

These are **planned manual tests**. No runtime pass result is claimed.

| ID | Scenario | Input / steps | Expected result | Target |
|---|---|---|---|---|
| TC-01 | All requests | Open `modernized/index.cfm` | Three fictional rows and count 3 | DEV, Staging |
| TC-02 | Open only | Open `modernized/index.cfm?status=Open` | Two rows and count 2 | DEV, Staging |
| TC-03 | Invalid filter | Open `modernized/index.cfm?status=Unexpected` | Fallback to All, three rows | DEV, Staging |
| TC-04 | Optional SQL filter | After separately configuring `MigrationDemoDSN`, open `optional-database/parameterized-query.cfm?status=Closed` | One fictional row | DEV only |
| TC-05 | Usability | Tab to filter/select and submit | Keyboard navigation and visible input focus | DEV, Staging |
| TC-06 | Post-deploy monitoring | Review authorized FusionReactor request/error activity for the deployed app | Capture observation and investigate unexpected errors | DEV, Staging, Production |

### Tester handoff fields
Application ID: ______  Environment: ______  Build/commit: ______  Tester: ______
Test ID: ______  Actual result: ______  Pass/Fail: ______  Defect reference: ______

Do not treat any entry as an executed test until a tester records evidence.
