import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import {
  ArrowRight,
  Award,
  BookOpen,
  CalendarClock,
  CheckCircle2,
  ClipboardCheck,
  Sparkles,
} from 'lucide-react'
import { useAuth } from '../../hooks/useAuth'
import {
  fetchGrades,
  fetchStudentAssignments,
  fetchStudentDashboardStats,
  fetchTopicsWithProgress,
} from '../../services/studentService'

/**
 * Trang chủ Học sinh (Hỗ trợ chuyển đổi bộ lọc Khối lớp 6–9).
 */
export default function HomePage() {
  const { user, profile } = useAuth()
  const [grades, setGrades] = useState([])
  const [selectedGradeId, setSelectedGradeId] = useState(null)
  const [topics, setTopics] = useState([])
  const [assignments, setAssignments] = useState([])
  const [stats, setStats] = useState({
    completedLessons: 0,
    totalAttempts: 0,
    avgScore: null,
    recentAttempts: [],
  })
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    if (!user) return
    let active = true

    Promise.all([
      fetchGrades(),
      fetchStudentAssignments(user.id),
      fetchStudentDashboardStats(user.id),
    ])
      .then(([gradeList, assignmentList, dashStats]) => {
        if (!active) return
        setGrades(gradeList)
        setAssignments(assignmentList)
        setStats(dashStats)
        const defaultGrade =
          gradeList.find((g) => g.id === profile?.grade_id) ||
          gradeList.find((g) => g.is_active) ||
          gradeList[0]
        if (defaultGrade) setSelectedGradeId(defaultGrade.id)
      })
      .catch((err) => console.error('Lỗi tải trang chủ:', err))
      .finally(() => {
        if (active) setLoading(false)
      })

    return () => {
      active = false
    }
  }, [user, profile?.grade_id])

  useEffect(() => {
    if (!user || !selectedGradeId) return
    let active = true

    fetchTopicsWithProgress(selectedGradeId, user.id)
      .then((topicList) => {
        if (active) setTopics(topicList)
      })
      .catch((err) => console.error('Lỗi tải chuyên đề:', err))

    return () => {
      active = false
    }
  }, [user, selectedGradeId])

  const selectedGrade = grades.find((g) => g.id === selectedGradeId)
  const featuredTopics = topics.slice(0, 6)
  const overallProgress =
    topics.length > 0
      ? Math.round(topics.reduce((sum, t) => sum + t.progress, 0) / topics.length)
      : 0

  return (
    <div className="space-y-8">
      {/* Khu vực chào mừng + Tiến độ tổng quan */}
      <section className="relative overflow-hidden rounded-2xl bg-gradient-to-br from-brand-green to-emerald-800 p-6 sm:p-8 text-white shadow-md">
        <div className="relative z-10 flex flex-col gap-6 lg:flex-row lg:items-center lg:justify-between">
          <div className="space-y-2.5 max-w-2xl">
            <div className="flex flex-wrap items-center gap-2">
              <span className="inline-flex items-center gap-1.5 rounded-full bg-white/15 px-3 py-1 text-xs font-semibold tracking-wide text-green-50 backdrop-blur-sm">
                <Sparkles className="h-3.5 w-3.5 text-amber-300" />
                LỘ TRÌNH BỒI DƯỠNG HSG TOÁN CẤP 2 (THCS)
              </span>
              <span className="inline-flex items-center rounded-full bg-brand-red/90 px-2.5 py-1 text-[11px] font-bold text-white shadow-xs">
                Cấp 2 • Lớp 6–9
              </span>
            </div>

            <h1 className="font-display text-2xl sm:text-3xl font-bold tracking-normal">
              Chào mừng trở lại, {profile?.full_name || 'bạn'}!
            </h1>
            <p className="text-sm sm:text-base text-green-50/90 leading-relaxed">
              “Tư duy Toán học không đến từ việc nhớ công thức, mà đến từ sự kiên trì khám phá bản chất từng bài toán.”
            </p>

            {/* Bộ chọn nhanh 4 khối lớp Cấp 2 */}
            {grades.length > 0 && (
              <div className="flex flex-wrap items-center gap-1.5 pt-1 text-[11px] font-semibold">
                {grades.map((g, idx) => {
                  const isSelected = g.id === selectedGradeId
                  return (
                    <div key={g.id} className="inline-flex items-center gap-1.5">
                      {idx > 0 && <span className="text-green-200/60">→</span>}
                      <button
                        type="button"
                        onClick={() => setSelectedGradeId(g.id)}
                        className={`rounded-md px-2.5 py-0.5 transition-all cursor-pointer ${
                          isSelected
                            ? 'bg-white text-brand-green font-bold shadow-xs'
                            : g.is_active
                            ? 'bg-white/20 text-white hover:bg-white/30'
                            : 'bg-white/10 text-green-100/70 hover:bg-white/20'
                        }`}
                      >
                        Lớp {g.level} {!g.is_active ? '(Sắp mở)' : ''}
                      </button>
                    </div>
                  )
                })}
              </div>
            )}
          </div>

          <div className="grid grid-cols-3 gap-3 sm:gap-4 shrink-0">
            <div className="rounded-xl bg-white/10 p-3.5 backdrop-blur-sm border border-white/15">
              <p className="text-xs text-green-100">Tiến độ chung</p>
              <p className="mt-1 font-display text-xl sm:text-2xl font-extrabold">
                {loading ? '...' : `${overallProgress}%`}
              </p>
            </div>
            <div className="rounded-xl bg-white/10 p-3.5 backdrop-blur-sm border border-white/15">
              <p className="text-xs text-green-100">Điểm TB thi</p>
              <p className="mt-1 font-display text-xl sm:text-2xl font-extrabold">
                {loading ? '...' : stats.avgScore ?? '—'}
              </p>
            </div>
            <div className="rounded-xl bg-white/10 p-3.5 backdrop-blur-sm border border-white/15">
              <p className="text-xs text-green-100">Bài đã học</p>
              <p className="mt-1 font-display text-xl sm:text-2xl font-extrabold">
                {loading ? '...' : stats.completedLessons}
              </p>
            </div>
          </div>
        </div>
      </section>

      {/* Bài tập được giao & Thành tích học tập */}
      <section className="grid grid-cols-1 gap-6 lg:grid-cols-3">
        <div className="lg:col-span-2 rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-xs">
          <div className="flex items-center justify-between mb-4">
            <div className="flex items-center gap-2">
              <CalendarClock className="h-5 w-5 text-brand-red" />
              <h2 className="font-display text-lg font-bold text-slate-900">
                Bài tập được giáo viên giao
              </h2>
            </div>
            {assignments.length > 0 && (
              <span className="rounded-full bg-red-50 px-2.5 py-0.5 text-xs font-bold text-brand-red">
                {assignments.length} bài được giao
              </span>
            )}
          </div>

          {loading ? (
            <p className="text-sm text-slate-500">Đang tải danh sách bài tập...</p>
          ) : assignments.length === 0 ? (
            <div className="rounded-xl border border-dashed border-slate-200 bg-slate-50 p-6 text-center text-sm text-slate-500">
              Hiện chưa có bài tập riêng nào được giao. Hãy chọn một chuyên đề bên dưới để tự luyện nhé!
            </div>
          ) : (
            <div className="space-y-3">
              {assignments.map((item) => (
                <div
                  key={item.id}
                  className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 rounded-xl border border-slate-200 p-4 hover:border-brand-green/40 hover:bg-brand-green-light/30 transition-colors"
                >
                  <div className="space-y-1">
                    <p className="font-semibold text-slate-900">{item.title}</p>
                    {item.description && (
                      <p className="text-xs text-slate-600">{item.description}</p>
                    )}
                    {item.due_date && (
                      <p className="text-xs font-semibold text-brand-red">
                        Hạn nộp: {new Date(item.due_date).toLocaleString('vi-VN')}
                      </p>
                    )}
                  </div>

                  {item.topic_id && (
                    <Link
                      to={`/topics/${item.topic_id}`}
                      className="inline-flex items-center justify-center gap-1.5 rounded-lg bg-brand-green px-4 py-2 text-xs font-bold text-white hover:bg-brand-green-dark transition-colors shrink-0"
                    >
                      <span>Vào làm ngay</span>
                      <ArrowRight className="h-3.5 w-3.5" />
                    </Link>
                  )}
                </div>
              ))}
            </div>
          )}
        </div>

        <div className="rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-xs flex flex-col justify-between">
          <div>
            <div className="flex items-center gap-2 mb-4">
              <Award className="h-5 w-5 text-brand-green" />
              <h2 className="font-display text-lg font-bold text-slate-900">
                Hoạt động gần đây
              </h2>
            </div>

            {loading ? (
              <p className="text-sm text-slate-500">Đang tải...</p>
            ) : stats.recentAttempts.length === 0 ? (
              <p className="text-sm text-slate-500 leading-relaxed">
                Bạn chưa có lượt luyện tập hoặc thi thử nào. Hãy bắt đầu bài học đầu tiên hoặc vào{' '}
                <Link to="/exams" className="font-bold text-brand-green hover:underline">
                  Phòng thi thử
                </Link>
                !
              </p>
            ) : (
              <ul className="space-y-3 text-sm">
                {stats.recentAttempts.map((att) => (
                  <li key={att.id} className="flex items-start gap-2.5">
                    {att.mode === 'exam' ? (
                      <ClipboardCheck className="h-4 w-4 text-brand-red shrink-0 mt-0.5" />
                    ) : (
                      <CheckCircle2 className="h-4 w-4 text-brand-green shrink-0 mt-0.5" />
                    )}
                    <div className="text-slate-700">
                      <span className="font-semibold">
                        {att.mode === 'exam' ? 'Thi thử' : 'Luyện tập'}:{' '}
                      </span>
                      <strong className="text-brand-green">
                        {att.score}/{att.max_score} điểm
                      </strong>
                    </div>
                  </li>
                ))}
              </ul>
            )}
          </div>

          <Link
            to="/history"
            className="mt-5 inline-flex items-center justify-center gap-1.5 rounded-lg border border-slate-200 bg-slate-50 px-4 py-2 text-xs font-bold text-slate-700 hover:bg-slate-100 transition-colors"
          >
            <span>Xem lịch sử & thống kê</span>
            <ArrowRight className="h-3.5 w-3.5" />
          </Link>
        </div>
      </section>

      {/* Các chuyên đề nổi bật */}
      <section className="space-y-4">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-2">
            <BookOpen className="h-5 w-5 text-brand-green" />
            <h2 className="font-display text-xl font-bold text-slate-900">
              Các chuyên đề trọng tâm {selectedGrade ? `(Lớp ${selectedGrade.level})` : ''}
            </h2>
          </div>
          <Link
            to="/topics"
            className="inline-flex items-center gap-1 text-sm font-bold text-brand-green hover:underline"
          >
            <span>Xem tất cả {topics.length} chuyên đề</span>
            <ArrowRight className="h-4 w-4" />
          </Link>
        </div>

        {loading ? (
          <p className="text-sm text-slate-500">Đang tải danh sách chuyên đề...</p>
        ) : featuredTopics.length === 0 ? (
          <div className="rounded-2xl border border-dashed border-slate-200 bg-white p-8 text-center text-sm text-slate-500">
            Chưa có chuyên đề nào cho khối lớp này.
          </div>
        ) : (
          <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-3">
            {featuredTopics.map((topic) => (
              <Link
                key={topic.id}
                to={`/topics/${topic.id}`}
                className="group flex flex-col justify-between rounded-2xl border border-slate-200 bg-white p-5 shadow-xs transition-all hover:-translate-y-0.5 hover:border-brand-green/50 hover:shadow-md"
              >
                <div>
                  <div className="flex items-center justify-between mb-3">
                    <span className="inline-flex items-center rounded-lg bg-brand-green-light px-2.5 py-1 text-xs font-extrabold text-brand-green">
                      Chuyên đề {String(topic.order_index).padStart(2, '0')}
                    </span>
                    <span className="text-xs font-medium text-slate-500">
                      {topic.lessonCount} bài học
                    </span>
                  </div>

                  <h3 className="font-display text-base font-bold text-slate-900 group-hover:text-brand-green transition-colors">
                    {topic.title}
                  </h3>
                  <p className="mt-1.5 text-xs leading-relaxed text-slate-600 line-clamp-2">
                    {topic.description}
                  </p>
                </div>

                <div className="mt-5 space-y-2">
                  <div className="flex items-center justify-between text-xs">
                    <span className="font-medium text-slate-500">Tiến độ</span>
                    <span className="font-bold text-brand-green">{topic.progress}%</span>
                  </div>
                  <div className="h-2 w-full overflow-hidden rounded-full bg-slate-100">
                    <div
                      className="h-full rounded-full bg-brand-green transition-all"
                      style={{ width: `${topic.progress}%` }}
                    />
                  </div>
                </div>
              </Link>
            ))}
          </div>
        )}
      </section>
    </div>
  )
}
