"""HAL3000 apps API. Every <name>.py (or <name>/__init__.py) in /code that defines `router`
(a FastAPI APIRouter) is served at /api/<name>/. The server reloads by itself when /code changes.
GET /api/_status lists the loaded apps and, for any that failed to load, the error."""
import importlib.util
import sys
import traceback
from pathlib import Path

from fastapi import FastAPI

CODE = Path("/code")
app = FastAPI(title="HAL3000 apps API", docs_url=None, redoc_url=None, openapi_url="/api/openapi.json")
loaded: list[str] = []
failed: dict[str, str] = {}

for path in sorted(CODE.glob("*")):
    name = path.stem if path.is_file() else path.name
    init = path / "__init__.py" if path.is_dir() else path
    if name.startswith(("_", ".")) or init.suffix != ".py" or not init.is_file():
        continue
    try:
        spec = importlib.util.spec_from_file_location(
            f"hal_app_{name}", init, submodule_search_locations=[str(path)] if path.is_dir() else None)
        module = importlib.util.module_from_spec(spec)
        sys.modules[spec.name] = module
        spec.loader.exec_module(module)
        app.include_router(module.router, prefix=f"/api/{name}", tags=[name])
        loaded.append(name)
    except Exception:
        failed[name] = traceback.format_exc(limit=-3)


@app.get("/api/_status")
def status():
    return {"apps": loaded, "errors": failed}
