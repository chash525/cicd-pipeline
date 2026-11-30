#!/usr/bin/env bash
# AkOps Labs check for the CI/CD project. Please don't edit this file.
set -uo pipefail
fail=0
pass() { echo "PASS  $1"; }
bad() { echo "FAIL  $1"; fail=1; }
F=.github/workflows/ci.yml

[ -f "$F" ] && pass "$F exists" || { bad "$F exists"; exit 1; }
y() { yq -r "$1" "$F" 2>/dev/null; }
[ "$(y '.name')" = "CI" ] && pass "workflow is named CI" || bad "workflow is named CI (name: CI)"
y '.on | keys | join(",")' | grep -q push && pass "runs on push" || bad "runs on push"
y '.on | keys | join(",")' | grep -q pull_request && pass "runs on pull requests" || bad "runs on pull_request"
[ "$(y '.jobs.test != null')" = "true" ] && pass "has a test job" || bad "has a job named test"
y '.jobs.test.steps[].run' | grep -q 'npm test' && pass "test job runs npm test" || bad "test job runs npm test"
y '.jobs.test.steps[].run' | grep -q 'npm run lint' && pass "test job runs npm run lint" || bad "test job runs npm run lint"
[ "$(y '.jobs.build != null')" = "true" ] && pass "has a build job" || bad "has a job named build"
y '.jobs.build.needs' | grep -qw test && pass "build waits for test (needs: test)" || bad "build job has needs: test"
y '.jobs.build.if' | grep -q "refs/heads/main" && pass "build only runs on main" || bad "build job has if: github.ref == 'refs/heads/main'"
[ "$(y '.jobs.build.permissions.packages // .permissions.packages')" = "write" ] && pass "can push packages (packages: write)" || bad "build job has permissions: packages: write"
grep -Eq 'ghcr\.io' "$F" && pass "pushes to GitHub Container Registry" || bad "pushes the image to ghcr.io"
grep -Eq 'github\.sha' "$F" && pass "tags the image with the commit SHA" || bad "tags the image with \${{ github.sha }}"

# The last CI run on main must have passed.
concl=$(gh run list -R "$REPO" -w CI -b main -L 1 --json conclusion -q '.[0].conclusion' 2>/dev/null)
[ "$concl" = "success" ] && pass "latest CI run on main passed" || bad "latest CI run on main passed (got: ${concl:-no run yet})"

echo
[ $fail -eq 0 ] && echo "All checks passed. Submit your repo on AkOps Labs." || echo "Some checks failed. Fix them and push again."
exit $fail
