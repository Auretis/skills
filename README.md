# Auretis skills for coding agents

Skills that let a coding agent (Claude Code, Codex, Cursor and others) set up
[Auretis](https://auretis.ai) end-to-end tests in your repository.

## Install

Paste this into your coding agent:

```text
Set up Auretis tests in this repository by following
https://raw.githubusercontent.com/Auretis/skills/main/skills/auretis-setup/SKILL.md
```

Or install the skill with the [skills](https://github.com/vercel-labs/skills)
installer (needs Node.js):

```sh
npx skills add auretis/skills
```

## What it does

`auretis-setup` is deliberately small. It installs the `auretis` CLI with the
same script the docs give humans (`curl -fsSL https://downloads.auretis.ai/install.sh | sh`,
no sudo), asks you to put your API token in `.env.auretis` yourself, and runs
`auretis init`.

Everything else comes from the CLI, so it always matches the version you have
installed:

- `auretis init` writes short instructions for coding agents under
  `tests/auretis/` and an `auretis` skill. It changes your own root
  `AGENTS.md` or `CLAUDE.md` only if you agree.
- `auretis guide workflow` is how to write, check and push tests, and
  `auretis schema <kind>` prints the exact file format.
- `auretis lint` reports every problem with the file, line and fix.

The skill never asks for your token in the chat and never pushes tests unless
you ask.

## Development

`scripts/check-stub.sh` checks that every skill names only commands, guide
topics and flags the installed CLI has. CI runs it on every change and weekly
against the latest stable CLI.

## License

Apache-2.0. See [LICENSE](LICENSE).
