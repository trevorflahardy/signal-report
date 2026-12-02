# Signal: Team 12 written report

CIS 4250 final project, Group 12 (LinkedIn Warriors). The report is due 4 December 2026 at 11:59 pm. It is the source for the PDF we submit on Canvas.

## Build

```sh
typst compile --font-path fonts main.typ signal-report.pdf
```

`typst watch --font-path fonts main.typ signal-report.pdf` rebuilds the PDF every time a file is saved. The body font is Crimson Pro and the heading font is Source Sans 3, both vendored under `fonts/` (SIL Open Font License), so `--font-path fonts` is required. `.vscode/settings.json` points the Tinymist extension at the same folder.

## Layout

- `main.typ`: the title page fields (from the professor's proposal template), the table of contents, and the section includes, in order.
- `template.typ`: page and type styles, matching the CNT 4419 class-notes book: 12 pt Crimson Pro body, justified, sans headings in Source Sans 3, one blue accent, and a running header with the current section. Table captions sit above the table. References are an IEEE numbered list.
- `refs.yml`: every source, in Typst's Hayagriva bibliography format. `sections/09-references.typ` prints the ones the text cites, in IEEE style, numbered in order of first citation.
- `fonts/`: vendored Crimson Pro and Source Sans 3 with their licenses.
- `sections/`: one file per template section. Body paragraphs have one sentence per line, so `git diff` shows changes sentence by sentence. A single line break inside a paragraph does not show up in the PDF. A blank line starts a new paragraph.

## Typst markup used here

- `_italic_` and `*bold*`. A literal `*`, `_`, `#`, `$`, `@`, `<`, `[`, `]`, or `~` needs a backslash in front of it.
- Tables are `#figure(kind: table, caption: [...], table(...))`. The first argument after `columns:` is the header row.
- `#table-note[...]` adds the small note under a table.
- Web addresses are `#link("https://...")[text]`.
- Citations are `@key`, where the key is an entry in `refs.yml`. `@key[p. 12]` adds a page, giving [n, p. 12]. To add a source, add an entry to `refs.yml` and cite it.

## History

- `Import report from the team Google Doc`: the Written Essay tab as it stood on 9 November 2026.
- `Close open items and recheck legal statuses`: every TODO is filled in, the AI disclosure appendix is complete, and the legal statuses are rechecked as of 9 November 2026.
- `Revise prose after red-team review`: sentences that read as machine-written are rewritten. No facts or citations change in this commit.

- `Final revision in the team's voice`: on 19 November 2026 the body prose was rewritten section by section, the November lectures (risk analysis, ACM CARE, RESOLVEDD) were tied in, every Works Cited link was rechecked, and time-sensitive figures and legal statuses were updated to that date. The 9 November text is kept in `_backup-2026-11-09-draft/`.

Run `git log --stat` for the full list and `git diff HEAD~1 --word-diff` to see what the last commit changed.
