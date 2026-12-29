import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { ArrowRight, ClipboardCheck, Clock, Trophy } from 'lucide-react'
import { fetchPublishedExams } from '../../services/studentService'

/**
 * Danh sách đề thi thử Olympic có giới hạn thời gian.
 */
export default function ExamsPage() {
  const [exams, setExams] = useState([])
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    let active = true
    fetchPublishedExams()
      .then((data) => {
        if (active) setExams(data)
      })
      .catch((err) => console.error('Lỗi tải danh sách đề thi:', err))
      .finally(() => {
        if (active) setLoading(false)
      })

    return () => {
      active = false
    }
  }, [])

  return (
    <div className="space-y-6">
      <div>
        <h1 className="font-display text-2xl font-extrabold text-slate-900">
          Phòng thi thử Olympic
        </h1>
        <p className="mt-1 text-sm text-slate-600">
          Làm bài trong thời gian quy định. Hệ thống tự động nộp bài khi hết giờ và giải thích đáp án chi tiết.
        </p>
      </div>

      {loading ? (
        <p className="text-sm text-slate-500">Đang tải danh sách đề thi...</p>
      ) : exams.length === 0 ? (
        <div className="rounded-2xl border border-dashed border-slate-200 bg-white p-8 text-center text-sm text-slate-500">
          Hiện chưa có đề thi thử nào được phát hành.
        </div>
      ) : (
        <div className="grid grid-cols-1 gap-4 md:grid-cols-2">
          {exams.map((exam) => (
            <div
              key={exam.id}
              className="flex flex-col justify-between rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-xs"
            >
              <div className="space-y-2">
                <div className="flex items-center justify-between">
                  <span className="inline-flex items-center gap-1.5 rounded-lg bg-red-50 px-2.5 py-1 text-xs font-bold text-brand-red">
                    <ClipboardCheck className="h-3.5 w-3.5" />
                    Đề thi thử
                  </span>
                  <span className="inline-flex items-center gap-1 text-xs font-semibold text-slate-500">
                    <Clock className="h-3.5 w-3.5 text-brand-green" />
                    {exam.duration_minutes} phút
                  </span>
                </div>

                <h2 className="font-display text-lg font-bold text-slate-900">
                  {exam.title}
                </h2>
                {exam.description && (
                  <p className="text-xs text-slate-600 leading-relaxed">
                    {exam.description}
                  </p>
                )}
              </div>

              <div className="mt-5 flex items-center justify-between border-t border-slate-100 pt-4">
                <span className="inline-flex items-center gap-1 text-xs font-bold text-slate-700">
                  <Trophy className="h-4 w-4 text-amber-500" />
                  Thang điểm: {exam.total_points}
                </span>

                <Link
                  to={`/exams/${exam.id}/take`}
                  className="inline-flex items-center gap-1.5 rounded-xl bg-brand-green px-4 py-2 text-xs font-bold text-white hover:bg-brand-green-dark transition-colors"
                >
                  <span>Bắt đầu làm bài</span>
                  <ArrowRight className="h-3.5 w-3.5" />
                </Link>
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  )
}
