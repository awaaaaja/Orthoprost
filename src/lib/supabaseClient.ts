import { createClient } from '@supabase/supabase-js'
import type { Database } from '../types/database.types'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY

// ponytail: timeout 15s agar UI tidak skeleton selamanya saat jaringan bermasalah
const timeoutFetch: typeof fetch = (input, init) =>
  fetch(input, { ...init, signal: AbortSignal.timeout(15000) })

export const supabase = createClient<Database>(supabaseUrl, supabaseAnonKey, {
  global: { fetch: timeoutFetch },
})