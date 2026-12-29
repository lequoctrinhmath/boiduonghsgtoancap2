import { createClient } from '@supabase/supabase-js'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY

export const isSupabaseConfigured = Boolean(
  supabaseUrl &&
    supabaseAnonKey &&
    !supabaseUrl.includes('your-project-id') &&
    !supabaseAnonKey.includes('your-anon-public-key')
)

export const supabase = isSupabaseConfigured
  ? createClient(supabaseUrl, supabaseAnonKey, {
      auth: {
        persistSession: true,
        autoRefreshToken: true,
      },
    })
  : null

export const STUDENT_EMAIL_DOMAIN = 'student.toanthaytrinh.local'

/**
 * Chuẩn hóa tên đăng nhập thành email nội bộ cho Supabase Auth.
 * Nếu người dùng nhập email đầy đủ (ví dụ giáo viên dùng email thật) thì giữ nguyên.
 */
export function resolveLoginEmail(usernameOrEmail) {
  const trimmed = usernameOrEmail.trim().toLowerCase()
  if (trimmed.includes('@')) return trimmed
  return `${trimmed}@${STUDENT_EMAIL_DOMAIN}`
}
