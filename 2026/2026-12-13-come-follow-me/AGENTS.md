# Come, Follow Me lesson prep: Dec 13, 2026 (Haggai 1–2; Zechariah 1–4; 7–14, "Holiness Unto the Lord")

Shared instructions for AI agents (Claude Code, Codex, etc.). `CLAUDE.md` just imports this file. Repo-wide rules (engines, make targets, skills) are in the root `AGENTS.md`.

## Context
- Lesson: *Come, Follow Me: Old Testament 2026*, "December 7–13. 'Holiness unto the Lord': Haggai 1–2; Zechariah 1–4; 7–14."
- The user is the **teacher** preparing to teach this lesson on **2026-12-13**. You are helping them prepare, not teaching.
- Central idea: rebuilding the temple means rebuilding a holy people. "Holiness unto the Lord" must be engraved not just on a temple wall, but on every heart.
- TODO (user to fill in): class audience, class length in minutes, teaching style (e.g. discussion-heavy, little lecturing).

## Layout
- `sources/` is **read-only reference material.** Never edit wording. Quote it accurately.
  - `december_713_holiness_unto_the_lord_haggai_12_zechariah_14_714.md`: the official manual lesson (online version). The primary guide.
  - `old-testament/haggai.md`: KJV text of the lesson's Haggai passages, plus NIV/NKJV comparison (labelled).
  - `FollowHimPodcast.Ep50.md` / `.full.md`: Follow Him podcast, episode 50 (summary and full transcript). Outside material; cite it as the podcast.
  - `joshdowns.com/haggai-zechariah-study-and-teaching-guide.md`: outside teaching guide. Cite as such.
  - PDFs in `sources/` are reference copies of the markdown above.
- Zechariah KJV is not yet copied into `sources/`. For KJV wording use the churchdocs library (`.agents/skills/churchdocs/SKILL.md`, `../churchdocs`): `python -m churchdocs.locations show lds/scriptures/eng/ot/zech#9:9` (run from `../churchdocs`).
- `prep/notes.md`: the teacher's own thoughts, stories, and questions. **Treat as the teacher's voice and priorities.**
- `prep/haggai-1-5-translations-and-commentary.md`: prep work on Haggai 1–5 translations and commentary.
- `slides/outline.md`: the slide-by-slide plan the deck follows. It has open items to check.
- `slides/slides.md`: the **Slidev** deck. One scripture slide per teaching point (`layout: scripture`, `ref:` the passage, `## heading`, bullets in `<v-clicks>`). Layouts in `slides/layouts/`, theme in `slides/style.css`. Read `.agents/skills/slidev/SKILL.md` before editing. From this folder: `make serve` to author, `make` for `dist/<name>.pdf` and `.pptx`. The pptx builder only understands the heading + `ref:` + bullets shape, so keep slides in that shape or extend `tools/slidev-to-pptx.mjs`.
- `dist/` is build output; the `.pdf` and `.pptx` are committed, anything else is git-ignored.

## Working rules
- Ground everything in the sources. Cite scripture as e.g. `Haggai 1:4` and the source file. Don't invent quotes, doctrine, or historical claims; mark outside material clearly (podcast, teaching guide, commentary).
- Use KJV for quoting. Label NIV/NKJV as comparison only.
- Prefer discussion questions and application over lecture content. Keep slides sparse and scannable.
- Tone: reverent, plain, faithful to Church teachings.
