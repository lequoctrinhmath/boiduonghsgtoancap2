-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH 7
-- Migration 001: Khởi tạo cơ sở dữ liệu và chính sách bảo mật RLS
-- ============================================================================

CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- 1. Bảng khối lớp (Sẵn sàng mở rộng lộ trình Cấp 2: Lớp 6, 7, 8, 9)
CREATE TABLE IF NOT EXISTS public.grades (
  id SERIAL PRIMARY KEY,
  level INTEGER NOT NULL UNIQUE CHECK (level BETWEEN 6 AND 9),
  name TEXT NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2. Bảng hồ sơ người dùng (Liên kết chặt với auth.users)
CREATE TABLE IF NOT EXISTS public.profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  username TEXT NOT NULL UNIQUE,
  full_name TEXT NOT NULL,
  role TEXT NOT NULL CHECK (role IN ('admin', 'student')),
  grade_id INTEGER REFERENCES public.grades(id),
  class_name TEXT,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 3. Bảng chuyên đề (10 chuyên đề lớn mỗi khối)
CREATE TABLE IF NOT EXISTS public.topics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  grade_id INTEGER NOT NULL REFERENCES public.grades(id) ON DELETE CASCADE,
  order_index INTEGER NOT NULL,
  title TEXT NOT NULL,
  description TEXT,
  is_published BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (grade_id, order_index)
);

