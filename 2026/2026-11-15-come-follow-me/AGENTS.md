# Come, Follow Me lesson prep: Nov 15, 2026 (Lesson 46, Daniel 1–7)

Shared instructions for AI agents (Claude Code, Codex, etc.). `CLAUDE.md` just imports this file. Repo-wide rules (engines, make targets, skills) are in the root `AGENTS.md`.

## Context
- Lesson: *Come, Follow Me: Old Testament 2026*, "November 9–15. 'There Is No Other God That Can Deliver': Daniel 1–7."
- The user is the **teacher** preparing to teach this lesson on **2026-11-15**. You are helping them prepare, not teaching.
- TODO (user to fill in): class audience, class length in minutes, teaching style (e.g. discussion-heavy, little lecturing).

## Layout
- `sources/` is **read-only reference material.** Never edit wording. Quote it accurately.
  - `lesson-46-manual.md`: the official manual lesson (online version, lightly cleaned). The primary guide.
  - `lesson-46-print-manual.pdf`: the same lesson from the print manual. Reference copy only; the markdown above has the same content.
  - Scriptures: one file per book, grouped in `old-testament/`, `new-testament/`, `book-of-mormon/`, `doctrine-and-covenants/` (a single book), `pearl-of-great-price/`. Each file has the referenced passages in **KJV (authoritative)** and, for Bible books, **NIV** (comparison only; label it as NIV when used).
  - `study-helps/`: one file per entry (currently the Bible Dictionary entry on Daniel).
  - `uchtdorf-2015-be-not-afraid.md`: President Uchtdorf, October 2015 General Conference, a companion talk the manual points to.
  - `index.md`: themes mapped to source passages. Start here to find material.
- `slides/` is the **Slidev** deck: `slides.md` (one slide per discussion question: `layout: scripture`, `ref:` scripture reference, `# question`, then bullets in `<v-clicks>`), `layouts/scripture.vue`, `style.css`. Read `.agents/skills/slidev/SKILL.md` before editing. From this folder: `make serve` to author, `make` for `dist/<name>.pdf` and `.pptx`. The pptx builder only understands the heading + `ref:` + bullets shape, so keep slides in that shape or extend `tools/slidev-to-pptx.mjs`. Its dark/gold theme can be tuned with an optional `pptx:` headmatter block (see the script header).
- `dist/` is build output; the `.pdf` and `.pptx` are committed, anything else is git-ignored.
- `prep/` is the teacher's workspace and where agent output goes.
  - `notes.md`: the teacher's own thoughts, stories, and questions. **Treat as the teacher's voice and priorities.**
  - Put drafts (outline, handout, discussion questions) in new files here; don't overwrite existing ones without asking.

## Working rules
- Ground everything in the sources. Cite scripture as e.g. `Daniel 3:17–18` and the source file. Don't invent quotes, doctrine, or historical claims; if you add outside material, mark it clearly as outside the sources.
- Use KJV for quoting unless asked for NIV.
- Prefer discussion questions and application over lecture content. Keep drafts concise and scannable.
- Suggestions should fit the stated class length; include rough timings when drafting an outline.
- Tone: reverent, plain, faithful to Church teachings.
