---
name: docx-template
description: Fill a Word .docx template that has {{marker}} placeholders (reports, letters, forms) from data. For other .docx reading, editing and creating, use officecli-docx.
---

# Fill a .docx template

A template holds markers such as `{{ProjectName}}`. Fill them with `fill-docx.cmd`, which works on a copy and
never changes the template. Word often stores a marker in pieces; `fill-docx.cmd` rejoins them, so a plain
`officecli merge` can miss markers that it fills.

1. See the markers: `officecli view "template.docx" text` (markers in tables, headers and footers are filled too).
2. Write the values to a JSON file. Keys match the markers exactly, case included:
   `{"ProjectName": "Hull 512", "Date": "2 December 2026"}`
3. Fill: `fill-docx.cmd "template.docx" "data.json" "report.docx"` (overwrites report.docx).
4. Read its report: "Replaced keys" counts the filled markers and any unfilled ones are listed. Add the missing keys to
   the JSON and run step 3 again until none are listed.
5. Check: `officecli view "report.docx" text`.

A table that needs one row per item (a list of any length) is not a marker job: fill the rest first, then add the rows
to report.docx with officecli (officecli-docx skill).
