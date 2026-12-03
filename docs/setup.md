# Setup

How to set up a machine to work on this repo. Every step has a command that proves it worked. Run the setup in order on a new machine, and come back here when something in the environment changes. Claude guides the setup and runs the verify commands. The architect runs every step that signs in or holds a credential.

## 1. Toolchain

| Step | Install | Verify | Expected |
| --- | --- | --- | --- |
| Git | TODO | `git --version` | TODO |
| Runtime | TODO, for example Node.js 22 | `node --version` | TODO |
| Package manager | TODO | `npm --version` | TODO |
| GitHub CLI | TODO | `gh --version` | TODO |
| Cloud CLI | TODO | TODO | TODO |
| IaC tool | TODO | TODO | TODO |

## 2. Claude Code tooling

| Step | Install | Verify | Expected |
| --- | --- | --- | --- |
| Claude Code | TODO | `claude --version` | TODO |
| ADM kit plugin | `claude plugin install adm@archelements --scope project` | `claude plugin list` | `adm@archelements`, scope project, enabled |
| Platform documentation MCP servers and skills | TODO, one row each | TODO | TODO |

CLAUDE.md tells Claude to look up every platform API through the documentation servers listed here before using it. Name each one and what it covers.

## 3. Sign in

The architect runs these in their own terminal. Claude never sees a credential.

| Step | Command the architect runs | Verify | Expected |
| --- | --- | --- | --- |
| GitHub | `gh auth login`, then `gh auth setup-git` | `gh api user --jq .login` | TODO |
| Cloud, dev scoped only | TODO | TODO | TODO |

## 4. Project

| Step | Command | Verify | Expected |
| --- | --- | --- | --- |
| Install dependencies | TODO | TODO | TODO |
| Definition of done check | `scripts/check.sh <tier>` | exit code | 0 |
| Branch protection | `scripts/protect-main.sh` (once, after the first push) | `gh api repos/<owner>/<repo>/branches/main/protection --jq .enforce_admins.enabled` | `true` |

## 5. Known issues and workarounds

| Issue | Workaround | Date |
| --- | --- | --- |
