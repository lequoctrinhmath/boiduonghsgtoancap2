import { supabase } from '../lib/supabaseClient'

/**
 * Lấy danh sách khối lớp (6, 7, 8, 9).
 */
export async function fetchGrades() {
  const { data, error } = await supabase
    .from('grades')
    .select('id, level, name, is_active')
    .order('level', { ascending: true })

  if (error) throw error
  return data || []
}

/**
 * Lấy danh sách chuyên đề theo khối lớp kèm số bài học và tiến độ của học sinh.
 */
export async function fetchTopicsWithProgress(gradeId, userId) {
  let topicsQuery = supabase
    .from('topics')
    .select('id, grade_id, order_index, title, description, is_published')
    .order('order_index', { ascending: true })

  if (gradeId) {
    topicsQuery = topicsQuery.eq('grade_id', gradeId)
  }

  const { data: topics, error: topicsErr } = await topicsQuery
  if (topicsErr) throw topicsErr
  if (!topics?.length) return []

  const topicIds = topics.map((t) => t.id)

  const { data: lessons, error: lessonsErr } = await supabase
    .from('lessons')
    .select('id, topic_id')
    .in('topic_id', topicIds)
    .eq('is_published', true)

  if (lessonsErr) throw lessonsErr

  let completedLessonIds = new Set()
  if (userId && lessons?.length) {
    const lessonIds = lessons.map((l) => l.id)
    const { data: progressRows } = await supabase
      .from('lesson_progress')
      .select('lesson_id, status')
      .eq('student_id', userId)
      .in('lesson_id', lessonIds)
      .eq('status', 'completed')

    completedLessonIds = new Set((progressRows || []).map((p) => p.lesson_id))
  }

  return topics.map((topic) => {
    const topicLessons = (lessons || []).filter((l) => l.topic_id === topic.id)
    const completedCount = topicLessons.filter((l) => completedLessonIds.has(l.id)).length
    const progress =
      topicLessons.length > 0 ? Math.round((completedCount / topicLessons.length) * 100) : 0

    return {
      ...topic,
      lessonCount: topicLessons.length,
      completedCount,
      progress,
    }
  })
}

/**
 * Lấy thông tin chi tiết một chuyên đề và danh sách bài học 4 mức độ.
 */
export async function fetchTopicAndLessons(topicId, userId) {
  const { data: topic, error: topicErr } = await supabase
    .from('topics')
    .select('id, grade_id, order_index, title, description')
    .eq('id', topicId)
    .single()

  if (topicErr) throw topicErr

  const { data: lessons, error: lessonsErr } = await supabase
    .from('lessons')
    .select(
      'id, topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples'
    )
    .eq('topic_id', topicId)
    .eq('is_published', true)
    .order('level', { ascending: true })
    .order('order_index', { ascending: true })

  if (lessonsErr) throw lessonsErr

  let progressMap = {}
  if (userId && lessons?.length) {
    const { data: progressRows } = await supabase
      .from('lesson_progress')
      .select('lesson_id, status')
      .eq('student_id', userId)
      .in(
        'lesson_id',
        lessons.map((l) => l.id)
      )

    for (const row of progressRows || []) {
      progressMap[row.lesson_id] = row.status
    }
  }

  return { topic, lessons: lessons || [], progressMap }
}

/**
 * Cập nhật trạng thái học bài (in_progress / completed) của học sinh.
 */
export async function upsertLessonProgress(userId, lessonId, status) {
  const { error } = await supabase.from('lesson_progress').upsert(
    {
      student_id: userId,
      lesson_id: lessonId,
      status,
      last_accessed_at: new Date().toISOString(),
    },
    { onConflict: 'student_id,lesson_id' }
  )
  if (error) throw error
}

/**
 * Lấy câu hỏi luyện tập thuộc một bài học.
 */
export async function fetchPracticeQuestions(lessonId) {
  const { data, error } = await supabase
    .from('questions')
    .select('id, level, type, content_latex, options, correct_answer, solution_latex, points')
    .eq('lesson_id', lessonId)
    .eq('is_practice', true)
    .order('created_at', { ascending: true })

  if (error) throw error
  return data || []
}

/**
 * Lấy danh sách bài tập được giáo viên giao cho học sinh.
 */
export async function fetchStudentAssignments(userId) {
  const { data: targets, error: targetsErr } = await supabase
    .from('assignment_targets')
    .select(
      `
      id,
      assignment:assignments (
        id,
        title,
        description,
        topic_id,
        lesson_id,
        due_date
      )
    `
    )
    .eq('student_id', userId)

  if (targetsErr) throw targetsErr
  return (targets || []).map((t) => t.assignment).filter(Boolean)
}

/**
 * Lấy thống kê tổng quan cho Trang chủ học sinh.
 */
export async function fetchStudentDashboardStats(userId) {
  const [{ data: progressRows }, { data: attempts }] = await Promise.all([
    supabase
      .from('lesson_progress')
      .select('id, status')
      .eq('student_id', userId)
      .eq('status', 'completed'),
    supabase
      .from('attempts')
      .select('id, mode, score, max_score, status, submitted_at')
      .eq('student_id', userId)
      .in('status', ['submitted', 'graded'])
      .order('submitted_at', { ascending: false }),
  ])

  const completedLessons = progressRows?.length || 0
  const examAttempts = (attempts || []).filter((a) => a.mode === 'exam')
  const avgScore =
    examAttempts.length > 0
      ? (
          examAttempts.reduce(
            (sum, a) => sum + (a.max_score > 0 ? (Number(a.score) / Number(a.max_score)) * 10 : 0),
            0
          ) / examAttempts.length
        ).toFixed(1)
      : null

  return {
    completedLessons,
    totalAttempts: attempts?.length || 0,
    avgScore,
    recentAttempts: (attempts || []).slice(0, 3),
  }
}

