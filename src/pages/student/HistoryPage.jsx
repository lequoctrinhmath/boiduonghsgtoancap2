import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { ArrowRight, CheckCircle2, ClipboardCheck, History } from 'lucide-react'
import { useAuth } from '../../hooks/useAuth'
import { fetchAttemptHistory } from '../../services/studentService'

/**
 * Trang Lịch sử học tập & Thống kê kết quả cá nhân của học sinh.
 */
export default function HistoryPage() {
  const { user } = useAuth()
  const [attempts, setAttempts] = useState([])
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    if (!user) return
    let active = true

    fetchAttemptHistory(user.id)
      .then((data) => {
        if (active) setAttempts(data)
      })
      .catch((err) => console.error('Lỗi tải lịch sử:', err))
      .finally(() => {
        if (active) setLoading(false)
      })

    return () => {
      active = false
    }
  }, [user])

  return (
    <div className="space-y-6">
      <div className="flex items-center gap-2.5">
        <History className="h-6 w-6 text-brand-green" />
        <div>
          <h1 className="font-display text-2xl font-extrabold text-slate-900">
            Lịch sử học tập & Kết quả
          </h1>
          <p className="text-sm text-slate-600">
            Theo dõi toàn bộ các bài luyện tập và đề thi thử bạn đã hoàn thành.
          </p>
        </div>
      </div>

      {loading ? (
        <p className="text-sm text-slate-500">Đang tải lịch sử...</p>
      ) : attempts.length === 0 ? (
        <div className="rounded-2xl border border-dashed border-slate-200 bg-white p-8 text-center text-sm text-slate-500">
          Bạn chưa có lịch sử làm bài nào. Hãy bắt đầu học chuyên đề hoặc thử sức tại Phòng thi thử nhé!
        </div>
      ) : (
        <div className="space-y-3">
          {attempts.map((att) => {
            const title = att.exam?.title || att.lesson?.title || 'Bài luyện tập'
            const isExam = att.mode === 'exam'
            return (
              <div
                key={att.id}
                className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 rounded-2xl border border-slate-200 bg-white p-4 sm:p-5 shadow-xs"
              >
                <div className="space-y-1">
                  <div className="flex items-center gap-2">
                    <span
                      className={`inline-flex items-center gap-1 rounded-full px-2.5 py-0.5 text-[11px] font-bold ${
                        isExam
                          ? 'bg-red-50 text-brand-red'
                          : 'bg-brand-green-light text-brand-green'
                      }`}
                    >
                      {isExam ? (
                        <ClipboardCheck className="h-3 w-3" />
                      ) : (
                        <CheckCircle2 className="h-3 w-3" />
                      )}
                      {isExam ? 'Thi thử' : 'Luyện tập'}
                    </span>
                    <span className="text-xs text-slate-500">
                      {new Date(att.submitted_at || att.started_at).toLocaleString('vi-VN')}
                    </span>
                  </div>
                  <p className="font-display text-base font-bold text-slate-900">{title}</p>
                </div>

                <div className="flex items-center gap-4">
                  <div className="text-right">
                    <p className="text-[11px] text-slate-500">Điểm số</p>
                    <p className="font-display text-lg font-extrabold text-brand-green">
                      {att.score}/{att.max_score}
                    </p>
                  </div>

                  <Link
                    to={`/exams/result/${att.id}`}
                    className="inline-flex items-center gap-1 rounded-xl border border-slate-200 bg-slate-50 px-3.5 py-2 text-xs font-bold text-slate-700 hover:bg-slate-100"
                  >
                    <span>Xem lời giải</span>
                    <ArrowRight className="h-3.5 w-3.5" />
                  </Link>
                </div>
              </div>
            )
          })}
        </div>
      )}
    </div>
  )
}
