import { useEffect, useState } from 'react'
import { Link, useParams } from 'react-router-dom'
import { ArrowLeft, CheckCircle2, Trophy, XCircle } from 'lucide-react'
import MathRenderer from '../../components/math/MathRenderer'
import { fetchAttemptDetail } from '../../services/studentService'

/**
 * Trang xem điểm số, đáp án và lời giải chi tiết sau khi nộp bài.
 */
export default function ExamResultPage() {
  const { attemptId } = useParams()
  const [data, setData] = useState(null)
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    if (!attemptId) return
    let active = true

    fetchAttemptDetail(attemptId)
      .then((res) => {
        if (active) setData(res)
      })
      .catch((err) => console.error('Lỗi tải kết quả:', err))
      .finally(() => {
        if (active) setLoading(false)
      })

    return () => {
      active = false
    }
  }, [attemptId])

  if (loading) {
    return <p className="text-sm text-slate-500">Đang tải kết quả bài làm...</p>
  }

  if (!data?.attempt) {
    return <p className="text-sm text-brand-red">Không tìm thấy kết quả bài làm.</p>
  }

  const { attempt, answers } = data
  const title = attempt.exam?.title || attempt.lesson?.title || 'Kết quả bài làm'

  return (
    <div className="space-y-6">
      <Link
        to="/history"
        className="inline-flex items-center gap-1.5 text-sm font-semibold text-brand-green hover:underline"
      >
        <ArrowLeft className="h-4 w-4" />
        <span>Xem lịch sử học tập</span>
      </Link>

      {/* Thẻ tổng kết điểm */}
      <div className="rounded-2xl bg-gradient-to-br from-brand-green to-emerald-800 p-6 text-white shadow-md flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div className="space-y-1">
          <span className="text-xs font-bold uppercase tracking-wider text-green-100">
            {attempt.mode === 'exam' ? 'Kết quả thi thử' : 'Kết quả luyện tập'}
          </span>
          <h1 className="font-display text-xl sm:text-2xl font-extrabold">{title}</h1>
          {attempt.submitted_at && (
            <p className="text-xs text-green-100">
              Nộp lúc: {new Date(attempt.submitted_at).toLocaleString('vi-VN')}
            </p>
          )}
        </div>

        <div className="flex items-center gap-3 rounded-2xl bg-white/15 px-5 py-3 backdrop-blur-sm border border-white/20 shrink-0">
          <Trophy className="h-8 w-8 text-amber-300" />
          <div>
            <p className="text-xs text-green-100">Tổng điểm</p>
            <p className="font-display text-2xl font-extrabold">
              {attempt.score} / {attempt.max_score}
            </p>
          </div>
        </div>
      </div>

      {/* Chi tiết từng câu */}
      <div className="space-y-4">
        {answers.map((ans, idx) => {
          const q = ans.question
          if (!q) return null

          return (
            <div
              key={ans.id}
              className="rounded-2xl border border-slate-200 bg-white p-5 shadow-xs space-y-3"
            >
              <div className="flex items-start justify-between gap-2">
                <div className="text-sm font-medium text-slate-900">
                  <span className="font-bold text-brand-green mr-1.5">Câu {idx + 1}:</span>
                  <MathRenderer content={q.content_latex} />
                </div>
                <span className="shrink-0 text-xs font-bold text-slate-600">
                  +{ans.score_awarded}/{q.points}đ
                </span>
              </div>

              <div className="flex flex-wrap items-center gap-4 text-xs">
                <span>
                  <strong>Bài làm của bạn:</strong>{' '}
                  <span className="font-semibold text-slate-800">
                    {ans.student_answer || '(Bỏ trống)'}
                  </span>
                </span>
                {q.type !== 'essay' && (
                  <span className="inline-flex items-center gap-1 font-bold">
                    {ans.is_correct ? (
                      <>
                        <CheckCircle2 className="h-4 w-4 text-brand-green" />
                        <span className="text-brand-green">Đúng</span>
                      </>
                    ) : (
                      <>
                        <XCircle className="h-4 w-4 text-brand-red" />
                        <span className="text-brand-red">
                          Sai (Đáp án: {q.correct_answer})
                        </span>
                      </>
                    )}
                  </span>
                )}
              </div>

              {q.solution_latex && (
                <div className="rounded-xl bg-brand-green-light/70 border border-green-200 p-3.5 text-xs sm:text-sm text-slate-800">
                  <strong className="text-brand-green">Lời giải chi tiết: </strong>
                  <MathRenderer content={q.solution_latex} />
                </div>
              )}

              {ans.teacher_feedback && (
                <div className="rounded-xl bg-amber-50 border border-amber-200 p-3 text-xs text-amber-900">
                  <strong>Nhận xét của Thầy Trịnh:</strong> {ans.teacher_feedback}
                </div>
              )}
            </div>
          )
        })}
      </div>
    </div>
  )
}
