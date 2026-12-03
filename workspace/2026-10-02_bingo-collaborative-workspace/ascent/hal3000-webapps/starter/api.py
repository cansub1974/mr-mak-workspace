"""Beam check: simply supported beam under a uniform load.
Published as /api/<app name>/ on the apps server; the page calls POST calc."""
import numpy as np
import pint
from fastapi import APIRouter
from pydantic import BaseModel, Field

router = APIRouter()
u = pint.UnitRegistry()


class Beam(BaseModel):
    span_m: float = Field(gt=0)
    load_kN_per_m: float = Field(ge=0)
    E_GPa: float = Field(gt=0)
    I_1e6_mm4: float = Field(gt=0)


@router.post("/calc")
def calc(b: Beam):
    L = b.span_m * u.m
    w = b.load_kN_per_m * u.kN / u.m
    EI = (b.E_GPa * u.GPa) * (b.I_1e6_mm4 * 1e6 * u.mm**4)
    x = np.linspace(0, b.span_m, 41) * u.m
    moment = (w * x * (L - x) / 2).to("kN*m")
    shear = (w * (L / 2 - x)).to("kN")
    deflection = (w * x * (L**3 - 2 * L * x**2 + x**3) / (24 * EI)).to("mm")
    d_max = (5 * w * L**4 / (384 * EI)).to("mm")
    return {
        "x": x.magnitude.round(3).tolist(),
        "moment": moment.magnitude.round(3).tolist(),
        "shear": shear.magnitude.round(3).tolist(),
        "deflection": deflection.magnitude.round(3).tolist(),
        "max_moment_kNm": round((w * L**2 / 8).to("kN*m").magnitude, 3),
        "max_shear_kN": round((w * L / 2).to("kN").magnitude, 3),
        "max_deflection_mm": round(d_max.magnitude, 3),
        "span_over_deflection": round((L / d_max).to("dimensionless").magnitude) if d_max.magnitude else None,
    }
