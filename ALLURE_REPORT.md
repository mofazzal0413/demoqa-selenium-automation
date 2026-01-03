# Allure Report (GitHub Pages)

This repository contains an automated workflow that generates an Allure HTML report from the `./allure-results/` directory and publishes it to **GitHub Pages**.

## Workflow
- File: `.github/workflows/deploy-allure-pages.yml`
- Trigger: `push` to `main` and `workflow_dispatch` (manual run)
- Behavior:
  - If `./allure-results/` exists and is non-empty, the workflow will generate the Allure report into `./allure-report` and publish it to Pages.
  - If `./allure-results/` is missing/empty, the workflow exits gracefully and does not publish.

## View the published site
- Check your repository **Settings → Pages** or visit the Pages URL configured for the repository (example: `https://<your-username>.github.io/<repo-name>/`).

## How to trigger
- Option A (manual): In GitHub, go to **Actions → Build & Deploy Allure report to Pages**, and click **Run workflow**.
- Option B (push results): Commit and push updated `allure-results/` files to `main` (or push a change to `main`) and the workflow runs automatically.

## Verify locally
1. Install Allure CLI on macOS: `brew install allure`
2. Generate the report from this repo's `allure-results`:
   - `allure generate ./allure-results -o ./allure-report --clean`
   - `allure open ./allure-report`

## Notes and next steps
- If you want the CI to also run tests and produce fresh `allure-results` automatically, I can extend the workflow to run `mvn test` (may require setting browsers/drivers or running tests in a headless mode).
- If you'd like the report copied into `docs/` (so the HTML is stored in `main` branch), I can change the workflow to commit `allure-report/` into `docs/` instead of using the Pages artifact.

---
If you'd like, I can now try to run a local generation check (if you want) and then give the next steps to push and monitor the workflow deployment on GitHub Pages.