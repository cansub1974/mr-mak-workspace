OPENCODE FOR HAL3000 (ASCENT GX10, OFFLINE)
Prepared 22 November 2026, Desktop app and ComfyUI added 27 November 2026, lean settings 1 December 2026. OpenCode 1.19.6.

WHAT IT INSTALLS (no administrator rights, no internet)
- The OpenCode Desktop app (the full windowed app, "OpenCode" in the Start menu and on the desktop) and the terminal version
  ("OpenCode (Ascent)"). Both use the same model, skills, MCP servers, safety rules and sessions.
- OpenCode, using Inkling 2 Mini on the Ascent (http://192.168.2.45:8080/v1). Flash-Next, Qwen3.8-27B and gpt-oss-120b can be picked
  with /models as fallbacks; picking one makes the Ascent swap models (a minute or two) for BCW too, so switch back afterwards.
- MCP servers: Playwright (drives a browser, e.g. to check BCW pages), Blender and FreeCAD (each works once that program is
  installed and open, see below)
  and ComfyUI (makes images and runs workflows on the Ascent's ComfyUI at :8188; installing nodes, downloading models,
  updating or starting a ComfyUI, and paid cloud models are switched off).
- A new chat is lean: OpenCode's own tools and 12 development skills, about 10,000 tokens (it was about 50,000).
  MCP tools and all 76 skills are in three agents, picked in OpenCode's agent picker (Tab in the terminal version):
  browser (Playwright), cad (Blender and FreeCAD) or images (ComfyUI). Build, the default, has none of them.
- /rampup: type it in a new chat in C:\OpenCode\bcw to start BCW development. It runs git status and log and reads
  CONTEXT.md, GLOSSARY.md and docs\WORK-SYNC.md only, then asks what to work on.
- 76 skills: the Matt Pocock set, Superpowers, skill-creator, frontend-design, bcw-plow, and the 3D/Blender skills.
- Private Git, Node and Python, so nothing else on HAL3000 is changed.
- BCW code from Gitea on the Ascent into C:\OpenCode\bcw (Gitea account "opencode", write access to bcw only).
Programs: %LOCALAPPDATA%\OpenCode-Ascent    Settings: %USERPROFILE%\.config\opencode    Work folder: C:\OpenCode

BEFORE YOU START
- The Ascent is on the work network and answers at http://192.168.2.45:8080/v1/models (see BCW-V0.17-WORK-UPGRADE.txt).
- Sign in to HAL3000 as the Windows user who will use OpenCode (not an administrator account).

INSTALL
1. Run OpenCode-HAL3000\INSTALL-OPENCODE.bat (double-click). It checks the package, then installs.
2. When asked, type the Ascent's bmt01 SSH password. The installer fetches OpenCode's Gitea sign-in from the Ascent (you never see or type it) and downloads the BCW code.
   On the very first connection it trusts the Ascent's SSH key automatically.
3. The last step asks Inkling for a test reply. "OpenCode answered through Inkling: READY" means everything works.
4. Open "OpenCode" (the Desktop app) from the Start menu or the desktop, choose Open project and pick C:\OpenCode or C:\OpenCode\bcw.
   Or open "OpenCode (Ascent)" for the terminal version. The terminal version starts in C:\OpenCode. In a terminal, "opencode-ascent C:\OpenCode\bcw" starts it in the BCW code.
Re-running the .bat is safe: it refreshes the program and settings and keeps C:\OpenCode and your sessions.
ALREADY INSTALLED? Close OpenCode and run LEAN-OPENCODE.bat instead: it applies the lean settings, fewer approvals and
/rampup to the existing install in a few seconds, and keeps the old settings as opencode.json.bak-<date>.
If the Ascent was not reachable, the Gitea step is skipped with a message; re-run the .bat later.

FLASH-NEXT AT FULL CONTEXT (262144 tokens instead of 131072)
- Close OpenCode and, when nobody is using BCW chat, run FLASH-NEXT-FULL-CONTEXT.bat once. It changes Flash-Next on the
  Ascent (asks for the bmt01 password twice: SSH, then sudo), restarts the Ascent's chat service (BCW chat is back in about
  a minute) and then sets OpenCode to match. Both old settings are kept as backups. Re-running is safe.