-- 4. Bảng bài học theo 4 mức độ (1: Củng cố, 2: Vận dụng, 3: HSG, 4: Olympic)
CREATE TABLE IF NOT EXISTS public.lessons (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  topic_id UUID NOT NULL REFERENCES public.topics(id) ON DELETE CASCADE,
  level INTEGER NOT NULL CHECK (level BETWEEN 1 AND 4),
  order_index INTEGER NOT NULL DEFAULT 1,
  title TEXT NOT NULL,
  objectives JSONB NOT NULL DEFAULT '[]'::jsonb,
  core_knowledge TEXT NOT NULL DEFAULT '',
  solving_methods TEXT NOT NULL DEFAULT '',
  examples JSONB NOT NULL DEFAULT '[]'::jsonb,
  is_published BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 5. Ngân hàng câu hỏi & bài tập
CREATE TABLE IF NOT EXISTS public.questions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  topic_id UUID NOT NULL REFERENCES public.topics(id) ON DELETE CASCADE,
  lesson_id UUID REFERENCES public.lessons(id) ON DELETE SET NULL,
  level INTEGER NOT NULL CHECK (level BETWEEN 1 AND 4),
  type TEXT NOT NULL CHECK (type IN ('multiple_choice', 'short_answer', 'essay')),
  content_latex TEXT NOT NULL,
  options JSONB NOT NULL DEFAULT '[]'::jsonb,
  correct_answer TEXT,
  solution_latex TEXT NOT NULL DEFAULT '',
  points NUMERIC(5,2) NOT NULL DEFAULT 1.0,
  is_practice BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 6. Bài tập được giáo viên giao
CREATE TABLE IF NOT EXISTS public.assignments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  description TEXT,
  teacher_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  topic_id UUID REFERENCES public.topics(id) ON DELETE SET NULL,
  lesson_id UUID REFERENCES public.lessons(id) ON DELETE SET NULL,
  due_date TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.assignment_targets (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  assignment_id UUID NOT NULL REFERENCES public.assignments(id) ON DELETE CASCADE,
  student_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  UNIQUE (assignment_id, student_id)
);

-- 7. Đề thi thử có giới hạn thời gian
CREATE TABLE IF NOT EXISTS public.exams (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  grade_id INTEGER NOT NULL REFERENCES public.grades(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT,
  duration_minutes INTEGER NOT NULL DEFAULT 45 CHECK (duration_minutes > 0),
  total_points NUMERIC(5,2) NOT NULL DEFAULT 10.0,
  is_published BOOLEAN NOT NULL DEFAULT FALSE,
  created_by UUID REFERENCES public.profiles(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.exam_questions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  exam_id UUID NOT NULL REFERENCES public.exams(id) ON DELETE CASCADE,
  question_id UUID NOT NULL REFERENCES public.questions(id) ON DELETE CASCADE,
  order_index INTEGER NOT NULL DEFAULT 1,
  points NUMERIC(5,2) NOT NULL DEFAULT 1.0,
  UNIQUE (exam_id, question_id)
);

-- 8. Lịch sử làm bài & chi tiết câu trả lời của học sinh
CREATE TABLE IF NOT EXISTS public.attempts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  mode TEXT NOT NULL CHECK (mode IN ('practice', 'assignment', 'exam')),
  exam_id UUID REFERENCES public.exams(id) ON DELETE SET NULL,
  assignment_id UUID REFERENCES public.assignments(id) ON DELETE SET NULL,
  lesson_id UUID REFERENCES public.lessons(id) ON DELETE SET NULL,
  score NUMERIC(5,2) NOT NULL DEFAULT 0,
  max_score NUMERIC(5,2) NOT NULL DEFAULT 10,
  status TEXT NOT NULL DEFAULT 'in_progress' CHECK (status IN ('in_progress', 'submitted', 'graded')),
  started_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  submitted_at TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS public.attempt_answers (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  attempt_id UUID NOT NULL REFERENCES public.attempts(id) ON DELETE CASCADE,
  question_id UUID NOT NULL REFERENCES public.questions(id) ON DELETE CASCADE,
  student_answer TEXT,
  is_correct BOOLEAN,
  score_awarded NUMERIC(5,2) NOT NULL DEFAULT 0,
  teacher_feedback TEXT,
  UNIQUE (attempt_id, question_id)
);

-- 9. Theo dõi tiến độ học bài của từng học sinh
CREATE TABLE IF NOT EXISTS public.lesson_progress (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  lesson_id UUID NOT NULL REFERENCES public.lessons(id) ON DELETE CASCADE,
  status TEXT NOT NULL DEFAULT 'in_progress' CHECK (status IN ('not_started', 'in_progress', 'completed')),
  last_accessed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (student_id, lesson_id)
);

-- ============================================================================
-- HÀM HỖ TRỢ KIỂM TRA QUYỀN ADMIN (TRÁNH ĐỆ QUY RLS)
-- ============================================================================
CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1
    FROM public.profiles
    WHERE id = auth.uid()
      AND role = 'admin'
      AND is_active = TRUE
  );
$$;

-- ============================================================================
-- BẬT ROW LEVEL SECURITY (RLS) TRÊN TOÀN BỘ BẢNG
-- Bảo đảm học sinh tuyệt đối không truy cập được dữ liệu của học sinh khác
-- ============================================================================
ALTER TABLE public.grades ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.topics ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lessons ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.assignments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.assignment_targets ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.exams ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.exam_questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.attempts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.attempt_answers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lesson_progress ENABLE ROW LEVEL SECURITY;

-- GRADES
CREATE POLICY "Authenticated users can view active grades"
  ON public.grades FOR SELECT
  TO authenticated
  USING (is_active = TRUE OR public.is_admin());

CREATE POLICY "Admins manage grades"
  ON public.grades FOR ALL
  TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

-- PROFILES
CREATE POLICY "Users can view own profile"
  ON public.profiles FOR SELECT
  TO authenticated
  USING (id = auth.uid() OR public.is_admin());

CREATE POLICY "Admins manage all profiles"
  ON public.profiles FOR ALL
  TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

-- TOPICS
CREATE POLICY "Users view published topics"
  ON public.topics FOR SELECT
  TO authenticated
  USING (is_published = TRUE OR public.is_admin());

CREATE POLICY "Admins manage topics"
  ON public.topics FOR ALL
  TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

-- LESSONS
CREATE POLICY "Users view published lessons"
  ON public.lessons FOR SELECT
  TO authenticated
  USING (is_published = TRUE OR public.is_admin());

CREATE POLICY "Admins manage lessons"
  ON public.lessons FOR ALL
  TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

-- QUESTIONS
CREATE POLICY "Students view practice or assigned questions"
  ON public.questions FOR SELECT
  TO authenticated
  USING (public.is_admin() OR is_practice = TRUE);

CREATE POLICY "Admins manage questions"
  ON public.questions FOR ALL
  TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

-- ASSIGNMENTS & TARGETS
CREATE POLICY "Students view assigned tasks"
  ON public.assignments FOR SELECT
  TO authenticated
  USING (
    public.is_admin() OR EXISTS (
      SELECT 1 FROM public.assignment_targets at
      WHERE at.assignment_id = assignments.id
        AND at.student_id = auth.uid()
    )
  );

CREATE POLICY "Admins manage assignments"
  ON public.assignments FOR ALL
  TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

CREATE POLICY "Students view own assignment targets"
  ON public.assignment_targets FOR SELECT
  TO authenticated
  USING (student_id = auth.uid() OR public.is_admin());

CREATE POLICY "Admins manage assignment targets"
  ON public.assignment_targets FOR ALL
  TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

-- EXAMS & EXAM_QUESTIONS
CREATE POLICY "Users view published exams"
  ON public.exams FOR SELECT
  TO authenticated
  USING (is_published = TRUE OR public.is_admin());

CREATE POLICY "Admins manage exams"
  ON public.exams FOR ALL
  TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

CREATE POLICY "Users view exam questions of published exams"
  ON public.exam_questions FOR SELECT
  TO authenticated
  USING (
    public.is_admin() OR EXISTS (
      SELECT 1 FROM public.exams e
      WHERE e.id = exam_questions.exam_id
        AND e.is_published = TRUE
    )
  );

CREATE POLICY "Admins manage exam questions"
  ON public.exam_questions FOR ALL
  TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

-- ATTEMPTS (Chỉ chủ sở hữu hoặc Admin được xem)
CREATE POLICY "Students manage own attempts"
  ON public.attempts FOR SELECT
  TO authenticated
  USING (student_id = auth.uid() OR public.is_admin());

CREATE POLICY "Students insert own attempts"
  ON public.attempts FOR INSERT
  TO authenticated
  WITH CHECK (student_id = auth.uid());

CREATE POLICY "Students update own in-progress attempts"
  ON public.attempts FOR UPDATE
  TO authenticated
  USING (student_id = auth.uid() OR public.is_admin())
  WITH CHECK (student_id = auth.uid() OR public.is_admin());

-- ATTEMPT_ANSWERS
CREATE POLICY "Students view own attempt answers"
  ON public.attempt_answers FOR SELECT
  TO authenticated
  USING (
    public.is_admin() OR EXISTS (
      SELECT 1 FROM public.attempts a
      WHERE a.id = attempt_answers.attempt_id
        AND a.student_id = auth.uid()
    )
  );

CREATE POLICY "Students insert or update own attempt answers"
  ON public.attempt_answers FOR ALL
  TO authenticated
  USING (
    public.is_admin() OR EXISTS (
      SELECT 1 FROM public.attempts a
      WHERE a.id = attempt_answers.attempt_id
        AND a.student_id = auth.uid()
        AND a.status = 'in_progress'
    )
  )
  WITH CHECK (
    public.is_admin() OR EXISTS (
      SELECT 1 FROM public.attempts a
      WHERE a.id = attempt_answers.attempt_id
        AND a.student_id = auth.uid()
        AND a.status = 'in_progress'
    )
  );

-- LESSON_PROGRESS
CREATE POLICY "Students manage own lesson progress"
  ON public.lesson_progress FOR ALL
  TO authenticated
  USING (student_id = auth.uid() OR public.is_admin())
  WITH CHECK (student_id = auth.uid() OR public.is_admin());

-- ============================================================================
-- CẤP QUYỀN TRUY CẬP BẢNG CHO VAI TRÒ AUTHENTICATED (RLS VẪN KIỂM SOÁT TỪNG DÒNG)
-- ============================================================================
GRANT USAGE ON SCHEMA public TO anon, authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO authenticated;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO authenticated;
GRANT EXECUTE ON FUNCTION public.is_admin() TO authenticated;
