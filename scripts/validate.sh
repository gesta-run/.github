#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

required_files=(
  README.md
  CONTRIBUTING.md
  CODE_OF_CONDUCT.md
  SECURITY.md
  SUPPORT.md
  profile/README.md
  profile/assets/logo.svg
  profile/assets/logo.png
  profile/assets/avatar.png
  profile/assets/banner.svg
  profile/assets/banner.png
  .github/CODEOWNERS
  .github/PULL_REQUEST_TEMPLATE.md
  .github/ISSUE_TEMPLATE/config.yml
  .github/ISSUE_TEMPLATE/bug_report.yml
  .github/ISSUE_TEMPLATE/feature_request.yml
)

for path in "${required_files[@]}"; do
  test -s "$path" || {
    echo "Missing or empty required file: $path" >&2
    exit 1
  }
done

for svg in profile/assets/*.svg profile/assets/logo-explorations/*.svg; do
  grep -q 'viewBox="0 0 100 100"\|viewBox="0 0 1584 396"' "$svg" || {
    echo "Unexpected SVG viewBox: $svg" >&2
    exit 1
  }
done

if rg -n --glob '*.md' --glob '*.yml' --glob '*.yaml' '[\p{Han}]' .; then
  echo "Non-English text found in Git artifacts." >&2
  exit 1
fi

echo "Organization profile validation passed."
