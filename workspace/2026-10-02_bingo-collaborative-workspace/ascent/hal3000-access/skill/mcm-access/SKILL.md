---
name: mcm-access
description: Changes to the MCM Access database (forms, reports, queries, VBA, tables) on HAL3000. Covers the working copy in C:\OpenCode\mcm, its build and export commands, and the tables and fields BCW reads that must not change.
---

# MCM Access database (HAL3000)

The MCM database is production: BCW's Sailing readiness reads it, and people edit it in Access.

- Change only the working copy in `C:\OpenCode\mcm`, whichever folder this chat was opened in. The `.accdb`
  there is disposable; `<name>.accdb.src\` is its text source, with Git history in `C:\OpenCode\mcm`. Never
  open, copy over, rename or write the production MCM database, wherever it is. Applying a change to
  production is the owner's step. No `C:\OpenCode\mcm\.mcm-dev.json` means no working copy yet: ask the
  owner to run START-MCM-DEV.bat.
- Edit the text source with the `ms-access-vcs` skill: read its SKILL.md and the reference for the object
  type before editing. The export format is 4.1.2 (forms and reports are `.bas`, as the skill describes).
- After editing, rebuild the working copy and check it:
  `powershell -NoProfile -ExecutionPolicy Bypass -File C:\OpenCode\mcm\tools\Mcm-Dev.ps1 build`
  It prints `Build OK` or `BUILD FAILED` with the log to read. Commit in `C:\OpenCode\mcm` when it builds.
- If the owner changed the working copy in Access by hand, run `Mcm-Dev.ps1 export` first, then review `git diff`.
- BCW reads these tables and fields. Never rename or delete them or change their type; new fields are fine:
  tblSWBS (SWBSID, SWBS, Name); tblComponent (CompID, SWBSID, EIC, CType, Description, Classification, Location,
  OD, Size, DefstanClass, isHard, HardVal, LinkHPHV, TankType, isSSCB, isSACR, isDKDP, isMICR, isMST1-isMST9);
  tblNCR (NCRID, CompID, IdentDate, NCRType, NCRTitle, SWBS, NCRCategory, References, Description, Impact, Options,
  Recommendation, NCRReviewDate, NCRExpiry, NCROpen, CreatedBy, EndorsedBy); tblRiskAssess (RAID, NCRID, SSNID,
  Title, HazardStatement, Description, RawProbability, RawSeverity, RawImpact, ResProbability, ResSeverity,
  ResImpact, RiskStatus); tblRiskAssess_MCMEvent (RAID, EventID, MCMProbability, MCMSeverity, MCMRiskNotes,
  IsClosed); tblMitigations (RAID, EventID, MitID, Mitigation, CatState); lookups tblMCMEvent (EventID, MCMEvent),
  tblProbability (RiskProbID, RiskProb), tblSeverity (RiskImpactID, RiskImpact), tblClassification (ClassID,
  Classification), tblLocation (LocationID, Location), tblType (TypeID, Type), tblMST (MSTID, MSTNumber, MSTName),
  tblPeople (PersID, PersName, Organization). Allowed values BCW checks: RiskStatus Open/Closed; CatState 0/1/2;
  NCRType Defect/Deviation/Concession; NCRCategory SSCB/Safety Critical/None.
- If `Mcm-Dev.ps1` reports LINKED TABLES, the working copy's forms and queries read and write live data in
  another file: do not open forms or run queries that change data; edit the source and build only.
- Table data is not exported to Git; keep it that way (no personal or project records in the repository).
