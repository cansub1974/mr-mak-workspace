WEB APPS FOR HAL3000 (OFFLINE)
Prepared 3 December 2026. Needs OpenCode (OpenCode-HAL3000) and Docker Desktop, which HAL3000 already runs for BCW.

WHAT IT ADDS
- An apps server in Docker, separate from BCW: colleagues open http://<HAL3000's address>:8090/ in their own browser.
  The front page lists the apps; each app has its own address, e.g. http://<address>:8090/beam-check/.
- An offline library store, so OpenCode can install web libraries with no internet: React, Vite, TypeScript, Tailwind,
  charts (ECharts, Plotly, d3), 3D (Three.js), tables, units and maths (math.js), equations (KaTeX), Excel, CSV, PDF and
  forms. Calculations run in Python: FastAPI, numpy, scipy, pandas, pint (units), sympy and openpyxl.
- A starter app (a beam check: page, Python calculation and charts) that OpenCode copies for each new app.
- Documentation for React, Vite, Tailwind and FastAPI, and the web-apps skill that tells OpenCode how to build, test and
  publish an app.

INSTALL
1. Start Docker Desktop and close OpenCode.
2. Run WebApps-HAL3000\ADD-WEB-APPS.bat (double-click). It checks the package, then installs (a few minutes).
3. Windows asks for an administrator once: that firewall rule lets colleagues on the work network (only) reach port 8090.
4. It ends with the address colleagues use. Open it, then the beam check, to see it working.
5. Start OpenCode and ask it to make a web app, e.g. "make a web app that sizes a pump from flow and head".
Re-running is safe: published apps and their sources are kept.

HOW IT WORKS
- Sources: C:\OpenCode\apps\src\<name>. Published: C:\OpenCode\apps\site\<name> (the page) and C:\OpenCode\apps\api\<name>.py
  (the Python part). Publishing is copying files there (npm run deploy); the server picks them up by itself.
- OpenCode tests a copy at /<name>-test/ before publishing the real one.
- No sign-in: anyone on the work network can open the apps. Keep sensitive data out, or ask for a login in that app.
- HAL3000 must be on and Docker Desktop running for colleagues to use the apps. The server restarts with Docker.
- Libraries not in the store cannot be installed at work: add them to packages.txt at home and rebuild the kit.

IF SOMETHING STOPS
- "checksum mismatch": the USB copy is damaged; copy WebApps-HAL3000 again from home.
- The apps page does not open: start Docker Desktop, then run ADD-WEB-APPS.bat again.
- A colleague cannot open it but this PC can: the firewall rule is missing; run ADD-WEB-APPS.bat again and approve
  the administrator prompt.
- Re-running INSTALL-OPENCODE.bat removes OpenCode's skills: run ADD-WEB-APPS.bat again afterwards.
- To remove: docker compose -p hal-apps -f %LOCALAPPDATA%\HAL-WebApps\compose.yaml down, delete %LOCALAPPDATA%\HAL-WebApps
  and the skill folder %USERPROFILE%\.config\opencode\skills\web-apps, and the firewall rule "HAL3000 web apps (8090)".
  C:\OpenCode\apps holds the apps; keep it.
