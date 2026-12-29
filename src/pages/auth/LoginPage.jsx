import { useState } from 'react'
import { Navigate, useNavigate } from 'react-router-dom'
import { AlertCircle, Eye, EyeOff, Lock, LogIn, ShieldAlert, User } from 'lucide-react'
import { useAuth } from '../../hooks/useAuth'

/**
 * Trang đăng nhập duy nhất cho Giáo viên và Học sinh.
 * Không có chức năng tự đăng ký tài khoản công khai.
 */
export default function LoginPage() {
  const navigate = useNavigate()
  const { user, profile, loading, isSupabaseConfigured, signIn, authError } = useAuth()

  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [showPassword, setShowPassword] = useState(false)
  const [submitting, setSubmitting] = useState(false)
  const [errorMsg, setErrorMsg] = useState('')

  if (!loading && user && profile) {
    return <Navigate to={profile.role === 'admin' ? '/admin' : '/'} replace />
  }

  const handleSubmit = async (e) => {
    e.preventDefault()
    setErrorMsg('')

    if (!username.trim() || !password) {
      setErrorMsg('Vui lòng nhập đầy đủ tên đăng nhập và mật khẩu.')
      return
    }

    setSubmitting(true)
    const { profile: loggedProfile, error } = await signIn(username, password)
    setSubmitting(false)

    if (error) {
      setErrorMsg(error)
      return
    }

    navigate(loggedProfile.role === 'admin' ? '/admin' : '/', { replace: true })
  }

  return (
    <div className="min-h-screen flex items-center justify-center bg-gradient-to-br from-emerald-50 via-white to-green-50 px-4 py-10">
      <div className="w-full max-w-md space-y-6">
        {/* Logo & Thương hiệu */}
        <div className="text-center space-y-3">
          <div className="mx-auto h-20 w-20 overflow-hidden rounded-full bg-white ring-4 ring-brand-green/20 shadow-md">
            <img
              src="/logo-toan-thay-trinh.png"
              alt="Logo Toán Thầy Trịnh"
              className="h-full w-full object-cover"
            />
          </div>
          <div>
            <h1 className="font-display text-2xl font-bold tracking-wide text-slate-900">
              TOÁN THẦY TRỊNH
            </h1>
            <p className="mt-1 text-xs font-semibold uppercase tracking-wider text-brand-green">
              Bồi dưỡng HSG Toán Cấp 2 • Olympiad Math
            </p>
          </div>
        </div>

        {/* Cảnh báo nếu chưa cấu hình .env */}
        {!isSupabaseConfigured && (
          <div className="rounded-2xl border border-amber-300 bg-amber-50 p-4 text-xs text-amber-900 space-y-1.5">
            <div className="flex items-center gap-2 font-bold">
              <ShieldAlert className="h-4 w-4 text-amber-600 shrink-0" />
              <span>Chưa kết nối Supabase (.env)</span>
            </div>
            <p className="leading-relaxed">
              Vui lòng sao chép <code>.env.example</code> thành <code>.env</code> và điền{' '}
              <code>VITE_SUPABASE_URL</code> cùng <code>VITE_SUPABASE_ANON_KEY</code> để kích hoạt đăng nhập thật.
            </p>
          </div>
        )}

        {/* Form đăng nhập */}
        <div className="rounded-2xl border border-slate-200 bg-white p-6 sm:p-8 shadow-sm">
          <h2 className="font-display text-lg font-bold text-slate-900 mb-1">
            Đăng nhập hệ thống
          </h2>
          <p className="text-xs text-slate-500 mb-5">
            Sử dụng tài khoản và mật khẩu do Thầy Trịnh cấp.
          </p>

          {(errorMsg || authError) && (
            <div className="mb-4 flex items-start gap-2 rounded-xl border border-red-200 bg-red-50 p-3 text-xs font-medium text-brand-red">
              <AlertCircle className="h-4 w-4 shrink-0 mt-0.5" />
              <span>{errorMsg || authError}</span>
            </div>
          )}

          <form onSubmit={handleSubmit} className="space-y-4">
            <div>
              <label
                htmlFor="username"
                className="block text-xs font-bold text-slate-700 mb-1.5"
              >
                Tên đăng nhập (hoặc Email giáo viên)
              </label>
              <div className="relative">
                <User className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" />
                <input
                  id="username"
                  type="text"
                  autoComplete="username"
                  value={username}
                  onChange={(e) => setUsername(e.target.value)}
                  placeholder="Ví dụ: hs_minhan7a"
                  className="w-full rounded-xl border border-slate-200 bg-slate-50 py-2.5 pl-9 pr-4 text-sm text-slate-900 focus:border-brand-green focus:bg-white focus:outline-none focus:ring-2 focus:ring-brand-green/20"
                />
              </div>
            </div>

            <div>
              <label
                htmlFor="password"
                className="block text-xs font-bold text-slate-700 mb-1.5"
              >
                Mật khẩu
              </label>
              <div className="relative">
                <Lock className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" />
                <input
                  id="password"
                  type={showPassword ? 'text' : 'password'}
                  autoComplete="current-password"
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  placeholder="Nhập mật khẩu"
                  className="w-full rounded-xl border border-slate-200 bg-slate-50 py-2.5 pl-9 pr-10 text-sm text-slate-900 focus:border-brand-green focus:bg-white focus:outline-none focus:ring-2 focus:ring-brand-green/20"
                />
                <button
                  type="button"
                  onClick={() => setShowPassword((prev) => !prev)}
                  className="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600 cursor-pointer"
                  aria-label="Hiện hoặc ẩn mật khẩu"
                >
                  {showPassword ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                </button>
              </div>
            </div>

            <button
              type="submit"
              disabled={submitting || !isSupabaseConfigured}
              className="w-full inline-flex items-center justify-center gap-2 rounded-xl bg-brand-green px-4 py-2.5 text-sm font-bold text-white shadow-xs hover:bg-brand-green-dark disabled:opacity-50 disabled:cursor-not-allowed transition-colors cursor-pointer"
            >
              <LogIn className="h-4 w-4" />
              <span>{submitting ? 'Đang xác thực...' : 'Đăng nhập'}</span>
            </button>
          </form>

          <div className="mt-5 border-t border-slate-100 pt-4 text-center text-xs text-slate-500">
            Hệ thống học tập nội bộ — Không hỗ trợ tự đăng ký công khai.
          </div>
        </div>
      </div>
    </div>
  )
}
