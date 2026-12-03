import { readFileSync } from 'node:fs'
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import tailwindcss from '@tailwindcss/vite'

const { name } = JSON.parse(readFileSync('package.json', 'utf8'))

export default defineConfig({
  base: './', // the page works under any address, e.g. /<name>/ on the apps server
  plugins: [react(), tailwindcss()],
  define: { __APP__: JSON.stringify(name) },
  server: { proxy: { '/api': 'http://localhost:8090' } }, // npm run dev uses the published Python part
  build: { chunkSizeWarningLimit: 2000 }, // charts and 3D libraries are large; fine on the work network
})
