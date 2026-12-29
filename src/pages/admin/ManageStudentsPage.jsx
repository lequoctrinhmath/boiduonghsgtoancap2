import { useEffect, useState } from 'react'
import { AlertCircle, KeyRound, Lock, Plus, Trash2, Unlock, UserPlus, Users } from 'lucide-react'
import { fetchGrades } from '../../services/studentService'
import { fetchStudents, invokeManageStudent } from '../../services/adminService'

/**
 * Trang Quản lý tài khoản Học sinh (Tạo, cấp mật khẩu, khóa/mở khóa, xóa).
 * Sử dụng Supabase Edge Function `manage-student`.
 */
export default function ManageStudentsPage() {
  const [students, setStudents] = useState([])
  const [grades, setGrades] = useState([])
  const [loading, setLoading] = useState(true)
  const [errorMsg, setErrorMsg] = useState('')
  const [successMsg, setSuccessMsg] = useState('')

  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [fullName, setFullName] = useState('')
  const [className, setClassName] = useState('7A')
  const [gradeId, setGradeId] = useState('')
  const [submitting, setSubmitting] = useState(false)

  const loadData = async () => {
    try {
      const [stList, gradeList] = await Promise.all([fetchStudents(), fetchGrades()])
      setStudents(stList)
      setGrades(gradeList)
      const g7 = gradeList.find((g) => g.level === 7) || gradeList[0]
      if (g7) setGradeId(String(g7.id))
    } catch (err) {
      setErrorMsg(err.message)
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    let active = true
    Promise.all([fetchStudents(), fetchGrades()])
      .then(([stList, gradeList]) => {
        if (!active) return
        setStudents(stList)
        setGrades(gradeList)
        const g7 = gradeList.find((g) => g.level === 7) || gradeList[0]
        if (g7) setGradeId(String(g7.id))
      })
      .catch((err) => {
        if (active) setErrorMsg(err.message)
      })
      .finally(() => {
        if (active) setLoading(false)
      })
    return () => {
      active = false
    }
  }, [])

  const handleCreateStudent = async (e) => {
    e.preventDefault()
    setErrorMsg('')
    setSuccessMsg('')

    if (!username.trim() || !password || !fullName.trim()) {
      setErrorMsg('Vui lòng nhập đầy đủ Tên đăng nhập, Mật khẩu và Họ tên học sinh.')
      return
    }

    setSubmitting(true)
    try {
      await invokeManageStudent({
        action: 'create',
        username: username.trim().toLowerCase(),
        password,
        full_name: fullName.trim(),
        class_name: className.trim(),
        grade_id: gradeId ? Number(gradeId) : null,
      })
      setSuccessMsg(`Đã tạo tài khoản "${username.trim().toLowerCase()}" thành công!`)
      setUsername('')
      setPassword('')
      setFullName('')
      await loadData()
    } catch (err) {
      setErrorMsg(err.message)
    } finally {
      setSubmitting(false)
    }
  }

  const handleResetPassword = async (student) => {
    const newPassword = window.prompt(
      `Nhập mật khẩu mới cho học sinh ${student.full_name} (${student.username}):`
    )
    if (!newPassword) return
    setErrorMsg('')
    setSuccessMsg('')

    try {
      await invokeManageStudent({
        action: 'update',
        student_id: student.id,
        new_password: newPassword,
      })
      setSuccessMsg(`Đã đổi mật khẩu cho ${student.full_name}.`)
    } catch (err) {
      setErrorMsg(err.message)
    }
  }

  const handleToggleActive = async (student) => {
    setErrorMsg('')
    setSuccessMsg('')
    try {
      await invokeManageStudent({
        action: 'update',
        student_id: student.id,
        is_active: !student.is_active,
      })
      await loadData()
    } catch (err) {
      setErrorMsg(err.message)
    }
  }

  const handleDeleteStudent = async (student) => {
    if (!window.confirm(`Bạn chắc chắn muốn xóa tài khoản "${student.full_name}"?`)) return
    setErrorMsg('')
    setSuccessMsg('')
    try {
      await invokeManageStudent({
        action: 'delete',
        student_id: student.id,
      })
      setSuccessMsg(`Đã xóa tài khoản ${student.full_name}.`)
      await loadData()
    } catch (err) {
      setErrorMsg(err.message)
    }
  }

  return (
    <div className="space-y-6">
      <div className="flex items-center gap-2.5">
        <Users className="h-6 w-6 text-brand-green" />
        <div>
          <h1 className="font-display text-2xl font-extrabold text-slate-900">
            Quản lý tài khoản Học sinh
          </h1>
          <p className="text-sm text-slate-600">
            Cấp tên đăng nhập, mật khẩu và quản lý quyền truy cập cho từng học sinh.
          </p>
        </div>
      </div>

      {errorMsg && (
        <div className="flex items-start gap-2 rounded-xl border border-red-200 bg-red-50 p-3.5 text-xs sm:text-sm text-brand-red">
          <AlertCircle className="h-4 w-4 shrink-0 mt-0.5" />
          <span>{errorMsg}</span>
        </div>
      )}

      {successMsg && (
        <div className="rounded-xl border border-green-200 bg-brand-green-light p-3.5 text-xs sm:text-sm font-semibold text-brand-green">
          {successMsg}
        </div>
      )}

      {/* Form cấp tài khoản học sinh mới */}
      <form
        onSubmit={handleCreateStudent}
        className="rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-xs space-y-4"
      >
        <div className="flex items-center gap-2">
          <UserPlus className="h-5 w-5 text-brand-green" />
          <h2 className="font-display text-base font-bold text-slate-900">
            Cấp tài khoản học sinh mới
          </h2>
        </div>

        <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-5">
          <div>
            <label className="block text-xs font-bold text-slate-700 mb-1">
              Tên đăng nhập *
            </label>
            <input
              type="text"
              value={username}
              onChange={(e) => setUsername(e.target.value)}
              placeholder="vd: hs_minhan7a"
              className="w-full rounded-xl border border-slate-200 px-3 py-2 text-sm focus:border-brand-green focus:outline-none"
            />
          </div>
          <div>
            <label className="block text-xs font-bold text-slate-700 mb-1">
              Mật khẩu *
            </label>
            <input
              type="text"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              placeholder="Tối thiểu 6 ký tự"
              className="w-full rounded-xl border border-slate-200 px-3 py-2 text-sm focus:border-brand-green focus:outline-none"
            />
          </div>
          <div>
            <label className="block text-xs font-bold text-slate-700 mb-1">
              Họ và tên *
            </label>
            <input
              type="text"
              value={fullName}
              onChange={(e) => setFullName(e.target.value)}
              placeholder="Nguyễn Minh An"
              className="w-full rounded-xl border border-slate-200 px-3 py-2 text-sm focus:border-brand-green focus:outline-none"
            />
          </div>
          <div>
            <label className="block text-xs font-bold text-slate-700 mb-1">Lớp</label>
            <input
              type="text"
              value={className}
              onChange={(e) => setClassName(e.target.value)}
              placeholder="7A"
              className="w-full rounded-xl border border-slate-200 px-3 py-2 text-sm focus:border-brand-green focus:outline-none"
            />
          </div>
          <div>
            <label className="block text-xs font-bold text-slate-700 mb-1">Khối</label>
            <select
              value={gradeId}
              onChange={(e) => setGradeId(e.target.value)}
              className="w-full rounded-xl border border-slate-200 bg-white px-3 py-2 text-sm focus:border-brand-green focus:outline-none"
            >
              {grades.map((g) => (
                <option key={g.id} value={g.id}>
                  Lớp {g.level}
                </option>
              ))}
            </select>
          </div>
        </div>

        <button
          type="submit"
          disabled={submitting}
          className="inline-flex items-center gap-2 rounded-xl bg-brand-green px-4 py-2.5 text-xs sm:text-sm font-bold text-white hover:bg-brand-green-dark disabled:opacity-50 cursor-pointer"
        >
          <Plus className="h-4 w-4" />
          <span>{submitting ? 'Đang tạo tài khoản...' : 'Tạo tài khoản học sinh'}</span>
        </button>
      </form>

      {/* Danh sách học sinh */}
      <div className="rounded-2xl border border-slate-200 bg-white shadow-xs overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left text-sm">
            <thead className="bg-slate-50 border-b border-slate-200 text-xs font-bold text-slate-600 uppercase">
              <tr>
                <th className="px-4 py-3">Họ và tên</th>
                <th className="px-4 py-3">Tên đăng nhập</th>
                <th className="px-4 py-3">Lớp</th>
                <th className="px-4 py-3">Trạng thái</th>
                <th className="px-4 py-3 text-right">Thao tác</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100">
              {loading ? (
                <tr>
                  <td colSpan={5} className="px-4 py-6 text-center text-slate-500">
                    Đang tải danh sách...
                  </td>
                </tr>
              ) : students.length === 0 ? (
                <tr>
                  <td colSpan={5} className="px-4 py-6 text-center text-slate-500">
                    Chưa có tài khoản học sinh nào.
                  </td>
                </tr>
              ) : (
                students.map((st) => (
                  <tr key={st.id} className="hover:bg-slate-50/70">
                    <td className="px-4 py-3 font-semibold text-slate-900">{st.full_name}</td>
                    <td className="px-4 py-3 font-mono text-xs text-slate-700">{st.username}</td>
                    <td className="px-4 py-3 text-slate-600">{st.class_name || '—'}</td>
                    <td className="px-4 py-3">
                      <span
                        className={`inline-flex rounded-full px-2.5 py-0.5 text-xs font-bold ${
                          st.is_active
                            ? 'bg-brand-green-light text-brand-green'
                            : 'bg-red-50 text-brand-red'
                        }`}
                      >
                        {st.is_active ? 'Đang hoạt động' : 'Đã khóa'}
                      </span>
                    </td>
                    <td className="px-4 py-3 text-right space-x-1.5 whitespace-nowrap">
                      <button
                        type="button"
                        onClick={() => handleResetPassword(st)}
                        title="Đổi mật khẩu"
                        className="inline-flex items-center gap-1 rounded-lg border border-slate-200 px-2.5 py-1 text-xs font-semibold text-slate-700 hover:bg-slate-100 cursor-pointer"
                      >
                        <KeyRound className="h-3.5 w-3.5" />
                        <span>Đổi MK</span>
                      </button>
                      <button
                        type="button"
                        onClick={() => handleToggleActive(st)}
                        className="inline-flex items-center gap-1 rounded-lg border border-slate-200 px-2.5 py-1 text-xs font-semibold text-slate-700 hover:bg-slate-100 cursor-pointer"
                      >
                        {st.is_active ? (
                          <>
                            <Lock className="h-3.5 w-3.5 text-amber-600" />
                            <span>Khóa</span>
                          </>
                        ) : (
                          <>
                            <Unlock className="h-3.5 w-3.5 text-brand-green" />
                            <span>Mở</span>
                          </>
                        )}
                      </button>
                      <button
                        type="button"
                        onClick={() => handleDeleteStudent(st)}
                        title="Xóa tài khoản"
                        className="inline-flex items-center gap-1 rounded-lg border border-red-200 bg-red-50 px-2.5 py-1 text-xs font-semibold text-brand-red hover:bg-red-100 cursor-pointer"
                      >
                        <Trash2 className="h-3.5 w-3.5" />
                      </button>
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
