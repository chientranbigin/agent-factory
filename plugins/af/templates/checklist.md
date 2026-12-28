# af check checklist
checklist-version: 1

What every project that uses the pipeline has to check before code is pushed. It names no language: `/af:checks` has
the AI choose tools for the project, wire them into `.agents/checks.sh` and prove that each one works.

## Rules of the setup
1. **Every item gets a line in `.agents/checklist.md`**: `enforced` (with the command in `.agents/checks.sh`),
   `reviewer` (no tool can prove it here), or `n/a` (with the reason). No item is left out.
2. **`enforced` needs proof**: break the rule on purpose, run `.agents/checks.sh`, see it fail, undo. A tool that is
   installed but never fails enforces nothing.
3. **Existing violations** do not lower a rule. Record them as a baseline that may only shrink and fail on new ones,
   or clean them up first in a pull request of their own. Ask which.
4. **Scope** is application and test code. Generated, vendored and build output is excluded, and each exclusion is
   written down.
5. **One entry point**: `.agents/checks.sh` runs everything and exits non-zero on the first failure. It works on a
   clean checkout (no ignored files such as `.env`), and CI should run the same script.

## Code
| ID | What has to fail the checks |
|---|---|
| Q1 | Code that is not in the agreed format |
| Q2 | Likely bugs: unused or undefined names, unreachable code, loose comparisons, shadowing that hides a value |
| Q3 | **Any comment in the code (mandatory)**. Allowed: directives a tool or compiler reads, shebang lines, licence headers. If the linter has no such rule, add a small script that does it |
| Q4 | Type errors, in the strictest mode the project can hold |
| Q5 | Functions that are too complex, too long, too deeply nested or take too many parameters (agree the limits) |
| Q6 | Copied code above an agreed share |
| Q7 | Imports against the layer rules of the project, and import cycles |
| Q8 | Ignored errors, empty error handlers, asynchronous work nobody waits for |
| Q9 | Dead code and unused dependencies |
| Q10 | Names against the naming convention |

## Tests and build
| ID | What has to fail the checks |
|---|---|
| T1 | A failing test |
| T2 | A focused or skipped test |
| T3 | Coverage below the minimum. Start at what is measured today; the number only goes up |
| B1 | A dependency install that does not match the committed lock file |
| B2 | A build that does not succeed |

## Security
| ID | What has to fail the checks |
|---|---|
| S1 | Static security findings: injection, running text as code, unsafe HTML, path traversal, weak cryptography |
| S2 | A secret (key, token, password, private key) in the files |
| S3 | A dependency with a known high or critical vulnerability |
| S4 | A data change that hits everything by accident (delete or update without a condition) |
| S5 | Unsafe container or infrastructure settings, where the project has such files |

## Left to the reviewer
No tool proves these. The reviewer role checks them on every change.

| ID | |
|---|---|
| R1 | Every action checks who may do it, also against other users' and other tenants' data |
| R2 | Input is validated where it enters the system |
| R3 | No secrets or personal data in logs, error messages or responses |
| R4 | A schema or data change is safe for the data that already exists |
| R5 | Repeated and concurrent requests do no harm |

## Examples of tools (not a requirement)
| | Format, lint, types | Tests, coverage | Security, dependencies, secrets |
|---|---|---|---|
| JavaScript / TypeScript | prettier, eslint, tsc | the test runner's coverage | eslint security rules, npm audit, gitleaks |
| Go | gofmt, golangci-lint | `go test -cover` | gosec, govulncheck, gitleaks |
| Python | ruff, mypy | pytest-cov | bandit, pip-audit, gitleaks |
