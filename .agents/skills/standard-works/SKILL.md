---
name: standard-works
description: Look up and quote the LDS standard works (KJV Old and New Testament, Book of Mormon, Doctrine and Covenants, Pearl of Great Price) from the sibling scriptures-json repo. Use whenever a deck, prep note, or sources/ file needs exact scripture wording, verse ranges, or chapter headings.
---

# Standard works (scriptures-json)

Source: the sibling repo `../scriptures-json` (relative to this repo root; Ben Crowder's `bcbooks/scriptures-json`, public domain). It is read-only reference data, like `sources/`. Never edit it.

For the NIV Bible (comparison only) use the other sibling, `../bible-niv`.

## When to use it

- **Always** pull scripture text from here instead of typing it from memory or pasting from the web. Content rules require accurate quotes.
- Building or filling a `sources/<volume>/<book>.md` file for a lesson.
- Putting a verse or range on a slide, or checking a reference in `prep/notes.md`.
- Checking a book's or chapter's wording or heading before summarizing it.

**Do not use it for** footnotes, chapter summaries (except the original headings it includes), the Bible Dictionary, Topical Guide, JST, the D&C and Pearl of Great Price introductions, Official Declarations, or Come, Follow Me manual text. None of that is in the data. Get those from the user or from Church sources, and mark them clearly as outside material.

## How to look up verses

Use the helper (needs only Python 3, run from the repo root):

```text
python -I .agents/skills/standard-works/lookup.py "Daniel 1:8-17" "D&C 88:118" "Alma 32:21" "1 Nephi 3"
```

- A reference is `Book Chapter[:verses]`. Verses can be a range (`8-17`) or a list (`1,3,5-7`). Omit verses for the whole chapter.
- Output is markdown with `**n** text` per verse, the same shape as the existing `sources/` files.
- Aliases: `D&C`, `JS-H`, `JS-M`, `AofF`. Set `SCRIPTURES_JSON` if the repo lives elsewhere.
- Verify a verse exists before citing it. The script prints `[no such verse]` for a miss.

## Data layout (if you need to go beyond the helper)

Files in `../scriptures-json/`:

| Path | Shape | Use for |
| --- | --- | --- |
| `reference/<volume>-reference.json` | `book -> chapter -> verse -> text`, plus a `heading` key per book/chapter | Direct lookup by reference. **Default choice.** |
| `flat/<volume>-flat.json` | `verses: [{reference, text}]` | Searching text, iterating all verses |
| `<volume>.json` | Full structure: `books[].chapters[].verses[]`, plus title page, testimonies, `lds_slug` | Title pages, testimonies, Book of Mormon headings |

Volumes: `old-testament`, `new-testament`, `book-of-mormon`, `doctrine-and-covenants`, `pearl-of-great-price`.

Quirks:
- D&C is `section -> verse`, with no book level.
- Pearl of Great Price books are `Moses`, `Abraham`, `Joseph Smith—Matthew`, `Joseph Smith—History`, `Articles of Faith`. The reference file also has `last_modified` and `version` keys, so skip non-book keys when iterating.
- The Old Testament uses `Solomon's Song` (not Song of Solomon) and `Psalms`. Check key names with a quick listing if a lookup fails.
- To search by phrase, grep the flat file (for example `rg -i "put off the natural man" ../scriptures-json/flat`).

## Text caveats

- **Quotes are straightened** (`'`, `"`). The existing `sources/` files use curly quotes (`’`). Match the deck's existing convention when pasting, and don't count the difference as a wording change.
- **Small caps are rendered as ALL CAPS** (LORD) and italics are lost, so a few words differ visually from the printed edition. Wording is unaffected.
- The text includes the 2013 edition adjustments. If the user quotes an older printing, flag the difference instead of silently changing it.
- Old and New Testament text is the plain KJV with no JST.

## Citing

- Format as the Church does: `Alma 32:21`, `D&C 88:118`, `Moses 1:39`, `Joseph Smith—History 1:17`.
- In `sources/` files, follow the existing layout (`## KJV`, `### Daniel 1`, bold verse numbers, and an italic line noting lesson highlights).
- Standard-works text is authoritative. NIV is comparison only and must be labelled NIV.
