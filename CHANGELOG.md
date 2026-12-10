# Changelog

## Unreleased

- Made zsh safe and fast for coding agents. Aliases that replace standard commands (`ls` -> `eza`, `cat` -> `bat`, `cd` -> `z`, `python`, `pip`) and the zoxide hook now load only for a person at a terminal; agent shells failed on flags like `ls -t` and `ls dir/`. Shells put the default Node version on PATH and load `nvm` lazily, cutting interactive startup from about 390 ms to about 60 ms. Completions in `~/.local/share/zsh/site-functions` load through `fpath`.
- Trimmed `AGENTS.md` (149 to 92 lines): removed generic scaffolding models already follow, made the docs rule conditional, and added scope-and-completion rules (stop when done, no unrequested additions, ideas-then-stop, final report shape).
- Removed the `ai/` directory (skills, slash commands, helper scripts, Codex config, docs) and `claude/CLAUDE.md`. Skills moved to https://github.com/chrisrodz/skills (own skills in the README, third-party catalog in `REFERENCES.md`); bootstrap no longer installs skills or links commands. `AGENTS.md` is the single source of truth, linked to `~/.codex/AGENTS.md` and `~/.claude/CLAUDE.md`.
- Added the `i-have-adhd` skill for action-first, low-friction agent output.
- Removed stale `frontend-design`, `prd-to-issues`, and legacy global `workspace-audit` skills across Skills CLI agents; retained Hermes' maintained note-taking audit.
- Made `bootstrap.sh` additive and non-destructive: it never replaces an existing file without consent. Conflicts prompt `[y/N/a]` interactively, skip when run non-interactively, or overwrite with `--yolo`/`-y` (backups still kept). New files/symlinks are added silently.
- Added `agent-device` (Callstack React Native device interaction) to the default mobile skills.
- Added default skills for the mobile/web stack: React + Next.js and React Native (Vercel Engineering), Vercel optimization, and Cloudflare (Workers, Wrangler, platform). Covers the new mobile app's stack out of the box.
- Let the Skills CLI do all agent wiring: `npx skills add --global` installs into Claude, Codex, and Hermes (and ~30 other agents) automatically, so the manual fan-out loop and Hermes `external_dirs` wiring were removed. Local skills install the same way (by repo path). The `asc-*` iOS skills (from the `asc` CLI, not `npx`) are mirrored into Codex and Hermes by a small dedicated step.
- Reconciled `bootstrap.sh` to be the true source of truth: grouped the skill list by domain, removed dead refs that never installed (Obsidian pack, callstack `agent-device`), and added in-use skills (remotion, last30days).
- Added `asc` (App Store Connect CLI) to the Brewfile; it ships the `asc-*` iOS skills (TestFlight, metadata, release).
- Removed the bundled `ai/skills/last30days/` (~200 files); now installed from the `mvanhorn/last30days-skill` registry instead.
- Bootstrap now symlinks every local skill under `ai/skills/*` automatically (previously hardcoded to `polishing-issues`).
- Added Matt Pocock's skills to bootstrap for async coding workflows like `/grill-me` and `/grill-with-docs`.
- Migrated skills to global installation via `npx skills add --global`. Skills now installed from public registries instead of being bundled in repo.
- Removed `ai/skills/` directory. Skills are now managed by the Skills CLI.
- Added `ai/codex-config.toml` for Codex CLI model settings (gpt-5.2-codex + high reasoning).
- Updated bootstrap to preserve existing Codex config (machine-specific project trusts).

## 2026-01-20

- Removed bun from Brewfile.

## 2026-01-19

- Centralized AI commands and skills under `ai/`, added canonical `AGENTS.md`, and updated bootstrap symlinks for Codex/Claude/Cursor, inspired by https://github.com/steipete/agent-scripts.
- Added `/merge-pr` plus shared `/handoff`, `/pickup`, and `/raise` command templates with slash-command docs.
- Cleaned bootstrap links and ignored Codex system skills cache.

## 2026-01-16

- Expanded `zsh/.zshrc` with additional PATH/setup entries and updated global gitignore entries.
- Added the `/prd-interview` command and trimmed Claude instructions.

## 2025-12-10

- Added the `/create-prompt` command for generating prompt templates.

## 2025-11-26

- Added the baseline `claude/CLAUDE.md` instructions file.

## 2025-11-23

- Added Antigravity PATH setup to `zsh/.zshrc`.

## 2025-11-19

- Updated Claude guidance and switched the default editor from VS Code to Cursor.

## 2025-11-15

- Replaced the old design guide with the `frontend-design` skill.

## 2025-11-10

- Removed coding assistants from the Brewfile.

## 2025-11-09

- Ignored local Claude settings and documented AI CLI dependencies in the README.

## 2025-11-08

- Added comprehensive bootstrap/setup, privacy-focused git config, and expanded README/gitignore.

## 2024-06-11

- Removed ngrok domain configuration.

## 2023-12-06

- Added git push auto-setup remote configuration.

## 2023-11-29

- Initial dotfiles layout with `.env` template and bootstrap foundations.
