---
name: churchdocs
description: Look up scripture text, other translations, commentary, footnotes, study helps, stories and related material for a verse, chapter or passage using the sibling churchdocs library (LDS standard works in English/Portuguese/German, KJV/NIV/NKJV/NIRV/JPS Bibles, Rashi, CES manuals, scripture stories, Book of Mormon event annotations). Use when a deck or prep note needs to compare translations, find what cites or comments on a passage, find a verse by words, or find a story's source passages.
---

# churchdocs

Source: the sibling repo `../churchdocs` (relative to this repo root). It is read-only reference data for this repo; never edit it from here. Its commands run from its own root (`python -m churchdocs...`), so run them with that as the working directory (for example `cd ../churchdocs` or `Set-Location`).

**Read `../churchdocs/docs/agent-guide.md` before running anything.** It is the current entry point and changes as that repo does; this skill deliberately does not copy it. If a task means editing the churchdocs repo itself, follow its `AGENTS.md`.

Use this skill for all scripture lookups, including plain KJV wording, as well as footnotes, study helps, other translations, commentary, stories, and search.

## Workflow

1. **Normalise the passage to a target**, e.g. `nt/john#3:16`, `bofm/alma#5`, `ot/ps#23:1-6`. Human-readable references are not parsed yet, so convert them yourself (volume path + book slug + `#chapter:verse`). Volumes: `ot/`, `nt/`, `bofm/`, `dc`, `od`, `pgp/`. If a slug is unclear, check `library/lds/scriptures/eng/<volume>/` filenames.
2. **Choose the command by question** (all `python -m churchdocs.<module>`):
   - translations of a verse: `locations editions TARGET`, then `locations show LOCATION` per edition
   - find a verse by words: `text find "words" --scope eng/bibles`
   - commentary, manuals, stories, footnotes, study helps citing a passage: `references lookup TARGET` (`--collection`, `--role`, `--include-chapter`, `--align`)
   - Rashi: `references lookup ... --collection independent/rashi/eng` (JPS numbering; use `--align` for shifted books like Psalms)
   - Book of Mormon speaker/place/time/event: `bookofmormon_context lookup "Alma 5:3"`
   - Topical Guide / Bible Dictionary: `locations show lds/scriptures/eng/tg/<entry>` or `bd/<entry>`
3. Before relying on results, confirm indexes are current: `text status` and `references status` must both say `current`; otherwise `build`.

## Rules when answering

- Quote only text returned by `show`; never reconstruct scripture from memory.
- Cite the location ID (e.g. `bibles/niv/nt/john#3:16`) with every quotation so it can be reopened.
- Portuguese, German and JPS use their own verse numbering; do not reuse a KJV `#3:16` against them. Use `editions` / `--align`.
- Say when a mapping is `review` (unverified; all Portuguese, most German), `broader` (the whole stored group is quoted), `no_counterpart` or `unmapped` (report, don't guess), or an edition is missing from `editions` (e.g. JPS has no NT).
- A citation hit is not an endorsement of a particular interpretation.
- Keep third-party bookofmormon.study annotations separate from official sources, and mark them as outside material in decks.
- There is no story index: follow the guide's "Stories" procedure (chapters, then `references lookup --include-chapter`, then `text find` on phrases, then `bookofmormon_context`).
- Anything pasted into `sources/` must keep the source's wording exactly; label NIV and other non-standard-works translations as comparison only.
