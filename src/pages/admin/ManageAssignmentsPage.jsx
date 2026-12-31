import { useEffect, useState } from 'react'
import { ClipboardList, Plus, Trash2 } from 'lucide-react'
import { useAuth } from '../../hooks/useAuth'
import {
  createAssignmentWithTargets,
  deleteAssignment,
  fetchAllAssignmentsAdmin,
  fetchStudents,
  fetchTopicsByGradeAdmin,
} from '../../services/adminService'
import { fetchGrades } from '../../services/studentService'

/**
 * Trang Giao bài tập cho học sinh.
 */
export default function ManageAssignmentsPage() {
  const { user } = useAuth()
  const [assignments, setAssignments] = useState([])
  const [students, setStudents] = useState([])
  const [grades, setGrades] = useState([])
  const [selectedGradeId, setSelectedGradeId] = useState('')
  const [topics, setTopics] = useState([])

  const [title, setTitle] = useState('')
  const [description, setDescription] = useState('')
  const [topicId, setTopicId] = useState('')
  const [dueDate, setDueDate] = useState('')
  const [selectedStudents, setSelectedStudents] = useState([])
  const [msg, setMsg] = useState('')

  const loadData = async () => {
    const [aList, sList, gList] = await Promise.all([
      fetchAllAssignmentsAdmin(),
      fetchStudents(),
      fetchGrades(),
    ])
    setAssignments(aList)
    setStudents(sList)
    const g7 = gList.find((g) => g.level === 7) || gList[0]
    if (g7) {
      const tList = await fetchTopicsByGradeAdmin(g7.id)
      setTopics(tList)
      setTopicId((prev) => prev || tList[0]?.id || '')
    }
  }

  useEffect(() => {
    let active = true
    Promise.all([fetchAllAssignmentsAdmin(), fetchStudents(), fetchGrades()]).then(
      async ([aList, sList, gList]) => {
        if (!active) return
        setAssignments(aList)
        setStudents(sList)
        setGrades(gList)
        const g7 = gList.find((g) => g.level === 7) || gList[0]
        if (g7) {
          setSelectedGradeId(String(g7.id))
          const tList = await fetchTopicsByGradeAdmin(g7.id)
          if (!active) return
          setTopics(tList)
          setTopicId((prev) => prev || tList[0]?.id || '')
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
    setTopicId(tList[0]?.id || '')
  }

  const toggleStudent = (id) => {
    setSelectedStudents((prev) =>
      prev.includes(id) ? prev.filter((x) => x !== id) : [...prev, id]
    )
  }

  const selectAllStudents = () => {
    setSelectedStudents(students.map((s) => s.id))
  }

  const handleSubmit = async (e) => {
    e.preventDefault()
    if (!title.trim() || selectedStudents.length === 0) return

    await createAssignmentWithTargets({
      assignmentPayload: {
        title: title.trim(),
        description: description.trim() || null,
        teacher_id: user.id,
        topic_id: topicId || null,
        due_date: dueDate ? new Date(dueDate).toISOString() : null,
      },
      studentIds: selectedStudents,
    })

    setTitle('')
    setDescription('')
    setSelectedStudents([])
    setMsg('Đã giao bài tập cho học sinh!')
    await loadData()
  }

  return (
    <div className="space-y-6">
      <div className="flex items-center gap-2.5">
        <ClipboardList className="h-6 w-6 text-brand-green" />
        <div>
          <h1 className="font-display text-2xl font-extrabold text-slate-900">
            Giao bài tập về nhà
          </h1>
          <p className="text-sm text-slate-600">
            Giao bài theo chuyên đề cho từng học sinh hoặc cả lớp kèm hạn nộp.
          </p>
        </div>
      </div>

      {msg && (
        <div className="rounded-xl border border-green-200 bg-brand-green-light p-3 text-xs font-bold text-brand-green">
          {msg}
        </div>
      )}

      <form
        onSubmit={handleSubmit}
        className="rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-xs space-y-4"
      >
        <div className="grid grid-cols-1 gap-4 sm:grid-cols-3">
          <input
            type="text"
            value={title}
            onChange={(e) => setTitle(e.target.value)}
            placeholder="Tiêu đề bài tập được giao..."
            className="sm:col-span-2 rounded-xl border border-slate-200 px-3 py-2 text-sm"
          />
          <input
            type="datetime-local"
            value={dueDate}
            onChange={(e) => setDueDate(e.target.value)}
            className="rounded-xl border border-slate-200 px-3 py-2 text-xs"
          />
        </div>

        <div className="grid grid-cols-1 gap-4 sm:grid-cols-3">
          <select
            value={selectedGradeId}
            onChange={(e) => handleGradeChange(e.target.value)}
            className="rounded-xl border border-slate-200 bg-white px-3 py-2 text-xs font-bold"
          >
            {grades.map((g) => (
              <option key={g.id} value={g.id}>
                Lớp {g.level}
              </option>
            ))}
          </select>
          <select
            value={topicId}
            onChange={(e) => setTopicId(e.target.value)}
            className="rounded-xl border border-slate-200 bg-white px-3 py-2 text-xs font-semibold"
          >
            {topics.map((t) => (
              <option key={t.id} value={t.id}>
                CĐ {t.order_index}: {t.title}
              </option>
            ))}
          </select>
          <input
            type="text"
            value={description}
            onChange={(e) => setDescription(e.target.value)}
            placeholder="Ghi chú dặn dò học sinh (không bắt buộc)..."
            className="rounded-xl border border-slate-200 px-3 py-2 text-xs"
          />
        </div>

        <div className="space-y-2">
          <div className="flex items-center justify-between">
            <span className="text-xs font-bold text-slate-700">
              Chọn học sinh nhận bài ({selectedStudents.length}/{students.length}):
            </span>
            <button
              type="button"
              onClick={selectAllStudents}
              className="text-xs font-bold text-brand-green hover:underline cursor-pointer"
            >
              Chọn tất cả
            </button>
          </div>
          <div className="flex flex-wrap gap-2">
            {students.map((st) => {
              const checked = selectedStudents.includes(st.id)
              return (
                <button
                  key={st.id}
                  type="button"
                  onClick={() => toggleStudent(st.id)}
                  className={`rounded-lg border px-3 py-1.5 text-xs font-semibold cursor-pointer ${
                    checked
                      ? 'border-brand-green bg-brand-green-light text-brand-green'
                      : 'border-slate-200 bg-slate-50 text-slate-700'
                  }`}
                >
                  {st.full_name} ({st.class_name || st.username})
                </button>
              )
            })}
          </div>
        </div>

        <button
          type="submit"
          disabled={!title.trim() || selectedStudents.length === 0}
          className="inline-flex items-center gap-2 rounded-xl bg-brand-green px-4 py-2.5 text-xs font-bold text-white hover:bg-brand-green-dark disabled:opacity-50 cursor-pointer"
        >
          <Plus className="h-4 w-4" />
          <span>Giao bài tập</span>
        </button>
      </form>

      <div className="space-y-3">
        {assignments.map((a) => (
          <div
            key={a.id}
            className="flex items-center justify-between gap-4 rounded-2xl border border-slate-200 bg-white p-4 shadow-xs"
          >
            <div>
              <p className="font-bold text-slate-900 text-sm">{a.title}</p>
              <p className="text-xs text-slate-500">
                {a.topic?.title || 'Chuyên đề'} • Đã giao cho {a.targets?.length || 0} học sinh
                {a.due_date ? ` • Hạn: ${new Date(a.due_date).toLocaleString('vi-VN')}` : ''}
              </p>
            </div>
            <button
              type="button"
              onClick={async () => {
                await deleteAssignment(a.id)
                await loadData()
              }}
              className="rounded-lg border border-red-200 bg-red-50 p-2 text-brand-red cursor-pointer"
            >
              <Trash2 className="h-4 w-4" />
            </button>
          </div>
        ))}
      </div>
    </div>
  )
}
