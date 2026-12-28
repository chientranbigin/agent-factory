#!/usr/bin/env bash
# The runner runs this on the developer's commits, in a clean checkout, before anything is pushed. Exit 0 = push.
# It is read from the base branch, so a pull request cannot change which commands run. package.json belongs to the
# branch, though: call a tool directly (npx eslint . --max-warnings 0) where its npm script must not be weakened.
set -euo pipefail
npm ci
npm run lint
npm run --if-present typecheck
npm test
npm run --if-present build
