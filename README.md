# Auretis skill for coding agents

A skill that lets a coding agent (Claude Code, Codex, Cursor and others) set
up and write [Auretis](https://auretis.ai) end-to-end tests in your
repository.

## Install

Paste this into your coding agent:

```text
Set up Auretis tests in this repository by following
https://raw.githubusercontent.com/Auretis/skills/main/skills/auretis/SKILL.md
```

Or install the skill with the [skills](https://github.com/vercel-labs/skills)
installer (needs Node.js):

```sh
npx skills add auretis/skills
```

## What it does

Two things: install or update the `auretis` CLI, then run
`auretis guide workflow` and follow it. Everything else comes from the CLI,
so it always matches the version you have installed: setup (you put your API
token in `.env.auretis` yourself; it is never asked for in the chat), how to
write, check and push tests, and the rules agents must follow.

## Development

`scripts/check-stub.sh` checks that the skill names only commands, guide
topics and flags the installed CLI has. CI runs it on every change and weekly
against the latest stable CLI.

## License

Apache-2.0. See [LICENSE](LICENSE).
