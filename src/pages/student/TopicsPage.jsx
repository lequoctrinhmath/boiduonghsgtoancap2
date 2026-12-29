import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { BookOpen, ChevronRight, Search } from 'lucide-react'
import { useAuth } from '../../hooks/useAuth'
import { fetchGrades, fetchTopicsWithProgress } from '../../services/studentService'
import { LEARNING_LEVELS } from '../../utils/constants'

/**
 * Trang Danh sách chuyên đề theo khối lớp Cấp 2 (mặc định Lớp 7).
 */
export default function TopicsPage() {
  const { user } = useAuth()
  const [grades, setGrades] = useState([])
  const [selectedGradeId, setSelectedGradeId] = useState(null)
  const [topics, setTopics] = useState([])
  const [query, setQuery] = useState('')
  const [loadedGradeId, setLoadedGradeId] = useState(null)

  useEffect(() => {
    let active = true
    fetchGrades()
      .then((list) => {
        if (!active) return
        setGrades(list)
        const defaultGrade = list.find((g) => g.is_active) || list[0]
        if (defaultGrade) setSelectedGradeId(defaultGrade.id)
      })
      .catch((err) => console.error('Lỗi tải khối lớp:', err))
    return () => {
      active = false
    }
  }, [])

  useEffect(() => {
    if (!selectedGradeId || !user) return
    let active = true

    fetchTopicsWithProgress(selectedGradeId, user.id)
      .then((data) => {
        if (active) {
          setTopics(data)
          setLoadedGradeId(selectedGradeId)
        }
      })
      .catch((err) => {
        console.error('Lỗi tải chuyên đề:', err)
        if (active) setLoadedGradeId(selectedGradeId)
      })

    return () => {
      active = false
    }
  }, [selectedGradeId, user])

  const loading = !selectedGradeId || loadedGradeId !== selectedGradeId

  const filteredTopics = topics.filter(
    (topic) =>
      topic.title.toLowerCase().includes(query.toLowerCase()) ||
      (topic.description || '').toLowerCase().includes(query.toLowerCase())
  )

  return (
    <div className="space-y-6">
      <div className="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
        <div>
          <h1 className="font-display text-2xl font-extrabold text-slate-900">
            Chuyên đề bồi dưỡng HSG Toán Cấp 2
          </h1>
          <p className="mt-1 text-sm text-slate-600">
            Mỗi chuyên đề gồm 4 mức độ từ Củng cố kiến thức đến Thử thách Olympic.
          </p>
        </div>

        <div className="relative w-full sm:w-72">
          <Search className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" />
          <input
            type="text"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Tìm chuyên đề..."
            className="w-full rounded-xl border border-slate-200 bg-white py-2.5 pl-9 pr-4 text-sm text-slate-900 placeholder:text-slate-400 focus:border-brand-green focus:outline-none focus:ring-2 focus:ring-brand-green/20"
          />
        </div>
      </div>

      {/* Bộ chọn khối lớp (6, 7, 8, 9) */}
      {grades.length > 0 && (
        <div className="flex flex-wrap items-center gap-2">
          {grades.map((g) => {
            const isSelected = g.id === selectedGradeId
            return (
              <button
                key={g.id}
                type="button"
                onClick={() => setSelectedGradeId(g.id)}
                className={`rounded-xl border px-4 py-2 text-xs sm:text-sm font-bold transition-colors cursor-pointer ${
                  isSelected
                    ? 'border-brand-green bg-brand-green text-white shadow-xs'
                    : 'border-slate-200 bg-white text-slate-700 hover:bg-slate-50'
                }`}
              >
                Lớp {g.level} {!g.is_active && '(Chuẩn bị)'}
              </button>
            )
          })}
        </div>
      )}

      {/* Chú thích 4 mức độ */}
      <div className="flex flex-wrap items-center gap-2 rounded-xl border border-slate-200 bg-white p-3.5">
        <span className="text-xs font-bold text-slate-700 mr-1">Cấu trúc 4 mức độ:</span>
        {LEARNING_LEVELS.map((lvl) => (
          <span
            key={lvl.id}
            className={`inline-flex items-center rounded-full border px-2.5 py-0.5 text-xs font-semibold ${lvl.badgeClass}`}
          >
            {lvl.name}
          </span>
        ))}
      </div>

      {/* Danh sách chuyên đề */}
      {loading ? (
        <p className="text-sm text-slate-500">Đang tải danh sách chuyên đề...</p>
      ) : filteredTopics.length === 0 ? (
        <div className="rounded-2xl border border-dashed border-slate-200 bg-white p-8 text-center text-sm text-slate-500">
          Chưa có chuyên đề nào cho khối lớp này (hoặc không khớp từ khóa tìm kiếm).
        </div>
      ) : (
        <div className="grid grid-cols-1 gap-4 md:grid-cols-2">
          {filteredTopics.map((topic) => (
            <Link
              key={topic.id}
              to={`/topics/${topic.id}`}
              className="group flex items-start justify-between gap-4 rounded-2xl border border-slate-200 bg-white p-5 shadow-xs transition-all hover:border-brand-green/50 hover:shadow-md"
            >
              <div className="space-y-2 flex-1">
                <div className="flex items-center gap-2.5">
                  <span className="inline-flex h-8 w-8 shrink-0 items-center justify-center rounded-lg bg-brand-green text-xs font-extrabold text-white">
                    {String(topic.order_index).padStart(2, '0')}
                  </span>
                  <h2 className="font-display text-base font-bold text-slate-900 group-hover:text-brand-green transition-colors">
                    {topic.title}
                  </h2>
                </div>

                <p className="text-xs leading-relaxed text-slate-600">
                  {topic.description}
                </p>

                <div className="flex items-center gap-4 pt-1 text-xs text-slate-500">
                  <span className="inline-flex items-center gap-1">
                    <BookOpen className="h-3.5 w-3.5 text-brand-green" />
                    {topic.lessonCount} bài học
                  </span>
                  <span className="font-semibold text-brand-green">
                    Tiến độ: {topic.progress}%
                  </span>
                </div>
              </div>

              <ChevronRight className="h-5 w-5 text-slate-400 group-hover:text-brand-green shrink-0 mt-1" />
            </Link>
          ))}
        </div>
      )}
    </div>
  )
}
