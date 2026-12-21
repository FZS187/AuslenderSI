import type { Database } from '../types/supabase'
import { createClient } from '@supabase/supabase-js'

const url = import.meta.env.VITE_SUPABASE_URL?.trim()
const publishableKey = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY?.trim()

export const missingSettings = [
  ...(!url ? ['VITE_SUPABASE_URL'] : []),
  ...(!publishableKey ? ['VITE_SUPABASE_PUBLISHABLE_KEY'] : []),
]

export const supabase = url && publishableKey
  ? createClient<Database>(url, publishableKey)
  : null
