import { useEffect, useState } from 'react'
import { ClipboardCheck, Eye, EyeOff, FileQuestion, Plus, Trash2 } from 'lucide-react'
import MathRenderer from '../../components/math/MathRenderer'
import { useAuth } from '../../hooks/useAuth'
import {
  createExamWithQuestions,
  createQuestion,
  deleteExam,
  deleteQuestion,
  fetchAllExamsAdmin,
  fetchAllQuestionsAdmin,
  fetchTopicsByGradeAdmin,
  toggleExamPublish,
} from '../../services/adminService'
import { fetchGrades } from '../../services/studentService'
import { LEARNING_LEVELS } from '../../utils/constants'

/**
 * Trang Quản lý Ngân hàng câu hỏi & Tạo Đề thi thử.
 */
export default function ManageExamsPage() {
  const { user } = useAuth()
  const [grades, setGrades] = useState([])
  const [selectedGradeId, setSelectedGradeId] = useState('')
  const [topics, setTopics] = useState([])
  const [questions, setQuestions] = useState([])
  const [exams, setExams] = useState([])
  const [msg, setMsg] = useState('')

  // Form thêm câu hỏi
  const [qTopicId, setQTopicId] = useState('')
  const [qLevel, setQLevel] = useState('1')
  const [qType, setQType] = useState('multiple_choice')
  const [qContent, setQContent] = useState('')
  const [optA, setOptA] = useState('')
  const [optB, setOptB] = useState('')
  const [optC, setOptC] = useState('')
  const [optD, setOptD] = useState('')
  const [qCorrect, setQCorrect] = useState('A')
  const [qSolution, setQSolution] = useState('')

  // Form tạo đề thi
  const [examTitle, setExamTitle] = useState('')
  const [examDuration, setExamDuration] = useState('30')
  const [selectedQIds, setSelectedQIds] = useState([])

  const loadAll = async (overrideGradeId) => {
    const [gList, qList, eList] = await Promise.all([
      fetchGrades(),
      fetchAllQuestionsAdmin(),
      fetchAllExamsAdmin(),
    ])
    setGrades(gList)
    setQuestions(qList)
    setExams(eList)
    const targetGId =
      overrideGradeId ||
      selectedGradeId ||
      String((gList.find((g) => g.level === 7) || gList[0])?.id || '')
    if (targetGId) {
      setSelectedGradeId(targetGId)
      const tList = await fetchTopicsByGradeAdmin(Number(targetGId))
      setTopics(tList)
      setQTopicId(tList[0]?.id || '')
    }
  }

  useEffect(() => {
    let active = true
    Promise.all([fetchGrades(), fetchAllQuestionsAdmin(), fetchAllExamsAdmin()]).then(
      async ([gList, qList, eList]) => {
        if (!active) return
        setGrades(gList)
        setQuestions(qList)
        setExams(eList)
        const g7 = gList.find((g) => g.level === 7) || gList[0]
        if (g7) {
          setSelectedGradeId(String(g7.id))
          const tList = await fetchTopicsByGradeAdmin(g7.id)
          if (!active) return
          setTopics(tList)
          setQTopicId((prev) => prev || tList[0]?.id || '')
        }
      }
    )
    return () => {
      active = false
    }
  }, [])

  const handleGradeChange = async (newGradeId) => {
    setSelectedGradeId(newGradeId)
    const tList = await fetchTopicsByGradeAdmin(Number(newGradeId))
    setTopics(tList)
    setQTopicId(tList[0]?.id || '')
  }

  const handleCreateQuestion = async (e) => {
    e.preventDefault()
    if (!qTopicId || !qContent.trim()) return

    const options =
      qType === 'multiple_choice'
        ? [
            { key: 'A', text: optA },
            { key: 'B', text: optB },
            { key: 'C', text: optC },
            { key: 'D', text: optD },
          ]
        : []

    await createQuestion({
      topic_id: qTopicId,
      level: Number(qLevel),
      type: qType,
      content_latex: qContent,
      options,
      correct_answer: qType === 'essay' ? null : qCorrect.trim(),
      solution_latex: qSolution,
      points: 2.5,
      is_practice: true,
    })

    setQContent('')
    setOptA('')
    setOptB('')
    setOptC('')
    setOptD('')
    setQSolution('')
    setMsg('Đã thêm câu hỏi vào ngân hàng.')
    await loadAll()
  }

  const handleToggleSelectQ = (qId) => {
    setSelectedQIds((prev) =>
      prev.includes(qId) ? prev.filter((id) => id !== qId) : [...prev, qId]
    )
  }

  const handleCreateExam = async (e) => {
    e.preventDefault()
    if (!examTitle.trim() || selectedQIds.length === 0 || !selectedGradeId) return
    await createExamWithQuestions({
      examPayload: {
        grade_id: Number(selectedGradeId),
        title: examTitle.trim(),
        duration_minutes: Number(examDuration) || 30,
        total_points: 10,
        is_published: true,
        created_by: user.id,
      },
      questionIds: selectedQIds,
    })
    setExamTitle('')
    setSelectedQIds([])
    setMsg('Đã tạo và phát hành đề thi thử mới.')
    await loadAll(selectedGradeId)
  }

  return (
    <div className="space-y-8">
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div className="flex items-center gap-2.5">
          <FileQuestion className="h-6 w-6 text-brand-green" />
          <div>
            <h1 className="font-display text-2xl font-extrabold text-slate-900">
              Ngân hàng Câu hỏi & Đề thi thử
            </h1>
            <p className="text-sm text-slate-600">
              Thêm câu hỏi chuẩn KaTeX, sau đó tích chọn câu hỏi để ghép thành đề thi bấm giờ.
            </p>
          </div>
        </div>

        <select
          value={selectedGradeId}
          onChange={(e) => handleGradeChange(e.target.value)}
          className="rounded-xl border border-slate-200 bg-white px-4 py-2 text-sm font-bold text-slate-800 focus:border-brand-green focus:outline-none"
        >
          {grades.map((g) => (
            <option key={g.id} value={g.id}>
              Lớp {g.level}
            </option>
          ))}
        </select>
      </div>

      {msg && (
        <div className="rounded-xl border border-green-200 bg-brand-green-light p-3 text-xs font-bold text-brand-green">
          {msg}
        </div>
      )}

      {/* Phần 1: Form thêm câu hỏi */}
      <form
        onSubmit={handleCreateQuestion}
        className="rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-xs space-y-4"
      >
        <h2 className="font-display text-base font-bold text-slate-900">
          1. Thêm câu hỏi mới vào Ngân hàng
        </h2>

        <div className="grid grid-cols-1 gap-3 sm:grid-cols-3">
          <select
            value={qTopicId}
            onChange={(e) => setQTopicId(e.target.value)}
            className="rounded-xl border border-slate-200 bg-white px-3 py-2 text-xs font-semibold"
          >
            {topics.map((t) => (
              <option key={t.id} value={t.id}>
                CĐ {t.order_index}: {t.title}
              </option>
            ))}
          </select>
          <select
            value={qLevel}
            onChange={(e) => setQLevel(e.target.value)}
            className="rounded-xl border border-slate-200 bg-white px-3 py-2 text-xs font-semibold"
          >
            {LEARNING_LEVELS.map((l) => (
              <option key={l.id} value={l.id}>
                {l.name}
              </option>
            ))}
          </select>
          <select
            value={qType}
            onChange={(e) => setQType(e.target.value)}
            className="rounded-xl border border-slate-200 bg-white px-3 py-2 text-xs font-semibold"
          >
            <option value="multiple_choice">Trắc nghiệm (A, B, C, D)</option>
            <option value="short_answer">Điền đáp số ngắn</option>
            <option value="essay">Tự luận</option>
          </select>
        </div>

        <textarea
          rows={3}
          value={qContent}
          onChange={(e) => setQContent(e.target.value)}
          placeholder="Đề bài câu hỏi (hỗ trợ $...$ LaTeX)..."
          className="w-full rounded-xl border border-slate-200 px-3 py-2 text-xs font-mono"
        />
        {qContent && (
          <div className="rounded-xl bg-slate-50 border border-slate-200 p-3 text-xs">
            <span className="font-bold text-brand-green mr-1">Xem trước:</span>
            <MathRenderer content={qContent} />
          </div>
        )}

        {qType === 'multiple_choice' && (
          <div className="grid grid-cols-1 gap-2 sm:grid-cols-2">
            <input type="text" value={optA} onChange={(e) => setOptA(e.target.value)} placeholder="Đáp án A..." className="rounded-lg border border-slate-200 px-3 py-2 text-xs" />
            <input type="text" value={optB} onChange={(e) => setOptB(e.target.value)} placeholder="Đáp án B..." className="rounded-lg border border-slate-200 px-3 py-2 text-xs" />
            <input type="text" value={optC} onChange={(e) => setOptC(e.target.value)} placeholder="Đáp án C..." className="rounded-lg border border-slate-200 px-3 py-2 text-xs" />
            <input type="text" value={optD} onChange={(e) => setOptD(e.target.value)} placeholder="Đáp án D..." className="rounded-lg border border-slate-200 px-3 py-2 text-xs" />
          </div>
        )}

        <div className="grid grid-cols-1 gap-3 sm:grid-cols-3">
          {qType !== 'essay' && (
            <input
              type="text"
              value={qCorrect}
              onChange={(e) => setQCorrect(e.target.value)}
              placeholder={qType === 'multiple_choice' ? 'Đáp án đúng (A/B/C/D)' : 'Đáp số đúng'}
              className="rounded-xl border border-slate-200 px-3 py-2 text-xs"
            />
          )}
          <input
            type="text"
            value={qSolution}
            onChange={(e) => setQSolution(e.target.value)}
            placeholder="Lời giải chi tiết (LaTeX)..."
            className="sm:col-span-2 rounded-xl border border-slate-200 px-3 py-2 text-xs"
          />
        </div>

        <button
          type="submit"
          className="inline-flex items-center gap-1.5 rounded-xl bg-brand-green px-4 py-2 text-xs font-bold text-white hover:bg-brand-green-dark cursor-pointer"
        >
          <Plus className="h-4 w-4" />
          <span>Lưu câu hỏi</span>
        </button>
      </form>

      {/* Phần 2: Ghép đề thi thử từ ngân hàng câu hỏi */}
      <div className="grid grid-cols-1 gap-6 lg:grid-cols-2">
        <div className="rounded-2xl border border-slate-200 bg-white p-5 shadow-xs space-y-3">
          <h2 className="font-display text-base font-bold text-slate-900">
            2. Chọn câu hỏi để tạo Đề thi ({selectedQIds.length} câu đã chọn)
          </h2>
          <div className="space-y-2 max-h-96 overflow-y-auto">
            {questions.map((q) => (
              <label
                key={q.id}
                className="flex items-start justify-between gap-2 rounded-xl border border-slate-200 p-3 text-xs cursor-pointer hover:bg-slate-50"
              >
                <div className="flex items-start gap-2.5">
                  <input
                    type="checkbox"
                    checked={selectedQIds.includes(q.id)}
                    onChange={() => handleToggleSelectQ(q.id)}
                    className="mt-0.5 accent-brand-green"
                  />
                  <div>
                    <MathRenderer content={q.content_latex} />
                    <p className="text-[11px] text-slate-400 mt-1">
                      Mức {q.level} • {q.type}
                    </p>
                  </div>
                </div>
                <button
                  type="button"
                  onClick={async (e) => {
                    e.preventDefault()
                    await deleteQuestion(q.id)
                    await loadAll()
                  }}
                  className="text-slate-400 hover:text-brand-red"
                >
                  <Trash2 className="h-3.5 w-3.5" />
                </button>
              </label>
            ))}
          </div>
        </div>

        <div className="space-y-4">
          <form
            onSubmit={handleCreateExam}
            className="rounded-2xl border border-slate-200 bg-white p-5 shadow-xs space-y-3"
          >
            <h2 className="font-display text-base font-bold text-slate-900">
              3. Phát hành Đề thi thử mới
            </h2>
            <input
              type="text"
              value={examTitle}
              onChange={(e) => setExamTitle(e.target.value)}
              placeholder="Tên đề thi thử (vd: Đề khảo sát HSG Tháng 1)..."
              className="w-full rounded-xl border border-slate-200 px-3 py-2 text-sm"
            />
            <div className="flex items-center gap-3">
              <label className="text-xs font-bold text-slate-700">Thời gian (phút):</label>
              <input
                type="number"
                value={examDuration}
                onChange={(e) => setExamDuration(e.target.value)}
                className="w-24 rounded-xl border border-slate-200 px-3 py-1.5 text-sm"
              />
            </div>
            <button
              type="submit"
              disabled={selectedQIds.length === 0 || !examTitle.trim()}
              className="w-full inline-flex items-center justify-center gap-2 rounded-xl bg-brand-red py-2.5 text-xs font-bold text-white hover:bg-red-700 disabled:opacity-50 cursor-pointer"
            >
              <ClipboardCheck className="h-4 w-4" />
              <span>Tạo & Phát hành Đề thi ({selectedQIds.length} câu)</span>
            </button>
          </form>

          {/* Danh sách đề thi hiện có */}
          <div className="rounded-2xl border border-slate-200 bg-white p-5 shadow-xs space-y-3">
            <h3 className="font-display text-sm font-bold text-slate-900">
              Danh sách Đề thi ({exams.length})
            </h3>
            {exams.map((ex) => (
              <div
                key={ex.id}
                className="flex items-center justify-between gap-2 rounded-xl border border-slate-200 p-3 text-xs"
              >
                <div>
                  <p className="font-bold text-slate-900">{ex.title}</p>
                  <p className="text-slate-500">{ex.duration_minutes} phút • {ex.total_points}đ</p>
                </div>
                <div className="flex items-center gap-1.5">
                  <button
                    type="button"
                    onClick={async () => {
                      await toggleExamPublish(ex.id, !ex.is_published)
                      await loadAll()
                    }}
                    className="rounded-lg border border-slate-200 px-2.5 py-1 font-semibold hover:bg-slate-50 cursor-pointer"
                  >
                    {ex.is_published ? <Eye className="h-3.5 w-3.5 text-brand-green" /> : <EyeOff className="h-3.5 w-3.5 text-slate-400" />}
                  </button>
                  <button
                    type="button"
                    onClick={async () => {
                      await deleteExam(ex.id)
                      await loadAll()
                    }}
                    className="rounded-lg border border-red-200 bg-red-50 px-2.5 py-1 text-brand-red cursor-pointer"
                  >
                    <Trash2 className="h-3.5 w-3.5" />
                  </button>
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>
    </div>
  )
}
