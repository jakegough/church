# Agent instructions (Claude, Codex, and other agents)

This repo holds many presentations (church lessons and talks), one folder per deck. Each deck is authored in one of three engines: **Slidev**, **Marp**, or **Quarto**. The toolchain is shared; each deck has a thin Makefile.

## Layout

```text
Makefile, package.json   repo-level: shared toolchain install, build-all, scaffolding
mk/                      shared make fragments (slidev.mk, marp.mk, quarto.mk, ...) that deck Makefiles include
tools/                   shared scripts (slidev-to-pptx.mjs, new-deck.sh)
templates/<engine>/      starting point for a new deck, one per engine
.agents/skills/          authoring skills for each engine (see "Skills")
.tools/, node_modules/   installed toolchain (git-ignored)
YYYY/YYYY-MM-DD-slug/    one folder per presentation
  Makefile               `include ../../mk/<engine>.mk`
  AGENTS.md, CLAUDE.md   deck-specific context (CLAUDE.md just imports AGENTS.md)
  slides/                the engine's source (slides.md or slides.qmd, layouts/, style.css, ...)
  prep/, sources/        teacher's notes and read-only reference material (optional)
  dist/                  build output: pdf / pptx are committed; html / spa are git-ignored
```

Conventions: the entry file is always `slides/slides.md` (Slidev, Marp) or `slides/slides.qmd` (Quarto). Outputs are always `dist/<deck-folder-name>.<ext>`. Never put per-deck `node_modules`, `package.json`, or `.gitignore` files in a deck; add shared dependencies to the root `package.json`.

## Everyday commands (always use these, not raw engine CLIs)

Run from the repo root:

| Command | Does |
| --- | --- |
| `make` / `make help` | List repo targets (downloads nothing) |
| `make install` | Shared toolchain: npm deps (Slidev, Marp, pptxgenjs) and Chromium for PDF export. Needs Node >= 22.12 |
| `make install-quarto` | Quarto into `.tools/quarto` (only needed for Quarto decks; `QUARTO_VERSION=x.y.z` pins) |
| `make check` | Verify node / slidev / marp / quarto |
| `make list` | Decks and their engines |
| `make build` | Build every deck's distributables |
| `make new ENGINE=slidev\|marp\|quarto NAME=YYYY-MM-DD-slug` | Scaffold a deck from `templates/` |

Run from inside a deck (`cd 2026/<deck>`; `make help` shows that deck's targets):

| Engine | `make serve` | Distributables (`make` builds all of them) |
| --- | --- | --- |
| Slidev | live dev server | `pdf` (one page per slide, fully revealed), `pptx` (native, editable), `spa` (static site) |
| Marp | live preview | `pdf`, `pptx` (images, **not** editable), `html` |
| Quarto | live preview | `html` (revealjs, one file), `pptx` (native). No PDF: it needs LaTeX |

Any build target installs missing npm deps automatically. A deck can narrow what `make` builds by setting `FORMATS := pdf` before its `include`.

**These rules override the skills' own examples.** The skills below suggest `pnpm create slidev`, global installs, or a system `quarto`; here, use the root `package.json` and the Makefiles instead. Quarto is a local install: `.tools/quarto/bin/quarto` (`quarto.cmd` on Windows), or a system `quarto` if present; the Makefiles pick it up themselves. Never commit `.tools/` or `node_modules/`. In `dist/`, only the `.pdf` and `.pptx` are committed (rebuild and commit them when slides change); the rest is git-ignored.

## Skills

Skills live in `.agents/skills/` (Codex finds them there; Claude Code does not auto-discover this path, so **read the relevant `SKILL.md` yourself** before authoring in an engine):

- Slidev: `.agents/skills/slidev/SKILL.md`. Reference files under `references/`.
- Marp: `.agents/skills/marp-slides/SKILL.md`. Example decks under `examples/`.
- Quarto: `.agents/skills/quarto-authoring/SKILL.md`. Reference files under `references/`.

- Churchdocs library: `.agents/skills/churchdocs/SKILL.md`. Scripture text, translations, footnotes, study helps, commentary, stories and search from the sibling `../churchdocs` repo; read its `docs/agent-guide.md` first. Use it whenever you quote scripture.

Provenance and update instructions: `.agents/skills/README.md`.

## Choosing an engine for a new deck

- **Slidev**: most flexible (Vue layouts, click animations, custom CSS), and the only one here that exports an *editable* PPTX (via `tools/slidev-to-pptx.mjs`, which only understands heading + bullets slides with an optional `ref:`; extend it if a deck needs more). Used by the existing deck.
- **Marp**: simplest plain-markdown decks; good PDF/HTML, but its PPTX is flat images.
- **Quarto**: best when you want native PowerPoint from one source or citations/cross-refs; heaviest install.

## Adding a presentation

1. `make new ENGINE=<engine> NAME=YYYY-MM-DD-slug` (creates `YYYY/NAME/` from the template, with Makefile, AGENTS.md, `slides/`, `prep/`, `sources/`).
2. Fill in the deck's `AGENTS.md` TODOs (audience, minutes, style) and `prep/notes.md`.
3. `cd YYYY/NAME && make serve` while authoring; `make` to produce `dist/`.
4. Improve a template or `mk/*.mk` when you find a gap, so the next deck benefits. Don't fork build logic into a deck Makefile unless the deck is truly different.

## Content rules (all decks)

- The user is the **teacher/speaker**; you help them prepare, not deliver.
- `sources/` is read-only reference material: never edit its wording, quote it accurately. `prep/notes.md` is the user's own voice: treat it as priorities; put drafts in new files rather than overwriting.
- Ground content in the sources and cite precisely; mark any outside material clearly. Tone: reverent, plain, faithful to Church teachings.
