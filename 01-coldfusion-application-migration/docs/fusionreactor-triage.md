# FusionReactor issue-tracking playbook

Illustrative, not a production incident report.

1. Record environment (DEV / Staging / Production), app identifier, timestamp with timezone, symptom, and correlation/request identifier where available.
2. Review FusionReactor request activity, slow or failed requests, and available errors/stack traces, following organization permissions.
3. Compare timestamps with approved deployment and change records; review app/server logs as needed.
4. Reproduce in DEV with synthetic data and document suspected cause separately from verified cause.
5. Record resolution and test scenario; share with QA and deployment teams.
6. Do not commit request payloads, client information, secrets, internal endpoints, or production logs to public GitHub.

References: https://docs.fusionreactor.io/Data-insights/Extras/Plugins/FusionReactor-ColdFusion-Plugin/
