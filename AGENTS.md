# AGENTS.md

## Mandatory context

Before proposing or editing code, read:

- `AIDER_REPO_MAP.md`
- `WARBAND_MAP.md`

## Project

This is a Mount & Blade: Warband Module System 1.171 mod based on Native.

## Rules

- Do not edit generated `.txt` files unless explicitly requested.
- Prefer editing `module_*.py` files.
- Make small, focused changes.
- Do not refactor unrelated files.
- Do not rename IDs, constants, troops, factions, scripts, quests or items unless explicitly requested.

## Before editing

First explain:

1. Which files you plan to touch.
2. Why those files are relevant.
3. What risk the change has.

Wait for approval before editing if the change affects more than one system.

## After editing

Tell the user to run:

```bat
build_module.bat