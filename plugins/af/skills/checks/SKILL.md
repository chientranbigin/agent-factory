---
name: checks
description: Set up or upgrade the build, lint, test and security checks of the current repository against the af checklist, prove that each one fails when it should, and open a pull request for a person to review. Use after /af:init, or when `doctor` says the checks are missing or behind the checklist.
argument-hint: "[items, e.g. Q3 S2]"
disable-model-invocation: true
---

You set up the checks that the pipeline runs before code is pushed. The checklist is
`${CLAUDE_PLUGIN_ROOT}/templates/checklist.md`. In GitHub Copilot CLI `CLAUDE_PLUGIN_ROOT` is not filled in: use the
folder two levels above this skill's base directory. Read the checklist first and follow its "Rules of the setup".

The pipeline must be set up already (`.agents/config` exists); if not, say so and stop.

## 1. Look
Read the repository: language, package manifests, existing linter, test and CI settings, `.agents/checks.sh` and
`.agents/checklist.md`. On an upgrade, work only on items that are new, missing or no longer true: $ARGUMENTS

## 2. Agree the plan
Show a table: item, what enforces it today, what you propose (tool, rule, limit), and how many violations exist now.
Ask before you add dependencies, choose between a baseline and a cleanup, or change existing code. Wait for the answer.

## 3. Set it up
On a new branch, never on the base branch:
- configure the tools and add their commands to `.agents/checks.sh` (call the tools directly);
- add the command names to `AGENT_COMMANDS` in `.agents/config`, the rule files to `CHECK_RULES` and the ways to switch
  a check off to `CHECK_SILENCERS`;
- write `.agents/checklist.md`: the line `checklist-version: N` of the plugin's checklist, then one table row per
  item with its ID first: `| Q3 | enforced | the command | how it was proven |`.

## 4. Prove it
For every `enforced` item: plant a violation, run `bash .agents/checks.sh`, see it fail for that reason, remove the
violation. Then commit and run the script once on a clean checkout of your branch: it must pass. Report every item
that you could not prove; do not mark it `enforced`.

## 5. Hand over
Show the diff summary and the proof. When the user agrees, push the branch and open a pull request. Never merge it:
these files decide what every later change is checked against, so a person reviews them.
