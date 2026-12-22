# CI contract. Agents, the pre-push hook and `ship` all run `just check`.
# Profile images are rebuilt by hand; see AGENTS.md.
set shell := ["bash", "-euo", "pipefail", "-c"]

# Everything, in parallel.
[parallel]
check: setup && test oxlint gitleaks

# The whole suite takes under a second, so it runs on any change.
check-fast: setup
    #!/usr/bin/env bash
    set -euo pipefail
    base="$(git merge-base origin/main HEAD)"
    if [ -z "$({ git diff --name-only "$base"; git ls-files --others --exclude-standard; })" ]; then echo "check-fast: no changes"; exit 0; fi
    npm test

# No formatter is configured. Lowers the oxlint baseline after hits are fixed.
fix:
    ci oxlint --update

# npm ci, npm test.
test: setup
    node --test

# Every oxlint rule, type-aware, against .oxlint-baseline.json (old hits may only go down).
oxlint:
    ci oxlint

setup:
    [ node_modules/.package-lock.json -nt package-lock.json ] || npm ci --no-audit --no-fund

# Branch commits, with the repo's .gitleaks.toml when there is one.
# `gitleaks-full` scans the whole history.
gitleaks:
    ci gitleaks

# Whole history (nightly).
gitleaks-full:
    ci gitleaks --full
