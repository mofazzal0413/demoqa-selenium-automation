#!/usr/bin/env bash
set -euo pipefail

if [ ! -d ./allure-results ] || [ -z "$(ls -A ./allure-results)" ]; then
  echo "No ./allure-results found or directory is empty. Please run tests to produce results first."
  exit 1
fi

if ! command -v allure >/dev/null 2>&1; then
  echo "Allure CLI not found. On macOS run: brew install allure"
  exit 1
fi

allure generate ./allure-results -o ./allure-report --clean
echo "Generated ./allure-report. You can open it with: allure open ./allure-report"