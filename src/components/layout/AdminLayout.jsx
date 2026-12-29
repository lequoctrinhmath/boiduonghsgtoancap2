import { useState } from 'react'
import { Link, NavLink, Outlet, useNavigate } from 'react-router-dom'
import {
  BarChart3,
  BookOpen,
  ClipboardList,
  FileQuestion,
  GraduationCap,
  LayoutDashboard,
  LogOut,
  Menu,
  Users,
  X,
} from 'lucide-react'
import { useAuth } from '../../hooks/useAuth'
import LogoT3 from './LogoT3'

const ADMIN_NAV = [
  { to: '/admin', label: 'Tổng quan', icon: LayoutDashboard, end: true },
  { to: '/admin/students', label: 'Học sinh', icon: Users },
  { to: '/admin/curriculum', label: 'Chuyên đề & Bài học', icon: BookOpen },
  { to: '/admin/exams', label: 'Câu hỏi & Đề thi', icon: FileQuestion },
  { to: '/admin/assignments', label: 'Giao bài tập', icon: ClipboardList },
  { to: '/admin/analytics', label: 'Thống kê', icon: BarChart3 },
]

/**
 * Khung giao diện Quản trị dành riêng cho Giáo viên (Thầy Trịnh).
 */
export default function AdminLayout() {
  const [mobileOpen, setMobileOpen] = useState(false)
  const { profile, signOut } = useAuth()
  const navigate = useNavigate()

  const handleSignOut = async () => {
    await signOut()
    navigate('/login', { replace: true })
  }

  return (
    <div className="min-h-screen flex flex-col bg-slate-50">
      <header className="sticky top-0 z-40 border-b border-slate-200 bg-white/95 backdrop-blur">
        <div className="mx-auto flex h-16 max-w-7xl items-center justify-between px-4 sm:px-6 lg:px-8 gap-3">
          <LogoT3 to="/admin" />

          <div className="flex items-center gap-2 sm:gap-3">
            <Link
              to="/"
              className="hidden sm:inline-flex items-center gap-1.5 whitespace-nowrap rounded-lg border border-green-200 bg-brand-green-light px-3 py-1.5 text-xs font-bold text-brand-green hover:bg-green-100 transition-colors"
            >
              <GraduationCap className="h-4 w-4" />
              <span>Xem giao diện Học sinh</span>
            </Link>

            <div className="hidden md:flex items-center gap-2 whitespace-nowrap rounded-full border border-slate-200 bg-slate-50 px-3 py-1.5 text-xs font-bold text-slate-800">
              <span>{profile?.full_name || 'Thầy Trịnh'}</span>
              <span className="rounded-full bg-brand-red px-2 py-0.5 text-[10px] font-bold text-white">
                Admin
              </span>
            </div>

            <button
              type="button"
              onClick={handleSignOut}
              className="hidden sm:inline-flex items-center gap-1.5 whitespace-nowrap rounded-lg border border-slate-200 px-2.5 py-1.5 text-xs font-semibold text-slate-600 hover:bg-slate-100 hover:text-brand-red cursor-pointer"
            >
              <LogOut className="h-4 w-4" />
              <span>Đăng xuất</span>
            </button>

            <button
              type="button"
              onClick={() => setMobileOpen((p) => !p)}
              className="inline-flex items-center justify-center rounded-lg p-2 text-slate-600 hover:bg-slate-100 lg:hidden"
              aria-label="Mở menu quản trị"
            >
              {mobileOpen ? <X className="h-6 w-6" /> : <Menu className="h-6 w-6" />}
            </button>
          </div>
        </div>

        {/* Thanh tab quản trị Desktop */}
        <div className="hidden lg:block border-t border-slate-100 bg-slate-50/70">
          <nav className="mx-auto flex max-w-7xl items-center gap-1 px-4 sm:px-6 lg:px-8 py-2">
            {ADMIN_NAV.map((item) => {
              const Icon = item.icon
              return (
                <NavLink
                  key={item.to}
                  to={item.to}
                  end={item.end}
                  className={({ isActive }) =>
                    `inline-flex items-center gap-2 whitespace-nowrap rounded-lg px-3.5 py-2 text-xs font-bold transition-colors ${
                      isActive
                        ? 'bg-brand-green text-white shadow-xs'
                        : 'text-slate-600 hover:bg-white hover:text-slate-900'
                    }`
                  }
                >
                  <Icon className="h-4 w-4" />
                  <span>{item.label}</span>
                </NavLink>
              )
            })}
          </nav>
        </div>

        {/* Menu Mobile */}
        {mobileOpen && (
          <div className="border-t border-slate-200 bg-white px-4 py-3 lg:hidden space-y-2">
            <nav className="flex flex-col gap-1">
              {ADMIN_NAV.map((item) => {
                const Icon = item.icon
                return (
                  <NavLink
                    key={item.to}
                    to={item.to}
                    end={item.end}
                    onClick={() => setMobileOpen(false)}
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
            <div className="flex items-center justify-between border-t border-slate-100 pt-2">
              <Link
                to="/"
                onClick={() => setMobileOpen(false)}
                className="text-xs font-bold text-brand-green"
              >
                ← Giao diện Học sinh
              </Link>
              <button
                type="button"
                onClick={handleSignOut}
                className="text-xs font-bold text-brand-red"
              >
                Đăng xuất
              </button>
            </div>
          </div>
        )}
      </header>

      <main className="mx-auto w-full max-w-7xl flex-1 px-4 py-6 sm:px-6 lg:px-8">
        <Outlet />
      </main>
    </div>
  )
}
