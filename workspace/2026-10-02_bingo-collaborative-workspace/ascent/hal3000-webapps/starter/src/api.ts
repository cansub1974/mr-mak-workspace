// The page lives at /<name>/ on the apps server and its Python part (api.py) at /api/<name>/.
const app = location.pathname.split('/')[1] || __APP__

export async function post<T>(path: string, body: unknown): Promise<T> {
  const r = await fetch(`/api/${app}/${path}`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(body),
  })
  if (!r.ok) throw new Error(`${r.status}: ${await r.text()}`)
  return r.json() as Promise<T>
}
