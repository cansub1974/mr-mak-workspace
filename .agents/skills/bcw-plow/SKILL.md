---
name: bcw-plow
description: Prepares or revises a BCW Plan of the Week (PLOW) draft using the previous presentation, captured project facts and PM-confirmed changes. Applies to PLOW reporting sessions and draft corrections.
---

# Prepare the PLOW draft

## Draft first

1. Use the cycle ID, current version and evidence supplied for this turn. Produce
   the editable draft immediately; put essential missing information in the
   draft's concerns or the accompanying confirmation list. Questions come after
   the first saved draft, rather than before it.
2. Use the PM's latest corrections and current editable sections first. Captured
   task, milestone, deployment and FTE records describe current status. Previous
   slides are reference; conversation-history excerpts are leads requiring PM
   confirmation. Only explicit PM confirmation establishes new accomplishments.
3. Preserve each discipline unless the PM reports a change. Omit unchanged
   discipline keys from the proposal. BCW then retains the previous slide's text
   and formatting. With no previous PLOW, omit unsupported discipline updates;
   BCW marks them awaiting confirmation. List missing or stale sources alongside
   the draft without inventing facts or delaying its preparation.
4. Save concise `discussion` and `next_week` strings, one complete point per
   newline, plus changed discipline strings when supported. The discipline keys
   are `mechanical`, `electrical`, `navarc`, `navarc_remote`, `combat`, `subsafe`.
   Aim for 650 characters per slide section. Put pending confirmations in
   `discussion`. Use the requested language; bilingual text requires human QC.
5. Call `propose_reporting_draft` once with `cycle_id`, the supplied `version`,
   `evidence_ids: ["pm:interview"]` and `sections`. A successful response with
   `state: "draft"` is completion. Reply briefly that the draft is ready for
   review. If the version is rejected as stale, obtain current reporting context
   once and save against that version. If saving fails, report the failure and
   retain the PM's answer; do not claim the draft was saved.

## Corrections and completion

Revise the saved draft from the PM's correction; preserve unaffected sections.
Use supplied facts directly. Read `get_reporting_context` only when the turn's
facts are missing or stale; read history only for a specific unresolved lead.
Keep private transcripts, tool names and record IDs out of slide text.

The model supplies narrative. BCW creates editable tables, deployment summaries,
FTE charts and PowerPoint layouts from captured sources. BCW formats ranges as
`28 Sep - 03 Oct 2026` or `05-09 Oct 2026`, and names the file using the actual
coverage, for example `PLOW (Week 46 & 47) 03-09 Oct 2026.pptx`.

Completion means a saved private draft ready for the PM to edit and confirm.
PowerPoint generation follows the PM's explicit content and exception review.
Engineering readiness, approvals, dates and hours need their own evidence.
Use only the connected BCW reporting tools; permissions and publication remain
with the signed-in human.

## Example

PM: “Electrical reviewed propulsion measurements; no change in other disciplines.
Next week obtain the supporting test record.”

Save `electrical: "Reviewed propulsion measurements."`,
`discussion: "Supporting test record remains outstanding."`, and
`next_week: "Obtain the supporting test record."`. Omit the other five discipline
keys. BCW preserves those five sections from the selected previous PLOW.

The tool's `sections` values are plain strings, not objects with a `text` field:

```json
{"cycle_id":"CURRENT_CYCLE_ID","version":3,"evidence_ids":["pm:interview"],"sections":{"electrical":"Reviewed propulsion measurements.","discussion":"Supporting test record remains outstanding.","next_week":"Obtain the supporting test record."}}
```

Replace the example cycle ID and version with this turn's supplied values.
