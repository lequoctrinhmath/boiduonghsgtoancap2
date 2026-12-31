import { useEffect, useState } from 'react'
import { Link, useParams } from 'react-router-dom'
import {
  ArrowLeft,
  BookOpenCheck,
  CheckCircle2,
  ChevronDown,
  ChevronUp,
  Compass,
  Lightbulb,
  PenTool,
  Send,
  XCircle,
} from 'lucide-react'
import MathRenderer from '../../components/math/MathRenderer'
import { useAuth } from '../../hooks/useAuth'
import {
  fetchPracticeQuestions,
  fetchTopicAndLessons,
  submitAttemptWithAnswers,
  upsertLessonProgress,
} from '../../services/studentService'
import { LEARNING_LEVELS } from '../../utils/constants'

/**
 * Trang học Chuyên đề, xem lý thuyết KaTeX, đánh dấu hoàn thành và luyện tập trực tiếp.
 */
export default function LessonPage() {
  const { topicId } = useParams()
  const { user } = useAuth()

  const [topic, setTopic] = useState(null)
  const [lessons, setLessons] = useState([])
  const [progressMap, setProgressMap] = useState({})
  const [selectedLevel, setSelectedLevel] = useState(1)
  const [selectedLessonId, setSelectedLessonId] = useState(null)
  const [showExampleSteps, setShowExampleSteps] = useState(true)

  const [questions, setQuestions] = useState([])
  const [answersMap, setAnswersMap] = useState({})
  const [practiceResult, setPracticeResult] = useState(null)
  const [submittingPractice, setSubmittingPractice] = useState(false)
  const [loadedTopicId, setLoadedTopicId] = useState(null)

  useEffect(() => {
    if (!topicId || !user) return
    let active = true

    fetchTopicAndLessons(topicId, user.id)
      .then(({ topic: t, lessons: l, progressMap: pMap }) => {
        if (!active) return
        setTopic(t)
        setLessons(l)
        setProgressMap(pMap)
        const firstInLevel = l.find((item) => item.level === 1) || l[0]
        if (firstInLevel) {
          setSelectedLevel(firstInLevel.level)
          setSelectedLessonId(firstInLevel.id)
        }
        setLoadedTopicId(topicId)
      })
      .catch((err) => {
        console.error('Lỗi tải bài học:', err)
        if (active) setLoadedTopicId(topicId)
      })

    return () => {
      active = false
    }
  }, [topicId, user])

  const loading = loadedTopicId !== topicId
  const lessonsInLevel = lessons.filter((l) => l.level === selectedLevel)
  const currentLesson =
    lessonsInLevel.find((l) => l.id === selectedLessonId) || lessonsInLevel[0] || null
  const currentLessonId = currentLesson?.id || null

  useEffect(() => {
    if (!currentLessonId) return
    let active = true

    fetchPracticeQuestions(currentLessonId)
      .then((qs) => {
        if (active) {
          setQuestions(qs)
          setAnswersMap({})
          setPracticeResult(null)
        }
      })
      .catch((err) => console.error('Lỗi tải câu hỏi luyện tập:', err))

    return () => {
      active = false
    }
  }, [currentLessonId])

  const handleSelectLevel = (lvlId) => {
    setSelectedLevel(lvlId)
    const first = lessons.find((l) => l.level === lvlId)
    setSelectedLessonId(first ? first.id : null)
  }

  const handleToggleCompleted = async () => {
    if (!currentLesson || !user) return
    const nextStatus =
      progressMap[currentLesson.id] === 'completed' ? 'in_progress' : 'completed'
    try {
      await upsertLessonProgress(user.id, currentLesson.id, nextStatus)
      setProgressMap((prev) => ({ ...prev, [currentLesson.id]: nextStatus }))
    } catch (err) {
      console.error('Lỗi lưu tiến độ:', err)
    }
  }

  const handleSubmitPractice = async (e) => {
    e.preventDefault()
    if (!currentLesson || !user || questions.length === 0) return

    setSubmittingPractice(true)
    try {
      const attempt = await submitAttemptWithAnswers({
        studentId: user.id,
        mode: 'practice',
        lessonId: currentLesson.id,
        questions,
        answersMap,
      })
      setPracticeResult(attempt)
    } catch (err) {
      console.error('Lỗi nộp bài luyện tập:', err)
    } finally {
      setSubmittingPractice(false)
    }
  }

  if (loading) {
    return <p className="text-sm text-slate-500">Đang tải nội dung chuyên đề...</p>
  }

  if (!topic) {
    return (
      <div className="rounded-2xl border border-slate-200 bg-white p-8 text-center">
        <p className="text-sm text-slate-600">Không tìm thấy chuyên đề này.</p>
        <Link to="/topics" className="mt-3 inline-block text-sm font-bold text-brand-green">
          ← Quay lại danh sách chuyên đề
        </Link>
      </div>
    )
  }

  const isCompleted = currentLesson && progressMap[currentLesson.id] === 'completed'

  return (
    <div className="space-y-6">
      {/* Thanh điều hướng quay lại & Tiêu đề chuyên đề */}
      <div className="space-y-3">
        <Link
          to="/topics"
          className="inline-flex items-center gap-1.5 text-sm font-semibold text-brand-green hover:underline"
        >
          <ArrowLeft className="h-4 w-4" />
          <span>Quay lại danh sách chuyên đề</span>
        </Link>

        <div className="rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-xs">
          <span className="inline-block rounded-lg bg-brand-green-light px-2.5 py-1 text-xs font-extrabold text-brand-green mb-2">
            Chuyên đề {String(topic.order_index).padStart(2, '0')}
          </span>
          <h1 className="font-display text-xl sm:text-2xl font-extrabold text-slate-900">
            {topic.title}
          </h1>
          <p className="mt-1 text-sm text-slate-600">{topic.description}</p>

          {/* Thanh chọn 4 mức độ */}
          <div className="mt-5 grid grid-cols-2 gap-2 sm:grid-cols-4">
            {LEARNING_LEVELS.map((lvl) => {
              const isSelected = selectedLevel === lvl.id
              const isOlympic = lvl.id === 4
              const countInLvl = lessons.filter((l) => l.level === lvl.id).length
              return (
                <button
                  key={lvl.id}
                  type="button"
                  onClick={() => handleSelectLevel(lvl.id)}
                  className={`rounded-xl border px-3 py-2.5 text-left text-xs sm:text-sm font-bold transition-all cursor-pointer ${
                    isSelected
                      ? isOlympic
                        ? 'border-brand-red bg-brand-red text-white shadow-sm'
                        : 'border-brand-green bg-brand-green text-white shadow-sm'
                      : 'border-slate-200 bg-slate-50 text-slate-700 hover:bg-slate-100'
                  }`}
                >
                  <div>{lvl.name}</div>
                  <div className={`text-[11px] font-medium mt-0.5 ${isSelected ? 'text-white/85' : 'text-slate-500'}`}>
                    {countInLvl} bài học
                  </div>
                </button>
              )
            })}
          </div>

          {/* Danh sách bài học trong mức độ nếu có nhiều bài */}
          {lessonsInLevel.length > 1 && (
            <div className="mt-4 flex flex-wrap gap-2 border-t border-slate-100 pt-4">
              {lessonsInLevel.map((l, idx) => (
                <button
                  key={l.id}
                  type="button"
                  onClick={() => setSelectedLessonId(l.id)}
                  className={`rounded-lg px-3 py-1.5 text-xs font-bold cursor-pointer ${
                    currentLesson?.id === l.id
                      ? 'bg-brand-green-light text-brand-green ring-1 ring-brand-green'
                      : 'bg-slate-100 text-slate-700 hover:bg-slate-200'
                  }`}
                >
                  Bài {idx + 1}: {l.title}
                </button>
              ))}
            </div>
          )}
        </div>
      </div>

      {/* Nội dung bài học chi tiết */}
      {!currentLesson ? (
        <div className="rounded-2xl border border-dashed border-slate-200 bg-white p-8 text-center text-sm text-slate-500">
          Chưa có bài học nào ở mức độ này. Thầy Trịnh sẽ cập nhật nội dung sớm!
        </div>
      ) : (
        <div className="space-y-5">
          {/* Tiêu đề bài học & Nút đánh dấu hoàn thành */}
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 rounded-2xl border border-green-200 bg-brand-green-light/60 p-5">
            <h2 className="font-display text-lg sm:text-xl font-extrabold text-slate-900">
              {currentLesson.title}
            </h2>
            <button
              type="button"
              onClick={handleToggleCompleted}
              className={`inline-flex items-center gap-2 rounded-xl px-4 py-2 text-xs font-bold transition-colors cursor-pointer shrink-0 ${
                isCompleted
                  ? 'bg-brand-green text-white'
                  : 'border border-brand-green bg-white text-brand-green hover:bg-brand-green-light'
              }`}
            >
              <CheckCircle2 className="h-4 w-4" />
              <span>{isCompleted ? 'Đã hoàn thành bài học' : 'Đánh dấu hoàn thành'}</span>
            </button>
          </div>

          {/* 1. Mục tiêu bài học */}
          {Array.isArray(currentLesson.objectives) && currentLesson.objectives.length > 0 && (
            <section className="rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-xs">
              <div className="flex items-center gap-2 mb-3">
                <Compass className="h-5 w-5 text-brand-green" />
                <h3 className="font-display text-base font-bold text-slate-900">
                  1. Mục tiêu bài học
                </h3>
              </div>
              <ul className="list-disc pl-5 space-y-1.5 text-sm text-slate-700">
                {currentLesson.objectives.map((obj, idx) => (
                  <li key={idx}>
                    <MathRenderer content={obj} />
                  </li>
                ))}
              </ul>
            </section>
          )}

          {/* 2. Kiến thức trọng tâm & 3. Phương pháp giải */}
          <div className="grid grid-cols-1 gap-5 lg:grid-cols-2">
            <section className="rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-xs">
              <div className="flex items-center gap-2 mb-3">
                <BookOpenCheck className="h-5 w-5 text-brand-green" />
                <h3 className="font-display text-base font-bold text-slate-900">
                  2. Kiến thức trọng tâm
                </h3>
              </div>
              <div className="whitespace-pre-line text-sm leading-relaxed text-slate-700">
                <MathRenderer content={currentLesson.core_knowledge} />
              </div>
            </section>

            <section className="rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-xs">
              <div className="flex items-center gap-2 mb-3">
                <Lightbulb className="h-5 w-5 text-amber-500" />
                <h3 className="font-display text-base font-bold text-slate-900">
                  3. Phương pháp giải
                </h3>
              </div>
              <div className="whitespace-pre-line text-sm leading-relaxed text-slate-700">
                <MathRenderer content={currentLesson.solving_methods} />
              </div>
            </section>
          </div>

          {/* 4. Ví dụ minh họa & Lời giải từng bước */}
          {Array.isArray(currentLesson.examples) && currentLesson.examples.length > 0 && (
            <section className="rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-xs space-y-4">
              <div className="flex items-center justify-between">
                <h3 className="font-display text-base font-bold text-slate-900">
                  4. Ví dụ minh họa & Lời giải từng bước
                </h3>
                <button
                  type="button"
                  onClick={() => setShowExampleSteps((prev) => !prev)}
                  className="inline-flex items-center gap-1 rounded-lg border border-slate-200 px-3 py-1.5 text-xs font-semibold text-slate-700 hover:bg-slate-50 cursor-pointer"
                >
                  {showExampleSteps ? (
                    <>
                      <ChevronUp className="h-4 w-4" />
                      <span>Thu gọn lời giải</span>
                    </>
                  ) : (
                    <>
                      <ChevronDown className="h-4 w-4" />
                      <span>Xem lời giải từng bước</span>
                    </>
                  )}
                </button>
              </div>

              {currentLesson.examples.map((ex, idx) => (
                <div
                  key={ex.id || idx}
                  className="space-y-3 rounded-xl bg-slate-50 p-4 border border-slate-200"
                >
                  <div className="text-sm font-semibold text-slate-900">
                    <span className="text-brand-green mr-1.5">Đề bài:</span>
                    <MathRenderer content={ex.question} />
                  </div>

                  {showExampleSteps && Array.isArray(ex.steps) && (
                    <div className="space-y-2 border-t border-slate-200 pt-3">
                      <p className="text-xs font-bold uppercase tracking-wider text-brand-green">
                        Lời giải chi tiết:
                      </p>
                      <ol className="space-y-2 text-sm text-slate-700">
                        {ex.steps.map((step, i) => (
                          <li key={i} className="flex gap-2">
                            <span className="font-bold text-brand-green shrink-0">
                              Bước {i + 1}:
                            </span>
                            <MathRenderer content={step} />
                          </li>
                        ))}
                      </ol>
                    </div>
                  )}
                </div>
              ))}
            </section>
          )}

          {/* 5. Luyện tập tương tác & Chấm điểm ngay */}
          <section className="rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-xs space-y-4">
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2">
                <PenTool className="h-5 w-5 text-brand-green" />
                <h3 className="font-display text-base font-bold text-slate-900">
                  5. Bài tập tự luyện & Nâng cao
                </h3>
              </div>
              {practiceResult && (
                <span className="rounded-full bg-brand-green-light px-3 py-1 text-xs font-extrabold text-brand-green">
                  Kết quả: {practiceResult.score}/{practiceResult.max_score} điểm
                </span>
              )}
            </div>

            {questions.length === 0 ? (
              <p className="text-sm text-slate-500">
                Chưa có câu hỏi luyện tập nào cho bài học này.
              </p>
            ) : (
              <form onSubmit={handleSubmitPractice} className="space-y-4">
                {questions.map((q, index) => {
                  const studentAns = answersMap[q.id] || ''
                  const isCorrect =
                    practiceResult &&
                    q.type !== 'essay' &&
                    studentAns.trim().toLowerCase() ===
                      (q.correct_answer || '').trim().toLowerCase()

                  return (
                    <div
                      key={q.id}
                      className="rounded-xl border border-slate-200 p-4 space-y-3"
                    >
                      <div className="flex items-start justify-between gap-2">
                        <div className="text-sm font-medium text-slate-900">
                          <span className="font-bold text-brand-green mr-1.5">
                            Câu {index + 1}:
                          </span>
                          <MathRenderer content={q.content_latex} />
                        </div>
                        <span className="shrink-0 text-xs font-semibold text-slate-500">
                          {q.points} điểm
                        </span>
                      </div>

                      {q.type === 'multiple_choice' && Array.isArray(q.options) ? (
                        <div className="grid grid-cols-1 gap-2 sm:grid-cols-2">
                          {q.options.map((opt) => (
                            <label
                              key={opt.key}
                              className={`flex items-center gap-2.5 rounded-lg border p-2.5 text-sm cursor-pointer transition-colors ${
                                studentAns === opt.key
                                  ? 'border-brand-green bg-brand-green-light/70 font-semibold'
                                  : 'border-slate-200 hover:bg-slate-50'
                              }`}
                            >
                              <input
                                type="radio"
                                name={`q-${q.id}`}
                                value={opt.key}
                                checked={studentAns === opt.key}
                                disabled={Boolean(practiceResult)}
                                onChange={(e) =>
                                  setAnswersMap((prev) => ({
                                    ...prev,
                                    [q.id]: e.target.value,
                                  }))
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
                          value={studentAns}
                          disabled={Boolean(practiceResult)}
                          onChange={(e) =>
                            setAnswersMap((prev) => ({ ...prev, [q.id]: e.target.value }))
                          }
                          placeholder="Nhập đáp án ngắn của bạn (ví dụ: 4)..."
                          className="w-full sm:w-80 rounded-lg border border-slate-200 px-3 py-2 text-sm focus:border-brand-green focus:outline-none"
                        />
                      ) : (
                        <textarea
                          rows={3}
                          value={studentAns}
                          disabled={Boolean(practiceResult)}
                          onChange={(e) =>
                            setAnswersMap((prev) => ({ ...prev, [q.id]: e.target.value }))
                          }
                          placeholder="Trình bày lời giải tự luận của bạn..."
                          className="w-full rounded-lg border border-slate-200 px-3 py-2 text-sm focus:border-brand-green focus:outline-none"
                        />
                      )}

                      {practiceResult && (
                        <div
                          className={`rounded-lg p-3 text-xs sm:text-sm border space-y-1.5 ${
                            q.type === 'essay'
                              ? 'bg-slate-50 border-slate-200 text-slate-800'
                              : isCorrect
                              ? 'bg-brand-green-light border-green-200 text-slate-800'
                              : 'bg-red-50 border-red-200 text-slate-800'
                          }`}
                        >
                          {q.type !== 'essay' && (
                            <div className="flex items-center gap-1.5 font-bold">
                              {isCorrect ? (
                                <>
                                  <CheckCircle2 className="h-4 w-4 text-brand-green" />
                                  <span className="text-brand-green">Chính xác!</span>
                                </>
                              ) : (
                                <>
                                  <XCircle className="h-4 w-4 text-brand-red" />
                                  <span className="text-brand-red">
                                    Chưa đúng. Đáp án đúng: {q.correct_answer}
                                  </span>
                                </>
                              )}
                            </div>
                          )}
                          <div>
                            <strong className="text-slate-900">Hướng dẫn giải: </strong>
                            <MathRenderer content={q.solution_latex} />
                          </div>
                        </div>
                      )}
                    </div>
                  )
                })}

                {!practiceResult && (
                  <button
                    type="submit"
                    disabled={submittingPractice}
                    className="inline-flex items-center gap-2 rounded-xl bg-brand-green px-5 py-2.5 text-sm font-bold text-white hover:bg-brand-green-dark disabled:opacity-50 cursor-pointer"
                  >
                    <Send className="h-4 w-4" />
                    <span>{submittingPractice ? 'Đang chấm bài...' : 'Nộp bài & Xem lời giải'}</span>
                  </button>
                )}
              </form>
            )}
          </section>
        </div>
      )}
    </div>
  )
}
