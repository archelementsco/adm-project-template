# Project name

> Replace this section. For a portfolio repo, lead with the problem, the architecture, and how to run it. For Small projects, `/adm:lean-start` writes the Principles, Vision, Requirements, and Stack sections here.

## Problem

TODO

## Architecture

TODO. Link the Architecture Vision and the Architecture Definition Document in `docs/architecture-repository/architecture-landscape/` once they exist.

## How to run

TODO

---

## Working in this repo with Claude Code

This repo was created from [adm-project-template](https://github.com/archelementsco/adm-project-template) and uses the [Arch Elements ADM kit](https://github.com/archelementsco/adm-kit), a tailored TOGAF 10 ADM plugin.

First time on a machine, from this folder:

1. Start `claude` and accept the trust prompt. That registers the `archelements` marketplace for this repo.
2. Install the plugin for this project:

   ```bash
   claude plugin install adm@archelements --scope project
   ```

3. Run `/adm:lean-start` for Small work, or `/adm:preliminary` for everything else.

Keep the kit current with `claude plugin update adm@archelements`, or turn on auto update for the `archelements` marketplace under `/plugin`.

Changes to the template itself do not reach this repo on their own. To bring them in, run `scripts/sync-template.sh` on a clean branch. It applies the template's changes since the last sync as a 3-way merge, lists any conflicts, records the template commit in `.template-base`, and never commits. On the first sync it guesses the template commit this repo was created from. Pass `--base <sha>` to set it yourself.

Before real work:

- [ ] Run `scripts/protect-main.sh` once after the first push. It requires a pull request and passing CI for `main`, and applies to admins too
- [ ] Fill in `docs/setup.md` for this project's toolchain and platform documentation servers, and run each verify command
- [ ] Open Claude Code in a shell that holds dev scoped cloud credentials only
- [ ] For client work, confirm this repo is private and holds only this client's work
