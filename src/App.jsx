import { BrowserRouter, Navigate, Route, Routes } from 'react-router-dom'
import AdminLayout from './components/layout/AdminLayout'
import StudentLayout from './components/layout/StudentLayout'
import { AuthProvider } from './contexts/AuthContext'
import AdminDashboardPage from './pages/admin/AdminDashboardPage'
import AnalyticsPage from './pages/admin/AnalyticsPage'
import ManageAssignmentsPage from './pages/admin/ManageAssignmentsPage'
import ManageCurriculumPage from './pages/admin/ManageCurriculumPage'
import ManageExamsPage from './pages/admin/ManageExamsPage'
import ManageStudentsPage from './pages/admin/ManageStudentsPage'
import LoginPage from './pages/auth/LoginPage'
import ExamResultPage from './pages/student/ExamResultPage'
import ExamRoomPage from './pages/student/ExamRoomPage'
import ExamsPage from './pages/student/ExamsPage'
import HistoryPage from './pages/student/HistoryPage'
import HomePage from './pages/student/HomePage'
import LessonPage from './pages/student/LessonPage'
import TopicsPage from './pages/student/TopicsPage'
import ProtectedRoute from './routes/ProtectedRoute'

export default function App() {
  return (
    <AuthProvider>
      <BrowserRouter>
        <Routes>
          <Route path="/login" element={<LoginPage />} />

          {/* Khu vực yêu cầu đăng nhập (Học sinh & Giáo viên) */}
          <Route element={<ProtectedRoute allowedRoles={['student', 'admin']} />}>
            <Route element={<StudentLayout />}>
              <Route path="/" element={<HomePage />} />
              <Route path="/topics" element={<TopicsPage />} />
              <Route path="/topics/:topicId" element={<LessonPage />} />
              <Route path="/exams" element={<ExamsPage />} />
              <Route path="/exams/:examId/take" element={<ExamRoomPage />} />
              <Route path="/exams/result/:attemptId" element={<ExamResultPage />} />
              <Route path="/history" element={<HistoryPage />} />
            </Route>
          </Route>

          {/* Khu vực dành riêng cho Giáo viên (Admin) */}
          <Route element={<ProtectedRoute allowedRoles={['admin']} />}>
            <Route element={<AdminLayout />}>
              <Route path="/admin" element={<AdminDashboardPage />} />
              <Route path="/admin/students" element={<ManageStudentsPage />} />
              <Route path="/admin/curriculum" element={<ManageCurriculumPage />} />
              <Route path="/admin/exams" element={<ManageExamsPage />} />
              <Route path="/admin/assignments" element={<ManageAssignmentsPage />} />
              <Route path="/admin/analytics" element={<AnalyticsPage />} />
            </Route>
          </Route>

          <Route path="*" element={<Navigate to="/" replace />} />
        </Routes>
      </BrowserRouter>
    </AuthProvider>
  )
}
