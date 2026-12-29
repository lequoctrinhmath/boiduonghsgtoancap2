import { useCallback, useEffect, useRef, useState } from 'react'
import { useNavigate, useParams } from 'react-router-dom'
import { AlertTriangle, Clock, Send } from 'lucide-react'
import MathRenderer from '../../components/math/MathRenderer'
import { useAuth } from '../../hooks/useAuth'
import {
  fetchExamWithQuestions,
  submitAttemptWithAnswers,
} from '../../services/studentService'

function formatTimer(totalSeconds) {
  const mins = Math.floor(totalSeconds / 60)
  const secs = totalSeconds % 60
  return `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`
}

/**
 * Phòng thi thử có đồng hồ đếm ngược và tự động nộp bài khi hết giờ.
 */
export default function ExamRoomPage() {
  const { examId } = useParams()
  const navigate = useNavigate()
  const { user } = useAuth()

  const [exam, setExam] = useState(null)
  const [questions, setQuestions] = useState([])
  const [answersMap, setAnswersMap] = useState({})
  const [secondsLeft, setSecondsLeft] = useState(null)
  const [loading, setLoading] = useState(true)
  const [submitting, setSubmitting] = useState(false)

  const startedAtRef = useRef(null)
  const hasSubmittedRef = useRef(false)

  useEffect(() => {
    if (!examId) return
    let active = true

    fetchExamWithQuestions(examId)
      .then(({ exam: e, questions: qs }) => {
        if (!active) return
        setExam(e)
        setQuestions(qs)
        setSecondsLeft((e.duration_minutes || 15) * 60)
        startedAtRef.current = new Date().toISOString()
      })
      .catch((err) => console.error('Lỗi tải đề thi:', err))
      .finally(() => {
        if (active) setLoading(false)
      })

    return () => {
      active = false
    }
  }, [examId])

  const handleSubmitExam = useCallback(async () => {
    if (hasSubmittedRef.current || !exam || !user) return
    hasSubmittedRef.current = true
    setSubmitting(true)

    try {
      const attempt = await submitAttemptWithAnswers({
        studentId: user.id,
        mode: 'exam',
        examId: exam.id,
        questions,
        answersMap,
        startedAt: startedAtRef.current,
      })
      navigate(`/exams/result/${attempt.id}`, { replace: true })
    } catch (err) {
      console.error('Lỗi nộp bài thi:', err)
      hasSubmittedRef.current = false
      setSubmitting(false)
    }
  }, [answersMap, exam, navigate, questions, user])

  useEffect(() => {
    if (secondsLeft === null || secondsLeft <= 0) return

    const timer = setInterval(() => {
      setSecondsLeft((prev) => {
        if (prev === null) return null
        if (prev <= 1) {
          handleSubmitExam()
          return 0
        }
        return prev - 1
      })
    }, 1000)

    return () => clearInterval(timer)
  }, [secondsLeft, handleSubmitExam])

  if (loading) {
    return <p className="text-sm text-slate-500">Đang chuẩn bị phòng thi...</p>
  }

  if (!exam) {
    return <p className="text-sm text-brand-red">Không tìm thấy đề thi.</p>
  }

  const isLowTime = secondsLeft !== null && secondsLeft <= 120

  return (
    <div className="space-y-6">
      {/* Thanh trạng thái & Đồng hồ đếm ngược */}
      <div className="sticky top-16 z-30 flex flex-wrap items-center justify-between gap-3 rounded-2xl border border-slate-200 bg-white/95 p-4 shadow-sm backdrop-blur">
        <div>
          <h1 className="font-display text-base sm:text-lg font-extrabold text-slate-900">
            {exam.title}
          </h1>
          <p className="text-xs text-slate-500">
            Đã trả lời {Object.values(answersMap).filter((v) => v?.trim()).length}/{questions.length} câu
          </p>
        </div>

        <div className="flex items-center gap-3">
          <div
            className={`inline-flex items-center gap-2 rounded-xl border px-3.5 py-2 font-display text-base font-extrabold ${
              isLowTime
                ? 'border-red-200 bg-red-50 text-brand-red animate-pulse'
                : 'border-green-200 bg-brand-green-light text-brand-green'
            }`}
          >
            {isLowTime ? <AlertTriangle className="h-4 w-4" /> : <Clock className="h-4 w-4" />}
            <span>{secondsLeft !== null ? formatTimer(secondsLeft) : '--:--'}</span>
          </div>

          <button
            type="button"
            onClick={handleSubmitExam}
            disabled={submitting}
            className="inline-flex items-center gap-1.5 rounded-xl bg-brand-green px-4 py-2 text-xs sm:text-sm font-bold text-white hover:bg-brand-green-dark disabled:opacity-50 cursor-pointer"
          >
            <Send className="h-4 w-4" />
            <span>{submitting ? 'Đang nộp...' : 'Nộp bài'}</span>
          </button>
        </div>
      </div>

      {/* Danh sách câu hỏi */}
      <div className="space-y-4">
        {questions.map((q, idx) => {
          const val = answersMap[q.id] || ''
          return (
            <div
              key={q.id}
              className="rounded-2xl border border-slate-200 bg-white p-5 shadow-xs space-y-3"
            >
              <div className="flex items-start justify-between gap-2">
                <div className="text-sm font-medium text-slate-900">
                  <span className="font-bold text-brand-green mr-1.5">
                    Câu {idx + 1}:
                  </span>
                  <MathRenderer content={q.content_latex} />
                </div>
                <span className="shrink-0 rounded-md bg-slate-100 px-2 py-0.5 text-xs font-bold text-slate-600">
                  {q.points} điểm
                </span>
              </div>

              {q.type === 'multiple_choice' && Array.isArray(q.options) ? (
                <div className="grid grid-cols-1 gap-2 sm:grid-cols-2">
                  {q.options.map((opt) => (
                    <label
                      key={opt.key}
                      className={`flex items-center gap-2.5 rounded-xl border p-3 text-sm cursor-pointer transition-colors ${
                        val === opt.key
                          ? 'border-brand-green bg-brand-green-light font-semibold'
                          : 'border-slate-200 hover:bg-slate-50'
                      }`}
                    >
                      <input
                        type="radio"
                        name={`exam-q-${q.id}`}
                        value={opt.key}
                        checked={val === opt.key}
                        onChange={(e) =>
                          setAnswersMap((prev) => ({ ...prev, [q.id]: e.target.value }))
                        }
                        className="accent-brand-green"
                      />
                      <span className="font-bold text-slate-700">{opt.key}.</span>
                      <MathRenderer content={opt.text} />
                    </label>
                  ))}
                </div>
              ) : q.type === 'short_answer' ? (
                <input
                  type="text"
                  value={val}
                  onChange={(e) =>
                    setAnswersMap((prev) => ({ ...prev, [q.id]: e.target.value }))
                  }
                  placeholder="Nhập đáp số của bạn..."
                  className="w-full sm:w-80 rounded-xl border border-slate-200 px-3.5 py-2 text-sm focus:border-brand-green focus:outline-none"
                />
              ) : (
                <textarea
                  rows={4}
                  value={val}
                  onChange={(e) =>
                    setAnswersMap((prev) => ({ ...prev, [q.id]: e.target.value }))
                  }
                  placeholder="Nhập bài làm tự luận..."
                  className="w-full rounded-xl border border-slate-200 px-3.5 py-2 text-sm focus:border-brand-green focus:outline-none"
                />
              )}
            </div>
          )
        })}
      </div>
    </div>
  )
}