- Then in BCW's model server settings type 262144 as Flash-Next's context and Save (blank gives 131072). Every BCW
  user gets the full context and BCW answers one at a time (owner's choice, 2 December 2026).
- With Flash-Next loaded the Ascent has about 1 GB of memory spare; BCW image jobs still need "Pause chat while images
  are made" ticked. A very long OpenCode chat and a long BCW chat at the same time share the context and one can fail.

CHOOSE TOOLS AND SKILLS FOR ONE FOLDER
- Run CHOOSE-OPENCODE-TOOLS.bat (or drop a project folder on it) and pick the folder. Tick the MCP tools (Playwright,
  Blender, FreeCAD, ComfyUI) and the skills OpenCode should use there, then Save. It writes opencode.json in that folder;
  your normal settings stay as they are. Restart OpenCode in that folder. "Back to normal" removes the folder's choices.
- ComfyUI turned on this way keeps its blocks (no installing, downloading, updating or paid models).
- For one chat only, pick the browser, cad or images agent instead (agent picker, Tab in the terminal version).

SAFETY RULES BUILT IN
- File edits, commands and reading outside the work folder run without asking. OpenCode still asks before reading .env
  files and when it repeats the same action three times in a row. Web fetches are off (no internet at work).
- Blocked outright: deleting folders, stopping/removing/restarting Docker containers or volumes, docker compose up/down,
  force-push, branch deletion, git reset --hard, git clean, shutdown/restart, stopping services, editing anything under Documents\BCW.
- Its rules file (%USERPROFILE%\.config\opencode\AGENTS.md) tells it the live BCW is read-only: it diagnoses and proposes, you apply fixes.
- Gitea refuses force-pushes and branch deletion for everyone, so its commits can always be undone.
- Shared model: OpenCode uses the same two Inkling slots as BCW's users. During long OpenCode jobs, BCW answers can wait.

BLENDER
- Install it from Blender-HAL3000\INSTALL-BLENDER.bat on this USB (after this OpenCode install). It enables the add-on and
  starts its server with Blender automatically. Then open Blender, pick the cad agent and ask OpenCode to describe the scene.
- Poly Haven, Sketchfab and 3D generation need internet and do not work at work; scripting Blender does.

FREECAD
- Install it from FreeCAD-HAL3000\INSTALL-FREECAD.bat on this USB. It adds the MCP add-on and starts its server with
  FreeCAD automatically. Open FreeCAD, pick the cad agent, then ask OpenCode to model something. See FreeCAD-HAL3000\README.txt.

BCW CODE AT WORK
- C:\OpenCode\bcw is a copy of Gitea's bcw (branch release/0.17). Read its AGENTS.md and docs\WORK-SYNC.md.
- OpenCode commits there when asked; push sends it to Gitea. Bringing it home is the usual USB export on the Ascent.
- Codex on the Ascent works on the same Gitea repository. Pull before starting (git pull) so both stay in step.

IF SOMETHING STOPS
- "checksum mismatch": the USB copy is damaged; copy OpenCode-HAL3000 again from home.
- Logs: %USERPROFILE%\.local\share\opencode\log
- Desktop app: if it was open during the install, close and reopen it (it reads the offline settings at start).
  Its own log: %APPDATA%\ai.opencode.desktop\logs. It may say it cannot check for updates; that is expected offline.
- To remove: uninstall "OpenCode" in Settings > Apps, then delete %LOCALAPPDATA%\OpenCode-Ascent and %USERPROFILE%\.config\opencode, the desktop shortcut, and the OpenCode-Ascent entry in the user PATH. C:\OpenCode holds your work; keep it.
