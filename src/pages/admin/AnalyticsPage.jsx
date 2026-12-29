import { useEffect, useState } from 'react'
import { BarChart3 } from 'lucide-react'
import { fetchStudentAnalytics } from '../../services/adminService'

/**
 * Trang Thống kê tiến độ & kết quả học tập của từng học sinh.
 */
export default function AnalyticsPage() {
  const [rows, setRows] = useState([])
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    let active = true
    fetchStudentAnalytics()
      .then((data) => {
        if (active) setRows(data)
      })
      .catch((err) => console.error('Lỗi tải thống kê:', err))
      .finally(() => {
        if (active) setLoading(false)
      })

    return () => {
      active = false
    }
  }, [])

  return (
    <div className="space-y-6">
      <div className="flex items-center gap-2.5">
        <BarChart3 className="h-6 w-6 text-brand-green" />
        <div>
          <h1 className="font-display text-2xl font-extrabold text-slate-900">
            Thống kê tiến độ học sinh
          </h1>
          <p className="text-sm text-slate-600">
            Theo dõi số bài đã hoàn thành, số lượt làm bài và điểm trung bình thi thử của từng em.
          </p>
        </div>
      </div>

      <div className="rounded-2xl border border-slate-200 bg-white shadow-xs overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left text-sm">
            <thead className="bg-slate-50 border-b border-slate-200 text-xs font-bold text-slate-600 uppercase">
              <tr>
                <th className="px-4 py-3">Học sinh</th>
                <th className="px-4 py-3">Lớp</th>
                <th className="px-4 py-3">Bài đã học</th>
                <th className="px-4 py-3">Lượt luyện & thi</th>
                <th className="px-4 py-3">Điểm TB thi thử</th>
                <th className="px-4 py-3">Hoạt động gần nhất</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100">
              {loading ? (
                <tr>
                  <td colSpan={6} className="px-4 py-6 text-center text-slate-500">
                    Đang tổng hợp số liệu...
                  </td>
                </tr>
              ) : rows.length === 0 ? (
                <tr>
                  <td colSpan={6} className="px-4 py-6 text-center text-slate-500">
                    Chưa có dữ liệu học sinh.
                  </td>
                </tr>
              ) : (
                rows.map((r) => (
                  <tr key={r.id} className="hover:bg-slate-50/70">
                    <td className="px-4 py-3">
                      <p className="font-semibold text-slate-900">{r.full_name}</p>
                      <p className="text-xs text-slate-500">{r.username}</p>
                    </td>
                    <td className="px-4 py-3 text-slate-700">{r.class_name || '—'}</td>
                    <td className="px-4 py-3 font-bold text-brand-green">{r.completedLessons}</td>
                    <td className="px-4 py-3 font-semibold text-slate-700">{r.totalAttempts}</td>
                    <td className="px-4 py-3 font-bold text-slate-900">
                      {r.avgExamScore ?? '—'}
                    </td>
                    <td className="px-4 py-3 text-xs text-slate-500">
                      {r.lastActivity
                        ? new Date(r.lastActivity).toLocaleString('vi-VN')
                        : 'Chưa làm bài'}
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  )
}
