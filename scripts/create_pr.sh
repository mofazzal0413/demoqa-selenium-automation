#!/usr/bin/env bash
set -euo pipefail

BRANCH_NAME="add/allure-pages"
COMMIT_MSG="Add Allure Pages workflow, docs, helper scripts, and README badge"

# Ensure git working tree is clean
if [ -n "$(git status --porcelain)" ]; then
  echo "Please commit or stash local changes before running this script."
  exit 1
fi

# Create branch and switch to it
git checkout -b "$BRANCH_NAME"

# Add files (adjust list if you changed or added files)
git add .github/workflows/deploy-allure-pages.yml ALLURE_REPORT.md scripts/generate_allure_report.sh scripts/create_pr.sh README.md .github/PULL_REQUEST_TEMPLATE.md

# Commit
git commit -m "$COMMIT_MSG"

# Push branch to origin
git push --set-upstream origin "$BRANCH_NAME"

# Create PR using GitHub CLI if available
if command -v gh >/dev/null 2>&1; then
  gh pr create --title "$COMMIT_MSG" --body-file .github/PULL_REQUEST_TEMPLATE.md --base main
  echo "PR created using gh CLI. Open the PR in your browser with: gh pr view --web"
else
  echo "Branch pushed: $BRANCH_NAME"
  echo "No 'gh' CLI found. Create a PR on GitHub using the pushed branch or install GitHub CLI: https://cli.github.com/"
fi

echo "Done. Share the PR link with me and I'll monitor the Actions run and Pages deployment."