/**
 * Lấy danh sách đề thi thử đã phát hành.
 */
export async function fetchPublishedExams() {
  const { data, error } = await supabase
    .from('exams')
    .select('id, grade_id, title, description, duration_minutes, total_points, created_at')
    .eq('is_published', true)
    .order('created_at', { ascending: false })

  if (error) throw error
  return data || []
}

/**
 * Lấy chi tiết đề thi thử và danh sách câu hỏi theo thứ tự.
 */
export async function fetchExamWithQuestions(examId) {
  const { data: exam, error: examErr } = await supabase
    .from('exams')
    .select('id, title, description, duration_minutes, total_points')
    .eq('id', examId)
    .single()

  if (examErr) throw examErr

  const { data: items, error: itemsErr } = await supabase
    .from('exam_questions')
    .select(
      `
      order_index,
      points,
      question:questions (
        id,
        level,
        type,
        content_latex,
        options,
        correct_answer,
        solution_latex
      )
    `
    )
    .eq('exam_id', examId)
    .order('order_index', { ascending: true })

  if (itemsErr) throw itemsErr

  const questions = (items || [])
    .filter((i) => i.question)
    .map((i) => ({
      ...i.question,
      order_index: i.order_index,
      points: Number(i.points),
    }))

  return { exam, questions }
}

/**
 * Lưu bài làm (luyện tập hoặc thi thử), chấm tự động các câu trắc nghiệm / điền đáp số.
 */
export async function submitAttemptWithAnswers({
  studentId,
  mode,
  examId = null,
  lessonId = null,
  assignmentId = null,
  questions,
  answersMap,
  startedAt,
}) {
  let totalScore = 0
  let maxScore = 0

  const gradedItems = questions.map((q) => {
    const pts = Number(q.points || 1)
    maxScore += pts
    const rawStudentAns = (answersMap[q.id] ?? '').toString().trim()
    const rawCorrect = (q.correct_answer ?? '').toString().trim()

    let isCorrect = null
    let scoreAwarded = 0

    if (q.type === 'multiple_choice' || q.type === 'short_answer') {
      isCorrect =
        rawStudentAns !== '' &&
        rawCorrect !== '' &&
        rawStudentAns.toLowerCase() === rawCorrect.toLowerCase()
      scoreAwarded = isCorrect ? pts : 0
      totalScore += scoreAwarded
    }

    return {
      question_id: q.id,
      student_answer: rawStudentAns,
      is_correct: isCorrect,
      score_awarded: scoreAwarded,
    }
  })

  const { data: attempt, error: attemptErr } = await supabase
    .from('attempts')
    .insert({
      student_id: studentId,
      mode,
      exam_id: examId,
      lesson_id: lessonId,
      assignment_id: assignmentId,
      score: totalScore,
      max_score: maxScore,
      status: 'submitted',
      started_at: startedAt || new Date().toISOString(),
      submitted_at: new Date().toISOString(),
    })
    .select('id, score, max_score, started_at, submitted_at')
    .single()

  if (attemptErr) throw attemptErr

  if (gradedItems.length > 0) {
    const { error: ansErr } = await supabase.from('attempt_answers').insert(
      gradedItems.map((item) => ({
        ...item,
        attempt_id: attempt.id,
      }))
    )
    if (ansErr) throw ansErr
  }

  return attempt
}

/**
 * Lấy lịch sử làm bài của học sinh.
 */
export async function fetchAttemptHistory(userId) {
  const { data, error } = await supabase
    .from('attempts')
    .select(
      `
      id,
      mode,
      score,
      max_score,
      status,
      started_at,
      submitted_at,
      exam:exams ( id, title ),
      lesson:lessons ( id, title )
    `
    )
    .eq('student_id', userId)
    .order('started_at', { ascending: false })

  if (error) throw error
  return data || []
}

/**
 * Lấy chi tiết kết quả một lần làm bài để xem đáp án và lời giải.
 */
export async function fetchAttemptDetail(attemptId) {
  const { data: attempt, error: attemptErr } = await supabase
    .from('attempts')
    .select(
      `
      id,
      mode,
      score,
      max_score,
      status,
      started_at,
      submitted_at,
      exam:exams ( id, title, duration_minutes ),
      lesson:lessons ( id, title )
    `
    )
    .eq('id', attemptId)
    .single()

  if (attemptErr) throw attemptErr

  const { data: answers, error: ansErr } = await supabase
    .from('attempt_answers')
    .select(
      `
      id,
      student_answer,
      is_correct,
      score_awarded,
      teacher_feedback,
      question:questions (
        id,
        level,
        type,
        content_latex,
        options,
        correct_answer,
        solution_latex,
        points
      )
    `
    )
    .eq('attempt_id', attemptId)

  if (ansErr) throw ansErr

  return { attempt, answers: answers || [] }
}
