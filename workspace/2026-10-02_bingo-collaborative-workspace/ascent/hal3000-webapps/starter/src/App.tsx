import { useState, type FormEvent } from 'react'
import { Chart } from './Chart'
import { post } from './api'

type Result = {
  x: number[]
  moment: number[]
  shear: number[]
  deflection: number[]
  max_moment_kNm: number
  max_shear_kN: number
  max_deflection_mm: number
  span_over_deflection: number | null
}

const fields = [
  { key: 'span_m', label: 'Span', unit: 'm', value: 6 },
  { key: 'load_kN_per_m', label: 'Uniform load', unit: 'kN/m', value: 10 },
  { key: 'E_GPa', label: 'Young’s modulus E', unit: 'GPa', value: 200 },
  { key: 'I_1e6_mm4', label: 'Second moment of area I', unit: '×10⁶ mm⁴', value: 50 },
]

function diagram(x: number[], y: number[], name: string, unit: string) {
  return {
    tooltip: { trigger: 'axis', valueFormatter: (v: number) => `${v} ${unit}` },
    grid: { left: 56, right: 16, top: 32, bottom: 40 },
    xAxis: { type: 'value', name: 'x (m)', nameLocation: 'middle', nameGap: 26, max: x[x.length - 1] },
    yAxis: { type: 'value', name: unit, inverse: name === 'Deflection', nameLocation: name === 'Deflection' ? 'start' : 'end' },
    series: [{ name, type: 'line', showSymbol: false, areaStyle: { opacity: 0.15 }, data: x.map((xi, i) => [xi, y[i]]) }],
  }
}

export default function App() {
  const [input, setInput] = useState<Record<string, number>>(Object.fromEntries(fields.map((f) => [f.key, f.value])))
  const [result, setResult] = useState<Result>()
  const [error, setError] = useState('')

  async function calculate(e: FormEvent) {
    e.preventDefault()
    setError('')
    try {
      setResult(await post<Result>('calc', input))
    } catch (err) {
      setError(String(err))
    }
  }

  return (
    <main className="mx-auto max-w-4xl p-6">
      <h1 className="text-2xl font-semibold">Beam check</h1>
      <p className="mt-1 text-sm text-slate-600">Simply supported beam under a uniform load.</p>

      <form onSubmit={calculate} className="mt-6 grid gap-4 sm:grid-cols-4">
        {fields.map((f) => (
          <label key={f.key} className="text-sm">
            <span className="block font-medium">{f.label}</span>
            <span className="mt-1 flex items-center gap-2">
              <input
                type="number"
                step="any"
                required
                value={input[f.key]}
                onChange={(e) => setInput({ ...input, [f.key]: e.target.valueAsNumber })}
                className="w-full rounded border border-slate-300 bg-white px-2 py-1"
              />
              <span className="whitespace-nowrap text-slate-500">{f.unit}</span>
            </span>
          </label>
        ))}
        <button className="rounded bg-slate-900 px-4 py-2 text-white sm:col-span-4 sm:justify-self-start">Calculate</button>
      </form>

      {error && <p className="mt-4 rounded bg-red-50 p-3 text-sm text-red-700">{error}</p>}

      {result && (
        <>
          <dl className="mt-6 grid gap-3 sm:grid-cols-4">
            {[
              ['Max moment', `${result.max_moment_kNm} kN·m`],
              ['Max shear', `${result.max_shear_kN} kN`],
              ['Max deflection', `${result.max_deflection_mm} mm`],
              ['Span / deflection', result.span_over_deflection ? `L/${result.span_over_deflection}` : '–'],
            ].map(([k, v]) => (
              <div key={k} className="rounded border border-slate-200 bg-white p-3">
                <dt className="text-xs text-slate-500">{k}</dt>
                <dd className="text-lg font-semibold">{v}</dd>
              </div>
            ))}
          </dl>
          <div className="mt-6 grid gap-4 sm:grid-cols-2">
            <Chart className="h-64 rounded border border-slate-200 bg-white" option={diagram(result.x, result.moment, 'Bending moment', 'kN·m')} />
            <Chart className="h-64 rounded border border-slate-200 bg-white" option={diagram(result.x, result.deflection, 'Deflection', 'mm')} />
          </div>
        </>
      )}
    </main>
  )
}
