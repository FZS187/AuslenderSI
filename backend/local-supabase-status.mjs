import { execFileSync } from 'node:child_process'
import { fileURLToPath } from 'node:url'

export const localApiOrigin = 'http://127.0.0.1:54321'
const backendDir = fileURLToPath(new URL('.', import.meta.url))

export function readLocalSupabaseStatus() {
  const windows = process.platform === 'win32'
  const command = windows ? 'cmd.exe' : 'npx'
  const args = windows
    ? ['/d', '/c', 'npx.cmd supabase@3.2.0 status -o json']
    : ['supabase@3.2.0', 'status', '-o', 'json']
  return JSON.parse(execFileSync(command, args, {
    cwd: backendDir,
    encoding: 'utf8',
    stdio: ['ignore', 'pipe', 'pipe'],
    timeout: 30_000,
    windowsHide: true,
  }))
}
