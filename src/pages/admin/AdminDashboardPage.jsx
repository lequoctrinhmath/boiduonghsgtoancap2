import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import {
  ArrowRight,
  BarChart3,
  BookOpen,
  ClipboardCheck,
  ClipboardList,
  FileQuestion,
  Users,
} from 'lucide-react'
import { fetchAdminOverview } from '../../services/adminService'

/**
 * Trang tổng quan Bảng quản trị Giáo viên.
 */
export default function AdminDashboardPage() {
  const [stats, setStats] = useState({
    studentCount: 0,
    topicCount: 0,
    questionCount: 0,
    examCount: 0,
  })
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    let active = true
    fetchAdminOverview()
      .then((data) => {
        if (active) setStats(data)
      })
      .catch((err) => console.error('Lỗi tải thống kê Admin:', err))
      .finally(() => {
        if (active) setLoading(false)
      })

    return () => {
      active = false
    }
  }, [])

  const cards = [
    {
      label: 'Học sinh',
      value: stats.studentCount,
      icon: Users,
      to: '/admin/students',
      color: 'text-brand-green bg-brand-green-light',
    },
    {
      label: 'Chuyên đề',
      value: stats.topicCount,
      icon: BookOpen,
      to: '/admin/curriculum',
      color: 'text-emerald-700 bg-emerald-50',
    },
    {
      label: 'Câu hỏi ngân hàng',
      value: stats.questionCount,
      icon: FileQuestion,
      to: '/admin/exams',
      color: 'text-amber-700 bg-amber-50',
    },
    {
      label: 'Đề thi thử',
      value: stats.examCount,
      icon: ClipboardCheck,
      to: '/admin/exams',
      color: 'text-brand-red bg-red-50',
    },
  ]

  const quickActions = [
    {
      title: 'Quản lý tài khoản học sinh',
      desc: 'Cấp tên đăng nhập, mật khẩu, sửa hoặc khóa tài khoản học sinh.',
      to: '/admin/students',
      icon: Users,
    },
    {
      title: 'Soạn chuyên đề & bài học KaTeX',
      desc: 'Thêm bài học theo 4 mức độ cho Khối 6, 7, 8, 9 với xem trước công thức.',
      to: '/admin/curriculum',
      icon: BookOpen,
    },
    {
      title: 'Ngân hàng câu hỏi & Đề thi thử',
      desc: 'Tạo câu hỏi trắc nghiệm/tự luận và ghép thành đề thi bấm giờ.',
      to: '/admin/exams',
      icon: FileQuestion,
    },
    {
      title: 'Giao bài tập & Theo dõi tiến độ',
      desc: 'Giao bài theo học sinh và xem thống kê điểm số từng em.',
      to: '/admin/assignments',
      icon: ClipboardList,
    },
    {
      title: 'Thống kê kết quả học tập',
      desc: 'Xem số bài đã học, số lượt làm bài và điểm trung bình của từng học sinh.',
      to: '/admin/analytics',
      icon: BarChart3,
    },
  ]

  return (
    <div className="space-y-8">
      <div>
        <h1 className="font-display text-2xl font-extrabold text-slate-900">
          Bảng quản trị – TOÁN THẦY TRỊNH
        </h1>
        <p className="mt-1 text-sm text-slate-600">
          Quản lý toàn bộ học sinh, chương trình Toán Cấp 2 (Lớp 6–9), ngân hàng câu hỏi và đề thi.
        </p>
      </div>

      {/* 4 thẻ số liệu */}
      <div className="grid grid-cols-2 gap-4 lg:grid-cols-4">
        {cards.map((c) => {
          const Icon = c.icon
          return (
            <Link
              key={c.label}
              to={c.to}
              className="rounded-2xl border border-slate-200 bg-white p-5 shadow-xs hover:border-brand-green/50 transition-colors"
            >
              <div className={`inline-flex h-10 w-10 items-center justify-center rounded-xl ${c.color}`}>
                <Icon className="h-5 w-5" />
              </div>
              <p className="mt-3 text-xs font-semibold text-slate-500">{c.label}</p>
              <p className="mt-1 font-display text-2xl font-extrabold text-slate-900">
                {loading ? '...' : c.value}
              </p>
            </Link>
          )
        })}
      </div>

      {/* Lối tắt chức năng */}
      <div className="grid grid-cols-1 gap-4 md:grid-cols-2">
        {quickActions.map((act) => {
          const Icon = act.icon
          return (
            <Link
              key={act.to}
              to={act.to}
              className="group flex items-start justify-between gap-4 rounded-2xl border border-slate-200 bg-white p-5 shadow-xs hover:border-brand-green/50 hover:shadow-md transition-all"
            >
              <div className="flex items-start gap-3.5">
                <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl bg-brand-green-light text-brand-green">
                  <Icon className="h-5 w-5" />
                </div>
                <div>
                  <h2 className="font-display text-base font-bold text-slate-900 group-hover:text-brand-green">
                    {act.title}
                  </h2>
                  <p className="mt-1 text-xs text-slate-600 leading-relaxed">{act.desc}</p>
                </div>
              </div>
              <ArrowRight className="h-5 w-5 text-slate-400 group-hover:text-brand-green shrink-0 mt-1" />
            </Link>
          )
        })}
      </div>
    </div>
  )
}
