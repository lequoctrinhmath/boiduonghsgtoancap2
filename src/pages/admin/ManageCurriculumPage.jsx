import { useEffect, useState } from 'react'
import { BookOpen, Plus, Trash2 } from 'lucide-react'
import MathRenderer from '../../components/math/MathRenderer'
import {
  createLesson,
  createTopic,
  deleteLesson,
  deleteTopic,
  fetchLessonsAdmin,
  fetchTopicsByGradeAdmin,
} from '../../services/adminService'
import { fetchGrades } from '../../services/studentService'
import { LEARNING_LEVELS } from '../../utils/constants'

/**
 * Trang Quản lý Chuyên đề & Bài học 4 mức độ (có xem trước công thức KaTeX).
 */
export default function ManageCurriculumPage() {
  const [grades, setGrades] = useState([])
  const [selectedGradeId, setSelectedGradeId] = useState('')
  const [topics, setTopics] = useState([])
  const [selectedTopicId, setSelectedTopicId] = useState('')
  const [lessons, setLessons] = useState([])
  const [msg, setMsg] = useState('')

  // Form thêm chuyên đề
  const [topicOrder, setTopicOrder] = useState('11')
  const [topicTitle, setTopicTitle] = useState('')
  const [topicDesc, setTopicDesc] = useState('')

  // Form thêm bài học
  const [lessonLevel, setLessonLevel] = useState('1')
  const [lessonTitle, setLessonTitle] = useState('')
  const [objectivesText, setObjectivesText] = useState('')
  const [coreKnowledge, setCoreKnowledge] = useState('')
  const [solvingMethods, setSolvingMethods] = useState('')

  useEffect(() => {
    fetchGrades().then((list) => {
      setGrades(list)
      const g7 = list.find((g) => g.level === 7) || list[0]
      if (g7) setSelectedGradeId(String(g7.id))
    })
  }, [])

  const reloadTopics = async (gId) => {
    if (!gId) return
    const list = await fetchTopicsByGradeAdmin(Number(gId))
    setTopics(list)
    setSelectedTopicId((prev) => {
      if (list.length === 0) return ''
      return list.some((t) => t.id === prev) ? prev : list[0].id
    })
  }

  useEffect(() => {
    if (!selectedGradeId) return
    let active = true
    fetchTopicsByGradeAdmin(Number(selectedGradeId)).then((list) => {
      if (!active) return
      setTopics(list)
      setSelectedTopicId((prev) => {
        if (list.length === 0) return ''
        return list.some((t) => t.id === prev) ? prev : list[0].id
      })
    })
    return () => {
      active = false
    }
  }, [selectedGradeId])

  useEffect(() => {
    if (selectedTopicId) {
      fetchLessonsAdmin(selectedTopicId).then(setLessons)
    }
  }, [selectedTopicId])

  const handleCreateTopic = async (e) => {
    e.preventDefault()
    if (!topicTitle.trim() || !selectedGradeId) return
    await createTopic({
      grade_id: Number(selectedGradeId),
      order_index: Number(topicOrder) || topics.length + 1,
      title: topicTitle.trim(),
      description: topicDesc.trim(),
      is_published: true,
    })
    setTopicTitle('')
    setTopicDesc('')
    setMsg('Đã thêm chuyên đề mới.')
    await reloadTopics(selectedGradeId)
  }

  const handleDeleteTopic = async (tId) => {
    if (!window.confirm('Xóa chuyên đề sẽ xóa toàn bộ bài học bên trong. Tiếp tục?')) return
    await deleteTopic(tId)
    await reloadTopics(selectedGradeId)
  }

  const handleCreateLesson = async (e) => {
    e.preventDefault()
    if (!selectedTopicId || !lessonTitle.trim()) return

    const objectives = objectivesText
      .split('\n')
      .map((s) => s.trim())
      .filter(Boolean)

    await createLesson({
      topic_id: selectedTopicId,
      level: Number(lessonLevel),
      order_index: lessons.filter((l) => l.level === Number(lessonLevel)).length + 1,
      title: lessonTitle.trim(),
      objectives,
      core_knowledge: coreKnowledge,
      solving_methods: solvingMethods,
      examples: [],
      is_published: true,
    })
    setLessonTitle('')
    setObjectivesText('')
    setCoreKnowledge('')
    setSolvingMethods('')
    setMsg('Đã thêm bài học mới.')
    const updated = await fetchLessonsAdmin(selectedTopicId)
    setLessons(updated)
  }

  const handleDeleteLesson = async (lId) => {
    if (!window.confirm('Xóa bài học này?')) return
    await deleteLesson(lId)
    const updated = await fetchLessonsAdmin(selectedTopicId)
    setLessons(updated)
  }

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div className="flex items-center gap-2.5">
          <BookOpen className="h-6 w-6 text-brand-green" />
          <div>
            <h1 className="font-display text-2xl font-extrabold text-slate-900">
              Quản lý Chuyên đề & Bài học
            </h1>
            <p className="text-sm text-slate-600">
              Soạn nội dung theo 4 mức độ, hỗ trợ công thức LaTeX ($...$ hoặc $$...$$).
            </p>
          </div>
        </div>

        <select
          value={selectedGradeId}
          onChange={(e) => setSelectedGradeId(e.target.value)}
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

      <div className="grid grid-cols-1 gap-6 lg:grid-cols-3">
        {/* Cột trái: Danh sách chuyên đề & Form thêm chuyên đề */}
        <div className="space-y-4">
          <div className="rounded-2xl border border-slate-200 bg-white p-4 shadow-xs space-y-3">
            <h2 className="font-display text-sm font-bold text-slate-900">
              Chuyên đề ({topics.length})
            </h2>
            <div className="space-y-2 max-h-80 overflow-y-auto">
              {topics.map((t) => (
                <div
                  key={t.id}
                  onClick={() => setSelectedTopicId(t.id)}
                  className={`flex items-center justify-between gap-2 rounded-xl border p-3 text-xs cursor-pointer transition-colors ${
                    selectedTopicId === t.id
                      ? 'border-brand-green bg-brand-green-light font-bold text-brand-green'
                      : 'border-slate-200 hover:bg-slate-50 text-slate-700'
                  }`}
                >
                  <span>
                    {String(t.order_index).padStart(2, '0')}. {t.title}
                  </span>
                  <button
                    type="button"
                    onClick={(e) => {
                      e.stopPropagation()
                      handleDeleteTopic(t.id)
                    }}
                    className="text-slate-400 hover:text-brand-red"
                    title="Xóa chuyên đề"
                  >
                    <Trash2 className="h-3.5 w-3.5" />
                  </button>
                </div>
              ))}
            </div>
          </div>

          <form
            onSubmit={handleCreateTopic}
            className="rounded-2xl border border-slate-200 bg-white p-4 shadow-xs space-y-3"
          >
            <h3 className="font-display text-sm font-bold text-slate-900">Thêm chuyên đề mới</h3>
            <div className="grid grid-cols-4 gap-2">
              <input
                type="number"
                value={topicOrder}
                onChange={(e) => setTopicOrder(e.target.value)}
                placeholder="STT"
                className="col-span-1 rounded-lg border border-slate-200 px-2.5 py-2 text-xs"
              />
              <input
                type="text"
                value={topicTitle}
                onChange={(e) => setTopicTitle(e.target.value)}
                placeholder="Tên chuyên đề..."
                className="col-span-3 rounded-lg border border-slate-200 px-3 py-2 text-xs"
              />
            </div>
            <input
              type="text"
              value={topicDesc}
              onChange={(e) => setTopicDesc(e.target.value)}
              placeholder="Mô tả ngắn..."
              className="w-full rounded-lg border border-slate-200 px-3 py-2 text-xs"
            />
            <button
              type="submit"
              className="w-full inline-flex items-center justify-center gap-1.5 rounded-xl bg-brand-green py-2 text-xs font-bold text-white hover:bg-brand-green-dark cursor-pointer"
            >
              <Plus className="h-3.5 w-3.5" />
              <span>Thêm chuyên đề</span>
            </button>
          </form>
        </div>

        {/* Cột phải: Danh sách bài học & Form soạn bài học mới (có xem trước KaTeX) */}
        <div className="lg:col-span-2 space-y-5">
          <div className="rounded-2xl border border-slate-200 bg-white p-5 shadow-xs space-y-3">
            <h2 className="font-display text-base font-bold text-slate-900">
              Bài học trong chuyên đề ({lessons.length})
            </h2>
            {lessons.length === 0 ? (
              <p className="text-xs text-slate-500">Chưa có bài học nào trong chuyên đề này.</p>
            ) : (
              <div className="space-y-2">
                {lessons.map((l) => {
                  const lvl = LEARNING_LEVELS.find((x) => x.id === l.level)
                  return (
                    <div
                      key={l.id}
                      className="flex items-center justify-between gap-3 rounded-xl border border-slate-200 p-3 text-sm"
                    >
                      <div className="space-y-1">
                        <span
                          className={`inline-block rounded-full border px-2 py-0.5 text-[11px] font-bold ${
                            lvl?.badgeClass || ''
                          }`}
                        >
                          {lvl?.name}
                        </span>
                        <p className="font-semibold text-slate-900">{l.title}</p>
                      </div>
                      <button
                        type="button"
                        onClick={() => handleDeleteLesson(l.id)}
                        className="rounded-lg p-1.5 text-slate-400 hover:bg-red-50 hover:text-brand-red cursor-pointer"
                      >
                        <Trash2 className="h-4 w-4" />
                      </button>
                    </div>
                  )
                })}
              </div>
            )}
          </div>

          {selectedTopicId && (
            <form
              onSubmit={handleCreateLesson}
              className="rounded-2xl border border-slate-200 bg-white p-5 shadow-xs space-y-4"
            >
              <h3 className="font-display text-base font-bold text-slate-900">
                Soạn bài học mới (Hỗ trợ KaTeX)
              </h3>

              <div className="grid grid-cols-1 gap-3 sm:grid-cols-3">
                <select
                  value={lessonLevel}
                  onChange={(e) => setLessonLevel(e.target.value)}
                  className="rounded-xl border border-slate-200 bg-white px-3 py-2 text-xs font-bold"
                >
                  {LEARNING_LEVELS.map((lvl) => (
                    <option key={lvl.id} value={lvl.id}>
                      {lvl.name}
                    </option>
                  ))}
                </select>
                <input
                  type="text"
                  value={lessonTitle}
                  onChange={(e) => setLessonTitle(e.target.value)}
                  placeholder="Tiêu đề bài học..."
                  className="sm:col-span-2 rounded-xl border border-slate-200 px-3 py-2 text-sm"
                />
              </div>

              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">
                  Mục tiêu bài học (mỗi dòng 1 mục tiêu)
                </label>
                <textarea
                  rows={2}
                  value={objectivesText}
                  onChange={(e) => setObjectivesText(e.target.value)}
                  placeholder="Ví dụ: Nắm vững tính chất chia hết..."
                  className="w-full rounded-xl border border-slate-200 px-3 py-2 text-xs"
                />
              </div>

              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">
                  Kiến thức trọng tâm (dùng $...$ cho công thức Toán)
                </label>
                <textarea
                  rows={3}
                  value={coreKnowledge}
                  onChange={(e) => setCoreKnowledge(e.target.value)}
                  placeholder="Ví dụ: Với mọi $a, b \in \mathbb{Z}$, nếu $a \vdots m$..."
                  className="w-full rounded-xl border border-slate-200 px-3 py-2 text-xs font-mono"
                />
                {coreKnowledge && (
                  <div className="mt-2 rounded-xl bg-brand-green-light/50 border border-green-200 p-3 text-xs whitespace-pre-line">
                    <span className="font-bold text-brand-green block mb-1">Xem trước KaTeX:</span>
                    <MathRenderer content={coreKnowledge} />
                  </div>
                )}
              </div>

              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">
                  Phương pháp giải
                </label>
                <textarea
                  rows={2}
                  value={solvingMethods}
                  onChange={(e) => setSolvingMethods(e.target.value)}
                  placeholder="Hướng dẫn từng bước..."
                  className="w-full rounded-xl border border-slate-200 px-3 py-2 text-xs"
                />
              </div>

              <button
                type="submit"
                className="inline-flex items-center gap-2 rounded-xl bg-brand-green px-4 py-2.5 text-xs sm:text-sm font-bold text-white hover:bg-brand-green-dark cursor-pointer"
              >
                <Plus className="h-4 w-4" />
                <span>Lưu bài học</span>
              </button>
            </form>
          )}
        </div>
      </div>
    </div>
  )
}
