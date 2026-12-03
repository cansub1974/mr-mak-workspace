// Publishes the built app on HAL3000's apps server: dist -> site\<name>, api.py -> api\<name>.py.
// npm run deploy                  live, at /<name>/ (name from package.json)
// npm run deploy -- --as <name>   under another name, e.g. <name>-test to try it before going live
import { cpSync, existsSync, mkdirSync, readFileSync, rmSync } from 'node:fs'
import { join } from 'node:path'

const as = process.argv.indexOf('--as')
const name = as > -1 ? process.argv[as + 1] : JSON.parse(readFileSync('package.json', 'utf8')).name
if (!/^[a-z0-9][a-z0-9-]*$/.test(name ?? '')) {
  throw new Error(`"${name}" cannot be an app name: use lower-case letters, digits and dashes (it becomes the address).`)
}
const root = process.env.HAL_APPS || 'C:\\OpenCode\\apps'
const site = join(root, 'site', name)
rmSync(site, { recursive: true, force: true })
cpSync('dist', site, { recursive: true })
if (existsSync('api.py')) {
  mkdirSync(join(root, 'api'), { recursive: true })
  cpSync('api.py', join(root, 'api', `${name}.py`))
}
const port = process.env.HAL_APPS_PORT || '8090'
console.log(`Published: http://localhost:${port}/${name}/  (Python part: http://localhost:${port}/api/${name}/, check /api/_status)`)
