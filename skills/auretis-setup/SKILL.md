---
name: auretis-setup
description: Install the Auretis CLI and set up Auretis end-to-end tests in this repository. Use when the user asks to install, set up or try Auretis, or to add Auretis tests to a repository that does not have them yet.
---

# Set up Auretis

This is a discovery stub, not the usage guide. The `auretis` CLI serves the
instructions that match its installed version, so follow what it prints over
anything you remember about Auretis.

## 1. Make sure the CLI is installed and current

Run `auretis --version`. If the command is not found, or the version is older
than v0.2.0, install it:

```sh
curl -fsSL https://downloads.auretis.ai/install.sh | sh
```

The script needs no sudo, never prompts, and replaces an older copy in place.
Its last line says where it installed the binary. If that directory is not on
`PATH`, use the full path for every `auretis` command below. Do not use
`auretis upgrade` here: it only replaces copies the install script put there.

## 2. Already set up?

If `auretis.config.yaml` exists in the repository, setup is done. Run
`auretis guide workflow` and follow it. Stop here.

## 3. The API token (the human does this)

1. Make sure `.gitignore` has a line `.env.auretis`; add it if missing.
2. Ask the human to create an API token in the Auretis dashboard and put it in
   a file named `.env.auretis` at the repository root, as
   `AURETIS_TOKEN=<token>`. They do this themselves.
3. Never ask the human to paste the token into the chat, and never read,
   print or open `.env.auretis`.
4. Wait until the human says the file is in place.

## 4. Run init

Ask the human: "Should I add a short pointer to the Auretis instructions to
your root AGENTS.md (and CLAUDE.md, if you have one)? It helps coding agents
find the tests." Then run:

```sh
auretis init                        # if they said no
auretis init --root-instructions    # if they said yes
```

If it exits with code 4, the token is missing or rejected: tell the human what
the error says and go back to step 3. For any other failure, show the human
the error as printed.

`init` writes short instructions for coding agents under `tests/auretis/` and
an `auretis` skill, which take over from this stub for all later work.

## 5. Write the first test

Run `auretis guide workflow` and follow it.

## Rules

- Never read, print or ask for the API token or secret values.
- Never run `auretis push` unless the human asks for it.
