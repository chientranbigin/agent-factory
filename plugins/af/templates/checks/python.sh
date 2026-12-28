#!/usr/bin/env bash
# The runner runs this on the developer's commits, in a clean checkout, before anything is pushed. Exit 0 = push.
# It is read from the base branch, so a pull request cannot change which commands run. Adjust to your tools.
set -euo pipefail
ruff check .
pytest
