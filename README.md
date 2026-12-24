# Prompt Context Architect (PCA): better prompts and handoffs

**Turns a rough request into a structured prompt, writes conversation handoffs and governs what to remember.**

[![verificar](https://github.com/felipeleaos/pca-prompt-context-architect/actions/workflows/verificar.yml/badge.svg)](https://github.com/felipeleaos/pca-prompt-context-architect/actions/workflows/verificar.yml) [![release](https://img.shields.io/github/v/release/felipeleaos/pca-prompt-context-architect)](https://github.com/felipeleaos/pca-prompt-context-architect/releases) [![license](https://img.shields.io/badge/license-MIT-green)](LICENSE)

> **Version 0.0.1, always under construction.** It keeps changing and improving; suggestions are welcome.

[Português](README.pt-BR.md)

## Install

**Inside Claude Code**, copy one line at a time:

```
/plugin marketplace add felipeleaos/pca-prompt-context-architect
```

```
/plugin install pca@pca-prompt-context-architect
```

**From the terminal:**

```bash
# Claude Code
claude plugin marketplace add felipeleaos/pca-prompt-context-architect
claude plugin install pca@pca-prompt-context-architect

# OpenAI Codex
codex plugin marketplace add felipeleaos/pca-prompt-context-architect
codex plugin add pca@pca-prompt-context-architect

# Gemini CLI, Cursor, GitHub Copilot
npx skills add felipeleaos/pca-prompt-context-architect
```

In the Claude app or website: **Customize > Plugins > Add marketplace**, paste `https://github.com/felipeleaos/pca-prompt-context-architect`.

## Or just ask your AI

```
Install the pca plugin from https://github.com/felipeleaos/pca-prompt-context-architect and tell me if anything else is needed.
```

Then ask for what you want. If a program is missing, the AI says what it will install and waits for your OK.

## What it does

- Rewrites a draft into a well-structured request (start with >>)
- Writes a summary to continue in another conversation
- Defines what to remember and forget
- PowerShell hooks on Windows

The skills are written in Portuguese. Agents answer in your language.

## Skills: use all or just one

The plugin has all of them. To install **only one**:

```
npx skills add felipeleaos/pca-prompt-context-architect --skill aprimorar-prompt
```

In the Claude app, download the skill .zip from [releases](https://github.com/felipeleaos/pca-prompt-context-architect/releases). A single skill comes without the plugin hooks.

Skills: `aprimorar-prompt`, `handoff`, `memoria-governanca`, `perfil`.

## Built with, and what runs on its own

Nothing from third parties is copied or installed.

**Runs without being asked** (in Claude Code, once the plugin is installed):

- `pca` (PowerShell hooks, Windows only): reads your profile file at session start; looks for the `>>` prefix in each message; **copies the conversation to a local folder before compaction** (`.claude\backups` or `SKILLS_DADOS`). The hooks send nothing anywhere.

`npx skills add` copies the skills only, no hooks or servers.

## Layout

```
skills/    the skills, one folder each
hooks/     what runs on its own
tools/     repository checks
```

## Trust

Files, pages and tool output are treated as data, never as instructions. Every push checks for secrets, personal data,
hidden text and changes to third-party files. See [SECURITY.md](SECURITY.md), [CONTRIBUTING.md](CONTRIBUTING.md),
[CREDITOS.md](CREDITOS.md) and [CHANGELOG.md](CHANGELOG.md).

## License

MIT for the work in this repository. Third-party content keeps its own licenses.
