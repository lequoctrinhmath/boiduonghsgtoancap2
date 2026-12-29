import { useCallback, useEffect, useState } from 'react'
import {
  isSupabaseConfigured,
  resolveLoginEmail,
  supabase,
} from '../lib/supabaseClient'
import { AuthContext } from './authContextInstance'

/**
 * Quản lý trạng thái đăng nhập Supabase Auth và hồ sơ phân quyền (Admin / Student).
 * Không cung cấp chức năng tự đăng ký công khai.
 */
export function AuthProvider({ children }) {
  const [session, setSession] = useState(null)
  const [profile, setProfile] = useState(null)
  const [loading, setLoading] = useState(isSupabaseConfigured)
  const [authError, setAuthError] = useState(null)

  const fetchProfile = useCallback(async (userId) => {
    if (!supabase || !userId) {
      setProfile(null)
      return null
    }

    const { data, error } = await supabase
      .from('profiles')
      .select('id, username, full_name, role, grade_id, class_name, is_active')
      .eq('id', userId)
      .single()

    if (error || !data) {
      console.error('fetchProfile error:', error)
      setProfile(null)
      setAuthError(
        error?.message
          ? `Lỗi đọc hồ sơ (${error.code || 'DB'}): ${error.message}`
          : 'Không tìm thấy hồ sơ tài khoản. Vui lòng liên hệ Thầy Trịnh.'
      )
      return null
    }

    if (!data.is_active) {
      await supabase.auth.signOut()
      setProfile(null)
      setSession(null)
      setAuthError('Tài khoản của bạn hiện đang tạm khóa.')
      return null
    }

    setAuthError(null)
    setProfile(data)
    return data
  }, [])

  useEffect(() => {
    if (!isSupabaseConfigured || !supabase) {
      return
    }

    let mounted = true

    supabase.auth.getSession().then(async ({ data: { session: currentSession } }) => {
      if (!mounted) return
      setSession(currentSession)
      if (currentSession?.user) {
        await fetchProfile(currentSession.user.id)
      }
      if (mounted) setLoading(false)
    })

    const {
      data: { subscription },
    } = supabase.auth.onAuthStateChange((_event, nextSession) => {
      if (!mounted) return
      setSession(nextSession)
      if (nextSession?.user) {
        fetchProfile(nextSession.user.id)
      } else {
        setProfile(null)
      }
    })

    return () => {
      mounted = false
      subscription.unsubscribe()
    }
  }, [fetchProfile])

  const signIn = async (usernameOrEmail, password) => {
    if (!isSupabaseConfigured || !supabase) {
      return {
        error: 'Chưa cấu hình kết nối Supabase (.env). Vui lòng xem hướng dẫn thiết lập.',
      }
    }

    setAuthError(null)
    const email = resolveLoginEmail(usernameOrEmail)

    const { data, error } = await supabase.auth.signInWithPassword({
      email,
      password,
    })

    if (error) {
      return { error: 'Tên đăng nhập hoặc mật khẩu không chính xác.' }
    }

    const loadedProfile = await fetchProfile(data.user.id)
    if (!loadedProfile) {
      return { error: '' }
    }

    return { profile: loadedProfile, error: null }
  }

  const signOut = async () => {
    if (!supabase) return
    await supabase.auth.signOut()
    setSession(null)
    setProfile(null)
  }

  const value = {
    session,
    user: session?.user ?? null,
    profile,
    role: profile?.role ?? null,
    isAdmin: profile?.role === 'admin',
    isStudent: profile?.role === 'student',
    loading,
    authError,
    isSupabaseConfigured,
    signIn,
    signOut,
  }

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>
}
