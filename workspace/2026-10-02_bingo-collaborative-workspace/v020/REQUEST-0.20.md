# BCW V0.20 request (1 December 2026)

Owner's request, started from V0.19 (BCW `release/0.19` dc472ce) on branch `release/0.20`.

1. **Cubicle map in Resources.** Where the small person cards are (Resources > Personnel >
   Active personnel), show the work cubicles numbered 1 to 8 as cards laid out like the
   office: top row 7, 5 | 3, 1; bottom row 8, 6 | 4, 2. Each card: photo, name, BMT position,
   roles, CSBC SharePoint account, departure date, cubicle number. Reference:
   `inbox/attachments/2026-12-01/image-103917-4670895a.png` (layout),
   `image-104044-ba10e058.png` (where it goes). Selecting a cubicle opens the person's
   deployment information window, with an easy **End deployment** button that ends the
   deployment and returns all their resources (the current way is cumbersome).
2. **Trackers hide finished items.** Tasks and other tracker items that are done or complete
   are hidden unless that status is selected in the filters.
3. **HAL emails through the Assistant.** Ask the Assistant to email someone (e.g. bmt01) from
   HAL's hal@mail.local (the Daily Brief mailbox), e.g. with a folder link to a report to
   review. It could not do this in V0.19. Expand HAL's project-manager tools for the ICPM.

Delivery: build the release and put it on the Transcend with the OpenCode kit changes
(lean settings, fewer approvals, /rampup) and a .bat that applies them (`LEAN-OPENCODE.bat`).
