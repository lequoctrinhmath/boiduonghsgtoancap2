import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { ArrowRight, ClipboardCheck, Clock, Trophy } from 'lucide-react'
import { fetchGrades, fetchPublishedExams } from '../../services/studentService'

/**
 * Danh sách đề thi thử Olympic có bộ lọc theo Khối lớp (6, 7, 8, 9).
 */
export default function ExamsPage() {
  const [exams, setExams] = useState([])
  const [grades, setGrades] = useState([])
  const [selectedGradeId, setSelectedGradeId] = useState('all')
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    let active = true
    Promise.all([fetchPublishedExams(), fetchGrades()])
      .then(([examList, gradeList]) => {
        if (!active) return
        setExams(examList)
        setGrades(gradeList.filter((g) => g.is_active))
      })
      .catch((err) => console.error('Lỗi tải danh sách đề thi:', err))
      .finally(() => {
        if (active) setLoading(false)
      })

    return () => {
      active = false
    }
  }, [])

  const filteredExams =
    selectedGradeId === 'all'
      ? exams
      : exams.filter((e) => e.grade_id === Number(selectedGradeId))

  const getGradeLevel = (gradeId) => {
    const g = grades.find((item) => item.id === gradeId)
    return g ? `Lớp ${g.level}` : null
  }

  return (
    <div className="space-y-6">
      <div className="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
        <div>
          <h1 className="font-display text-2xl font-extrabold text-slate-900">
            Phòng thi thử Olympic
          </h1>
          <p className="mt-1 text-sm text-slate-600">
            Làm bài trong thời gian quy định. Hệ thống tự động nộp bài khi hết giờ và giải thích đáp án chi tiết.
          </p>
        </div>

        {/* Bộ lọc theo khối lớp */}
        {grades.length > 0 && (
          <div className="flex flex-wrap items-center gap-2">
            <button
              type="button"
              onClick={() => setSelectedGradeId('all')}
              className={`rounded-xl border px-3.5 py-2 text-xs font-bold cursor-pointer transition-colors ${
                selectedGradeId === 'all'
                  ? 'border-brand-green bg-brand-green text-white'
                  : 'border-slate-200 bg-white text-slate-700 hover:bg-slate-50'
              }`}
            >
              Tất cả ({exams.length})
            </button>
            {grades.map((g) => (
              <button
                key={g.id}
                type="button"
                onClick={() => setSelectedGradeId(String(g.id))}
                className={`rounded-xl border px-3.5 py-2 text-xs font-bold cursor-pointer transition-colors ${
                  selectedGradeId === String(g.id)
                    ? 'border-brand-green bg-brand-green text-white'
                    : 'border-slate-200 bg-white text-slate-700 hover:bg-slate-50'
                }`}
              >
                Lớp {g.level}
              </button>
            ))}
          </div>
        )}
      </div>

      {loading ? (
        <p className="text-sm text-slate-500">Đang tải danh sách đề thi...</p>
      ) : filteredExams.length === 0 ? (
        <div className="rounded-2xl border border-dashed border-slate-200 bg-white p-8 text-center text-sm text-slate-500">
          Hiện chưa có đề thi thử nào cho khối lớp này.
        </div>
      ) : (
        <div className="grid grid-cols-1 gap-4 md:grid-cols-2">
          {filteredExams.map((exam) => {
            const gradeLabel = getGradeLevel(exam.grade_id)
            return (
              <div
                key={exam.id}
                className="flex flex-col justify-between rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-xs"
              >
                <div className="space-y-2">
                  <div className="flex items-center justify-between gap-2">
                    <div className="flex items-center gap-2">
                      <span className="inline-flex items-center gap-1.5 rounded-lg bg-red-50 px-2.5 py-1 text-xs font-bold text-brand-red">
                        <ClipboardCheck className="h-3.5 w-3.5" />
                        Đề thi thử
                      </span>
                      {gradeLabel && (
                        <span className="rounded-lg bg-brand-green-light px-2.5 py-1 text-xs font-bold text-brand-green">
                          {gradeLabel}
                        </span>
                      )}
                    </div>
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
            )
          })}
        </div>
      )}
    </div>
  )
}
