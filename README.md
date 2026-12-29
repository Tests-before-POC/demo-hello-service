# demo-hello-service

Hello World service used to test a delivery pipeline end to end. `GET /hello` returns the environment and the commit it was built from.

Branches: `feature/<KEY>-text` → `develop` (TEST) → `release/<x.y>` (UAT) → `main` + tag `v*` (PROD).
