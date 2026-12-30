import { supabase } from '../lib/supabaseClient'

// ==================== QUẢN LÝ HỌC SINH ====================

export async function fetchStudents() {
  const { data, error } = await supabase
    .from('profiles')
    .select('id, username, full_name, class_name, grade_id, is_active, created_at')
    .eq('role', 'student')
    .order('created_at', { ascending: false })

  if (error) throw error
  return data || []
}

export async function invokeManageStudent(payload) {
  const { data, error } = await supabase.functions.invoke('manage-student', {
    body: payload,
  })
  if (error) {
    let detailedMsg = error.message
    try {
      if (error.context && typeof error.context.json === 'function') {
        const body = await error.context.json()
        if (body?.error || body?.message) {
          detailedMsg = body.error || body.message
        }
      }
    } catch {
      // Bỏ qua nếu response không phải JSON
    }
    throw new Error(
      detailedMsg ||
        'Không thể gọi Edge Function manage-student. Hãy kiểm tra lại Supabase Edge Function.'
    )
  }
  if (data?.error) {
    throw new Error(data.error)
  }
  return data
}

// ==================== THỐNG KÊ & TỔNG QUAN ====================

export async function fetchAdminOverview() {
  const [{ count: studentCount }, { count: topicCount }, { count: questionCount }, { count: examCount }] =
    await Promise.all([
      supabase.from('profiles').select('*', { count: 'exact', head: true }).eq('role', 'student'),
      supabase.from('topics').select('*', { count: 'exact', head: true }),
      supabase.from('questions').select('*', { count: 'exact', head: true }),
      supabase.from('exams').select('*', { count: 'exact', head: true }),
    ])

  return {
    studentCount: studentCount || 0,
    topicCount: topicCount || 0,
    questionCount: questionCount || 0,
    examCount: examCount || 0,
  }
}

export async function fetchStudentAnalytics() {
  const [{ data: students, error: sErr }, { data: progressRows }, { data: attempts }] =
    await Promise.all([
      supabase
        .from('profiles')
        .select('id, username, full_name, class_name, is_active')
        .eq('role', 'student')
        .order('full_name', { ascending: true }),
      supabase.from('lesson_progress').select('student_id, status').eq('status', 'completed'),
      supabase
        .from('attempts')
        .select('id, student_id, mode, score, max_score, submitted_at')
        .in('status', ['submitted', 'graded'])
        .order('submitted_at', { ascending: false }),
    ])

  if (sErr) throw sErr

  return (students || []).map((st) => {
    const completedLessons = (progressRows || []).filter((p) => p.student_id === st.id).length
    const stAttempts = (attempts || []).filter((a) => a.student_id === st.id)
    const examAttempts = stAttempts.filter((a) => a.mode === 'exam')
    const avgExamScore =
      examAttempts.length > 0
        ? (
            examAttempts.reduce(
              (sum, a) => sum + (a.max_score > 0 ? (Number(a.score) / Number(a.max_score)) * 10 : 0),
              0
            ) / examAttempts.length
          ).toFixed(1)
        : null

    return {
      ...st,
      completedLessons,
      totalAttempts: stAttempts.length,
      avgExamScore,
      lastActivity: stAttempts[0]?.submitted_at || null,
    }
  })
}

// ==================== CHUYÊN ĐỀ & BÀI HỌC ====================

export async function fetchTopicsByGradeAdmin(gradeId) {
  const { data, error } = await supabase
    .from('topics')
    .select('id, grade_id, order_index, title, description, is_published')
    .eq('grade_id', gradeId)
    .order('order_index', { ascending: true })

  if (error) throw error
  return data || []
}

export async function createTopic(payload) {
  const { data, error } = await supabase.from('topics').insert(payload).select().single()
  if (error) throw error
  return data
}

export async function deleteTopic(topicId) {
  const { error } = await supabase.from('topics').delete().eq('id', topicId)
  if (error) throw error
}

export async function fetchLessonsAdmin(topicId) {
  const { data, error } = await supabase
    .from('lessons')
    .select('*')
    .eq('topic_id', topicId)
    .order('level', { ascending: true })
    .order('order_index', { ascending: true })

  if (error) throw error
  return data || []
}

export async function createLesson(payload) {
  const { data, error } = await supabase.from('lessons').insert(payload).select().single()
  if (error) throw error
  return data
}

export async function deleteLesson(lessonId) {
  const { error } = await supabase.from('lessons').delete().eq('id', lessonId)
  if (error) throw error
}

// ==================== NGÂN HÀNG CÂU HỎI & ĐỀ THI ====================

export async function fetchAllQuestionsAdmin() {
  const { data, error } = await supabase
    .from('questions')
    .select('id, topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice, topic:topics(title)')
    .order('created_at', { ascending: false })

  if (error) throw error
  return data || []
}

export async function createQuestion(payload) {
  const { data, error } = await supabase.from('questions').insert(payload).select().single()
  if (error) throw error
  return data
}

export async function deleteQuestion(questionId) {
  const { error } = await supabase.from('questions').delete().eq('id', questionId)
  if (error) throw error
}

export async function fetchAllExamsAdmin() {
  const { data, error } = await supabase
    .from('exams')
    .select('id, grade_id, title, description, duration_minutes, total_points, is_published, created_at')
    .order('created_at', { ascending: false })

  if (error) throw error
  return data || []
}

export async function createExamWithQuestions({ examPayload, questionIds }) {
  const { data: exam, error: examErr } = await supabase
    .from('exams')
    .insert(examPayload)
    .select()
    .single()

  if (examErr) throw examErr

  if (questionIds.length > 0) {
    const perQPoints = Number((Number(examPayload.total_points || 10) / questionIds.length).toFixed(2))
    const rows = questionIds.map((qId, idx) => ({
      exam_id: exam.id,
      question_id: qId,
      order_index: idx + 1,
      points: perQPoints,
    }))
    const { error: eqErr } = await supabase.from('exam_questions').insert(rows)
    if (eqErr) throw eqErr
  }

  return exam
}

export async function toggleExamPublish(examId, isPublished) {
  const { error } = await supabase
    .from('exams')
    .update({ is_published: isPublished })
    .eq('id', examId)
  if (error) throw error
}

export async function deleteExam(examId) {
  const { error } = await supabase.from('exams').delete().eq('id', examId)
  if (error) throw error
}

// ==================== GIAO BÀI TẬP ====================

export async function fetchAllAssignmentsAdmin() {
  const { data, error } = await supabase
    .from('assignments')
    .select(
      `
      id,
      title,
      description,
      due_date,
      created_at,
      topic:topics(title),
      targets:assignment_targets(student_id)
    `
    )
    .order('created_at', { ascending: false })

  if (error) throw error
  return data || []
}

export async function createAssignmentWithTargets({ assignmentPayload, studentIds }) {
  const { data: assignment, error: aErr } = await supabase
    .from('assignments')
    .insert(assignmentPayload)
    .select()
    .single()

  if (aErr) throw aErr

  if (studentIds.length > 0) {
    const { error: tErr } = await supabase.from('assignment_targets').insert(
      studentIds.map((sid) => ({
        assignment_id: assignment.id,
        student_id: sid,
      }))
    )
    if (tErr) throw tErr
  }

  return assignment
}

export async function deleteAssignment(assignmentId) {
  const { error } = await supabase.from('assignments').delete().eq('id', assignmentId)
  if (error) throw error
}
