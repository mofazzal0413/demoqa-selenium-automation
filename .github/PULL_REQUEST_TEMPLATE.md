# Add Allure Pages workflow and docs

This PR adds a GitHub Actions workflow to generate an Allure report from `./allure-results/` and deploy it to GitHub Pages, along with supporting documentation and helper scripts.

What this PR does:
- Adds `.github/workflows/deploy-allure-pages.yml`
- Adds `ALLURE_REPORT.md` explaining how the report is generated and published
- Adds `scripts/generate_allure_report.sh` and `scripts/create_pr.sh`
- Adds README badge and Pages URL in `README.md`

Notes:
- The workflow will only generate and publish the report if `./allure-results/` exists and contains results.
- If you want CI to run tests and produce `allure-results` automatically, we can extend the workflow to run `mvn test` (may require configuring headless browsers/drivers).

Please review and merge when ready. After the PR is merged, the Pages site should be updated when the workflow publishes the artifact.