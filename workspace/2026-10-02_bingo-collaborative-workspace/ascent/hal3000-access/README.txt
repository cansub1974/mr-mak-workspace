MCM DATABASE DEVELOPMENT WITH OPENCODE (HAL3000, OFFLINE)
Prepared 1 December 2026. MSAccess VCS add-in v5.1.0 (joyfullservice, github.com/joyfullservice/msaccess-vcs-addin),
ms-access-vcs skill (Paramount Software, CC BY-SA 4.0).

HOW IT WORKS
- OpenCode never touches the real MCM database. START-MCM-DEV.bat copies it to C:\OpenCode\mcm and exports the copy
  as text files (forms, reports, queries, VBA, table designs) with a Git history. Table DATA is not exported.
- OpenCode edits those text files (its ms-access-vcs skill knows the format), then rebuilds the working copy from them
  to check the change works. You open the working copy in Access to try it.
- Putting a finished change into the real MCM database is your step (below), with a backup.

INSTALL (once, as the Windows user who uses OpenCode)
1. Close Microsoft Access.
2. Run Access-HAL3000\INSTALL-ACCESS-KIT.bat. It:
   - installs the VCS add-in for you (a "Version Control" tab appears in Access);
   - adds two OpenCode skills, ms-access-vcs and mcm-access (the MCM rules). They work from any folder and OpenCode
     reads them only when a chat is about MCM or Access (restart OpenCode afterwards);
   - puts Mcm-Dev.ps1 in C:\OpenCode\mcm\tools and lets Access trust C:\OpenCode\mcm (that folder only) for the working copy.
   The Access add-in only adds a "Version Control" tab inside Access and does nothing until the kit uses it.
   Re-running INSTALL-OPENCODE.bat later replaces OpenCode's skills: run INSTALL-ACCESS-KIT.bat again after it.
3. Run Access-HAL3000\START-MCM-DEV.bat and choose the MCM database file (the one BCW uses). It is only copied.
   If it reports LINKED TABLES, the copy still reads and writes those tables in another file: do not change data
   through the copy's forms.

WORK WITH OPENCODE
- In OpenCode, in whatever folder you are working in, ask for example:
  "In the MCM working copy, add a Due date column to the mitigations form and rebuild it."
- OpenCode edits the text, runs  Mcm-Dev.ps1 build  and reports "Build OK" or the error. It commits when it builds.
- Changed something in the working copy in Access yourself? Run, in PowerShell:
    powershell -NoProfile -ExecutionPolicy Bypass -File C:\OpenCode\mcm\tools\Mcm-Dev.ps1 export
  (It refuses while there are uncommitted text edits, because an export overwrites them.)
- Mcm-Dev.ps1 status shows the working copy, uncommitted changes and any linked tables.
- After a rebuild, small "Right =" / "Bottom =" changes in forms are Access saving window sizes; they are harmless.
- Close Access before running Mcm-Dev.ps1 (it uses its own hidden Access).

PUT A CHANGE INTO THE REAL MCM DATABASE (you, in Access)
1. Make sure nobody is using MCM, and copy the real MCM file to a dated backup.
2. Open the real MCM database in Access and recreate the change (or copy the changed form/query/module from the
   working copy: in the real database, External Data > New Data Source > From Database > Access, choose the working
   copy, Import the object, replacing the old one).
3. Check BCW: Project > Sailing readiness still loads. BCW reads the tables and fields listed in the mcm-access skill;
   OpenCode is told never to rename or remove them.

START AGAIN WITH A FRESH COPY
- Run START-MCM-DEV.bat again. The previous working copy is moved to C:\OpenCode\mcm\previous-<date>; the Git
  history is kept.

REMOVE
- Access: Version Control tab > Options > Settings > Uninstall. Delete C:\OpenCode\mcm when no longer needed.
- OpenCode: delete the folders ms-access-vcs and mcm-access in %USERPROFILE%\.config\opencode\skills.
- Access trusted location "MCM-Dev-Kit-Work": File > Options > Trust Center > Trust Center Settings > Trusted Locations.
