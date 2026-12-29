import { useState } from 'react'
import { Link, NavLink, Outlet, useNavigate } from 'react-router-dom'
import {
  BookOpen,
  ClipboardCheck,
  History,
  Home,
  LogOut,
  Menu,
  ShieldCheck,
  UserCog,
  X,
} from 'lucide-react'
import { useAuth } from '../../hooks/useAuth'
import LogoT3 from './LogoT3'

const NAV_ITEMS = [
  { to: '/', label: 'Trang chủ', icon: Home, end: true },
  { to: '/topics', label: 'Chuyên đề', icon: BookOpen },
  { to: '/exams', label: 'Phòng thi thử', icon: ClipboardCheck },
  { to: '/history', label: 'Lịch sử học tập', icon: History },
]

/**
 * Khung giao diện chính dành cho Học sinh (Responsive Desktop / iPad / Mobile).
 */
export default function StudentLayout() {
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false)
  const { profile, isAdmin, signOut } = useAuth()
  const navigate = useNavigate()

  const initials = (profile?.full_name || 'HS')
    .split(' ')
    .filter(Boolean)
    .slice(-2)
    .map((w) => w[0]?.toUpperCase())
    .join('')

  const handleSignOut = async () => {
    await signOut()
    navigate('/login', { replace: true })
  }

  return (
    <div className="min-h-screen flex flex-col bg-slate-50">
      {/* Thanh điều hướng trên cùng */}
      <header className="sticky top-0 z-40 border-b border-slate-200 bg-white/95 backdrop-blur">
        <div className="mx-auto flex h-16 max-w-7xl items-center justify-between px-4 sm:px-6 lg:px-8">
          <LogoT3 />

          {/* Menu Desktop */}
          <nav className="hidden md:flex items-center gap-1">
            {NAV_ITEMS.map((item) => {
              const Icon = item.icon
              return (
                <NavLink
                  key={item.to}
                  to={item.to}
                  end={item.end}
                  className={({ isActive }) =>
                    `inline-flex items-center gap-2 whitespace-nowrap rounded-lg px-3 py-2 text-sm font-semibold transition-colors ${
                      isActive
                        ? 'bg-brand-green-light text-brand-green'
                        : 'text-slate-600 hover:bg-slate-100 hover:text-slate-900'
                    }`
                  }
                >
                  <Icon className="h-4 w-4" />
                  <span>{item.label}</span>
                </NavLink>
              )
            })}
          </nav>

          {/* Thông tin tài khoản + Đăng xuất + Nút menu Mobile */}
          <div className="flex items-center gap-2 sm:gap-3">
            {isAdmin && (
              <Link
                to="/admin"
                className="hidden sm:inline-flex items-center gap-1.5 whitespace-nowrap rounded-lg border border-red-200 bg-red-50 px-3 py-1.5 text-xs font-bold text-brand-red hover:bg-red-100 transition-colors"
              >
                <UserCog className="h-3.5 w-3.5" />
                <span>Quản trị</span>
              </Link>
            )}

            <div className="hidden sm:flex items-center gap-2.5 whitespace-nowrap rounded-full border border-green-200 bg-brand-green-light px-3 py-1.5">
              <div className="flex h-7 w-7 shrink-0 items-center justify-center rounded-full bg-brand-green text-xs font-bold text-white">
                {initials}
              </div>
              <div className="text-left leading-tight">
                <p className="text-xs font-bold text-slate-900">
                  {profile?.full_name || 'Học sinh'}
                </p>
                <p className="text-[11px] font-medium text-brand-green">
                  {profile?.role === 'admin'
                    ? 'Giáo viên (Admin)'
                    : profile?.class_name || 'Học sinh'}
                </p>
              </div>
            </div>

            <button
              type="button"
              onClick={handleSignOut}
              title="Đăng xuất"
              className="hidden sm:inline-flex items-center gap-1.5 whitespace-nowrap rounded-lg border border-slate-200 px-2.5 py-2 text-xs font-semibold text-slate-600 hover:bg-slate-100 hover:text-brand-red transition-colors cursor-pointer"
            >
              <LogOut className="h-4 w-4" />
              <span className="hidden lg:inline">Đăng xuất</span>
            </button>

            <button
              type="button"
              onClick={() => setMobileMenuOpen((prev) => !prev)}
              className="inline-flex items-center justify-center rounded-lg p-2 text-slate-600 hover:bg-slate-100 md:hidden"
              aria-label="Mở menu điều hướng"
            >
              {mobileMenuOpen ? <X className="h-6 w-6" /> : <Menu className="h-6 w-6" />}
            </button>
          </div>
        </div>

        {/* Menu Mobile */}
        {mobileMenuOpen && (
          <div className="border-t border-slate-200 bg-white px-4 py-3 md:hidden space-y-2">
            <nav className="flex flex-col gap-1">
              {NAV_ITEMS.map((item) => {
                const Icon = item.icon
                return (
                  <NavLink
                    key={item.to}
                    to={item.to}
                    end={item.end}
                    onClick={() => setMobileMenuOpen(false)}
                    className={({ isActive }) =>
                      `flex items-center gap-3 rounded-lg px-3 py-2.5 text-sm font-semibold ${
                        isActive
                          ? 'bg-brand-green-light text-brand-green'
                          : 'text-slate-700 hover:bg-slate-100'
                      }`
                    }
                  >
                    <Icon className="h-4 w-4" />
                    <span>{item.label}</span>
                  </NavLink>
                )
              })}
            </nav>

            <div className="border-t border-slate-100 pt-2 flex items-center justify-between">
              <div className="text-xs">
                <p className="font-bold text-slate-900">{profile?.full_name}</p>
                <p className="text-slate-500">{profile?.class_name || profile?.role}</p>
              </div>
              <button
                type="button"
                onClick={handleSignOut}
                className="inline-flex items-center gap-1.5 rounded-lg border border-red-200 bg-red-50 px-3 py-1.5 text-xs font-bold text-brand-red"
              >
                <LogOut className="h-3.5 w-3.5" />
                <span>Đăng xuất</span>
              </button>
            </div>
          </div>
        )}
      </header>

      {/* Nội dung trang */}
      <main className="mx-auto w-full max-w-7xl flex-1 px-4 py-6 sm:px-6 lg:px-8">
        <Outlet />
      </main>

      {/* Chân trang */}
      <footer className="border-t border-slate-200 bg-white py-5 text-xs text-slate-500">
        <div className="mx-auto flex max-w-7xl flex-col items-center justify-between gap-2 px-4 sm:flex-row sm:px-6 lg:px-8">
          <p className="font-medium text-slate-600">
            © 2026 <strong className="text-brand-green">TOÁN THẦY TRỊNH – OLYMPIAD MATH</strong>. Lộ trình bồi dưỡng HSG Toán Cấp 2 (Lớp 6–9).
          </p>
          <p className="inline-flex items-center gap-1.5 text-slate-500">
            <ShieldCheck className="h-4 w-4 text-brand-green" />
            <span>Bảo mật dữ liệu học sinh bằng Supabase RLS</span>
          </p>
        </div>
      </footer>
    </div>
  )
}
