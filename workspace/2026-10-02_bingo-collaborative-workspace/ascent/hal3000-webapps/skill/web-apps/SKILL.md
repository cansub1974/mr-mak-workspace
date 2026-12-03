---
name: web-apps
description: Make, change or publish a web app on HAL3000's apps server that colleagues open in their browser (calculators, engineering tools, dashboards). React + TypeScript page, optional Python calculations.
---

# Web apps on HAL3000

The apps server runs in Docker beside BCW (project `hal-apps`, separate from BCW). Colleagues open
`http://<HAL3000 address>:8090/<name>/`; on this PC `http://localhost:8090/`, whose front page lists every app.
Publishing is copying files: the server picks them up by itself, so the containers stay as they are.

## Offline libraries

npm installs only from the offline library store (each app's `.npmrc`; keep it as it is). ENOTCACHED means the
package is not in the store: use one that is, or tell the owner to add it to the kit at home.

- npm: react, react-dom, react-router · vite, typescript, vitest · tailwindcss, lucide-react (icons) ·
  echarts (the starter's charts), plotly.js-dist-min, d3 · three, @react-three/fiber, @react-three/drei (3D) ·
  @tanstack/react-table · mathjs (units, matrices), katex (equations) · exceljs (Excel), papaparse (CSV) ·
  jspdf, jspdf-autotable, pdf-lib (PDF) · zod, react-hook-form, @hookform/resolvers (forms) · date-fns, zustand,
  and their @types packages.
- Python (`api.py`): fastapi, pydantic, numpy, scipy, pandas, pint (units), sympy, openpyxl, python-multipart.
  Exact versions: `%LOCALAPPDATA%\HAL-WebApps\python-packages.txt`.

Documentation:
- Guides for react, vite, tailwind and fastapi in `%LOCALAPPDATA%\HAL-WebApps\docs\`: grep for the topic, read the matching file.
- Other npm libraries: README.md and the type definitions (`*.d.ts`) in `node_modules/<package>`.
- Python libraries: `docker exec hal-apps-api-1 python -m pydoc <module.name>`.

## New app

1. Name it with lower-case letters, digits and dashes; the name becomes its address.
2. `cp -r "$LOCALAPPDATA/HAL-WebApps/starter" /c/OpenCode/apps/src/<name>`, set `"name"` in its package.json,
   then `git init` and `npm ci` there.
3. The starter is a worked example (beam check) to replace: `src/App.tsx` the page (Tailwind), `src/Chart.tsx`
   an ECharts wrapper, `src/api.ts` calls the Python part, `api.py` the Python part (a FastAPI `router`; its
   routes appear at `/api/<name>/...`). An app without server-side calculation drops `api.py` and `src/api.ts`.

## Change, test, publish

1. `npm run build` type-checks and builds: zero errors.
2. `npm run deploy -- --as <name>-test` publishes a test copy at `http://localhost:8090/<name>-test/`.
3. `http://localhost:8090/api/_status` lists the app under "apps"; an entry under "errors" is a Python error to
   fix, then deploy again (the Python side reloads within a few seconds).
4. Test it as a colleague would: open the test address in the browser agent (Playwright), enter real values and
   check the results against a hand calculation.
5. `npm run deploy` publishes it live at `/<name>/`. Commit the source when the owner asks.

If `http://localhost:8090/` does not answer, the server is down: tell the owner to start Docker Desktop and run
ADD-WEB-APPS.bat again.
