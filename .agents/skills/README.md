# Project skills

Codex discovers these repository-local skills in `.agents/skills/`. Claude Code does not scan this path, so the root `AGENTS.md` tells agents to read the relevant `SKILL.md` directly.

Build/install/invoke instructions in these skills are generic upstream text; the root `AGENTS.md` (shared `package.json`, Makefiles) takes precedence.

## Quarto authoring

- Upstream repository: <https://github.com/posit-dev/skills>
- Skill directory: <https://github.com/posit-dev/skills/tree/main/quarto/quarto-authoring>
- Category documentation: <https://github.com/posit-dev/skills/blob/main/quarto/README.md>
- Local directory: `quarto-authoring/`
- Installed from: `main` on 2026-11-08
- Declared skill version at installation: `1.4`
- Author: Mickaël Canouil (@mcanouil)
- Declared license: MIT

This is a downloaded copy, not a Git submodule or an automatically updating dependency.
The original installation did not record the upstream commit SHA.

### Updating

Ask Codex:

> Update the project-local quarto-authoring skill from posit-dev/skills,
> path quarto/quarto-authoring. Download a fresh copy into a temporary
> directory first, compare it with the installed copy, preserve any intentional
> local changes, and verify that every local reference in SKILL.md exists.
> Record the upstream commit SHA, update date, and declared skill version in
> .agents/skills/README.md. Show the resulting Git diff for review.

The skill-installer supports downloading to a custom destination with `--dest`,
but refuses to overwrite an existing skill directory. Stage an update separately
before replacing the installed files. Commit reviewed updates along with this
note so the repository records the change history.

Keep repository-specific Quarto installation and invocation rules in the root
`AGENTS.md`; those rules take precedence over the upstream skill's examples.

## Slidev

- Upstream repository: <https://github.com/slidevjs/slidev>
- Skill directory: <https://github.com/slidevjs/slidev/tree/main/skills/slidev>
- Local directory: `slidev/`
- Installed from: `main` on 2026-11-08
- Upstream commit SHA: `437f139ccd4c8482a193b217922e7800a5b3baec`
- Declared skill version at installation: not specified
- Declared license: MIT (upstream skill README)

This is a downloaded copy, not a Git submodule or an automatically updating dependency.
It includes the upstream `SKILL.md`, `README.md`, and all 53 reference files.

### Updating

Ask Codex:

> Update the project-local slidev skill from slidevjs/slidev,
> path skills/slidev. Download a fresh copy into a temporary
> directory first, compare it with the installed copy, preserve any intentional
> local changes, and verify that every local reference in SKILL.md exists.
> Record the upstream commit SHA, update date, and declared skill version in
> .agents/skills/README.md. Show the resulting Git diff for review.

Use the skill-installer's `--dest` option to stage updates separately before
replacing the installed files, as described above for Quarto.

## Marp slides

- Upstream repository and skill directory: <https://github.com/robonuggets/marp-slides>
- Local directory: `marp-slides/`
- Installed from: `master` on 2026-11-08
- Upstream commit SHA: `7ef93e98bcc728d4c2f0a8ea83b0d1ed8982ceef`
- Declared skill version at installation: `2.0`
- Declared license: MIT (upstream README)

This is a downloaded copy, not a Git submodule or an automatically updating dependency.
It includes the upstream `SKILL.md`, `README.md`, and all 22 example decks.

### Updating

Ask Codex:

> Update the project-local marp-slides skill from robonuggets/marp-slides,
> using the repository root on master. Download a fresh copy into a temporary
> directory first, compare it with the installed copy, preserve any intentional
> local changes, and verify that every example referenced in SKILL.md exists.
> Record the upstream commit SHA, update date, and declared skill version in
> .agents/skills/README.md. Show the resulting Git diff for review.

Use the skill-installer with `--path . --name marp-slides` and a separate
`--dest` directory to stage updates before replacing the installed files.

## Standard works

- Written locally for this repo (not an upstream download).
- Local directory: `standard-works/` (`SKILL.md` plus the `lookup.py` helper)
- Data source: sibling repo `../scriptures-json` (<https://github.com/bcbooks/scriptures-json>, public domain), cloned next to this repo.
