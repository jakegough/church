# __TITLE__ (__DATE__)

Shared instructions for AI agents. `CLAUDE.md` just imports this file. Repo-wide rules (engines, toolchain, skills) are in the root `AGENTS.md`.

## Context
- The user is the **teacher/speaker**; you are helping them prepare, not delivering.
- TODO (user to fill in): audience, length in minutes, style.

## Layout
- `slides/`: the quarto deck source.
- `prep/notes.md`: the user's own thoughts. **Treat as their voice and priorities.** Put drafts in new files in `prep/`; don't overwrite existing ones without asking.
- `sources/`: **read-only reference material.** Never edit wording; quote accurately. `sources/index.md` maps themes to passages.
- `dist/`: build output (`.pdf` and `.pptx` are committed, the rest is git-ignored). Build with `make`; preview with `make serve`.

## Working rules
- Ground everything in `sources/`; cite passages precisely. Mark any outside material clearly.
- Keep slides sparse and scannable; discussion questions over lecture.
