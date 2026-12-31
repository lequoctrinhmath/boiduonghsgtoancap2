-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH
-- Seed 008: Nạp Chuyên đề 6 Lớp 7 - Bất đẳng thức và cực trị (4 mức độ + Đề thi thử)
-- ============================================================================

DO $seed6$
DECLARE
  v_grade7_id INTEGER;
  v_topic6_id UUID;
  v_lesson1_id UUID;
  v_lesson2_id UUID;
  v_lesson3_id UUID;
  v_lesson4_id UUID;
  v_exam_id UUID;
  v_q1_id UUID;
  v_q2_id UUID;
  v_q3_id UUID;
  v_q4_id UUID;
BEGIN
  SELECT id INTO v_grade7_id FROM public.grades WHERE level = 7 LIMIT 1;
  SELECT id INTO v_topic6_id FROM public.topics WHERE grade_id = v_grade7_id AND order_index = 6 LIMIT 1;

  IF v_topic6_id IS NULL THEN
    RAISE NOTICE 'Chưa có chuyên đề 6 lớp 7. Hãy chạy 002_seed_grade7_topics.sql trước.';
    RETURN;
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_topic6_id) THEN
    -- MỨC 1: CỦNG CỐ KIẾN THỨC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic6_id, 1, 1,
      'Tìm giá trị lớn nhất, nhỏ nhất bằng tính chất không âm $A^2 \ge 0$ và $|A| \ge 0$',
      '["Nắm vững tính chất cơ bản $A^2 \\ge 0$ và $|A| \\ge 0$ với mọi biểu thức $A$.", "Biết cách chỉ ra dấu bằng xảy ra khi tìm GTLN, GTNN."]'::jsonb,
      'Với mọi $A, B$ và hằng số $m$: $$A^2 + m \ge m \quad (\text{GTNN là } m \text{ khi } A = 0); \qquad -A^2 + m \le m \quad (\text{GTLN là } m \text{ khi } A = 0).$$',
      'Bước 1: Đánh giá $A^2 \ge 0$ hoặc $|A| \ge 0$. Bước 2: Cộng/trừ hằng số hoặc đổi dấu để đưa về biểu thức cần tìm. Bước 3: Bắt buộc chỉ ra giá trị của biến để dấu bằng xảy ra.',
      '[{"id":"ex-6-1","question":"Tìm giá trị nhỏ nhất của biểu thức $P = (2x - 4)^2 + |y + 3| - 5$.","steps":["Với mọi $x, y$, ta có $(2x - 4)^2 \\ge 0$ và $|y + 3| \\ge 0$.","Suy ra $P = (2x - 4)^2 + |y + 3| - 5 \\ge 0 + 0 - 5 = -5$.","Dấu bằng xảy ra khi và chỉ khi $2x - 4 = 0$ và $y + 3 = 0 \\iff x = 2, y = -3$.","Vậy $\\min P = -5$ đạt được tại $(x, y) = (2, -3)$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson1_id;

    -- MỨC 2: VẬN DỤNG NÂNG CAO
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic6_id, 2, 1,
      'Kỹ thuật ghép hằng đẳng thức và cực trị của phân thức đại số',
      '["Biết tách một tam thức bậc hai thành dạng $(x + m)^2 + k$ để tìm cực trị.", "Đánh giá phân thức có tử số dương và mẫu số chứa bình phương hoặc trị tuyệt đối."]'::jsonb,
      'Nếu $M > 0$ và $A \ge m > 0$ thì $\dfrac{M}{A} \le \dfrac{M}{m}$ (đạt GTLN khi $A$ đạt GTNN). Ngược lại nếu $A \le M$ thì phân thức đạt GTNN.',
      'Tách phần biến của tam thức bậc hai về bình phương đúng: $x^2 + bx + c = \left(x + \dfrac{b}{2}\right)^2 + \left(c - \dfrac{b^2}{4}\right)$.',
      '[{"id":"ex-6-2","question":"Tìm giá trị lớn nhất của biểu thức $Q = \\dfrac{12}{x^2 - 4x + 7}$.","steps":["Biến đổi mẫu số: $x^2 - 4x + 7 = (x^2 - 4x + 4) + 3 = (x - 2)^2 + 3$.","Vì $(x - 2)^2 \\ge 0$ với mọi $x$ nên $(x - 2)^2 + 3 \\ge 3 > 0$.","Suy ra $Q = \\dfrac{12}{(x - 2)^2 + 3} \\le \\dfrac{12}{3} = 4$.","Dấu bằng xảy ra khi $x - 2 = 0 \\iff x = 2$. Vậy $\\max Q = 4$ tại $x = 2$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson2_id;

    -- MỨC 3: HỌC SINH GIỎI
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic6_id, 3, 1,
      'Bất đẳng thức tam giác, trị tuyệt đối và phương pháp biến đổi tương đương',
      '["Vận dụng thành thạo bất đẳng thức $|A| + |B| \\ge |A + B|$ cho bài toán nhiều trị tuyệt đối.", "Chứng minh bất đẳng thức bằng cách xét hiệu $A - B \\ge 0$ và đưa về tổng các bình phương."]'::jsonb,
      'Bất đẳng thức cơ bản với hai số thực $a, b$: $$a^2 + b^2 \ge 2ab \quad \text{và} \quad (a + b)^2 \ge 4ab.$$ Dấu bằng xảy ra khi $a = b$.',
      'Để chứng minh $X \ge Y$, xét hiệu $X - Y$ rồi nhóm các hạng tử thành tổng các bình phương không âm dạng $\sum A_i^2 \ge 0$.',
      '[{"id":"ex-6-3","question":"Chứng minh rằng $a^2 + b^2 + c^2 \\ge ab + bc + ca$ với mọi số thực $a, b, c$.","steps":["Xét hiệu $H = a^2 + b^2 + c^2 - ab - bc - ca$.","Nhân $2$ hai vế: $2H = 2a^2 + 2b^2 + 2c^2 - 2ab - 2bc - 2ca$.","Nhóm hằng đẳng thức: $2H = (a - b)^2 + (b - c)^2 + (c - a)^2 \\ge 0$.","Suy ra $H \\ge 0 \\iff a^2 + b^2 + c^2 \\ge ab + bc + ca$. Dấu bằng xảy ra khi $a = b = c$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson3_id;

    -- MỨC 4: THỬ THÁCH OLYMPIC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic6_id, 4, 1,
      'Thử thách Olympic: Kỹ thuật chọn điểm rơi và tách phân thức có điều kiện',
      '["Giải quyết bài toán cực trị có điều kiện ràng buộc (như $x + y = 1$ hoặc $x > 0$).", "Sử dụng kỹ thuật xét hiệu $(x - k)^2 / x \\ge 0$ và chọn điểm rơi chính xác."]'::jsonb,
      'Với $x > 0$ và $k > 0$: $$\dfrac{x}{k} + \dfrac{k}{x} - 2 = \dfrac{(x - k)^2}{kx} \ge 0 \implies \dfrac{x}{k} + \dfrac{k}{x} \ge 2 \quad (\text{dấu bằng khi } x = k).$$',
      'Dự đoán điểm rơi (thường tại vị trí đối xứng hoặc biên của miền xác định), sau đó tách hằng số hoặc biểu thức để triệt tiêu biến.',
      '[{"id":"ex-6-4","question":"Cho $x > 0$. Tìm giá trị nhỏ nhất của biểu thức $M = x + \\dfrac{16}{x} + 3$.","steps":["Dự đoán điểm rơi khi $x = \\dfrac{16}{x} \\iff x = 4$ (vì $x > 0$).","Xét hiệu $\\left(x + \\dfrac{16}{x}\\right) - 8 = \\dfrac{x^2 - 8x + 16}{x} = \\dfrac{(x - 4)^2}{x} \\ge 0$ với mọi $x > 0$.","Suy ra $x + \\dfrac{16}{x} \\ge 8 \\implies M \\ge 8 + 3 = 11$.","Dấu bằng xảy ra khi $x - 4 = 0 \\iff x = 4$. Vậy $\\min M = 11$ tại $x = 4$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson4_id;

    -- CÂU HỎI LUYỆN TẬP (4 mức độ)
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic6_id, v_lesson1_id, 1, 'short_answer',
      'Giá trị nhỏ nhất của biểu thức $A = (x - 3)^2 + 2025$ bằng bao nhiêu?',
      '[]'::jsonb,
      '2025',
      'Vì $(x - 3)^2 \ge 0$ với mọi $x$ nên $A \ge 2025$. Dấu bằng xảy ra khi $x = 3$.',
      2.5, TRUE
    ) RETURNING id INTO v_q1_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic6_id, v_lesson2_id, 2, 'multiple_choice',
      'Giá trị lớn nhất của biểu thức $B = \dfrac{10}{|x - 1| + 2}$ là:',
      '[{"key":"A","text":"$2$"},{"key":"B","text":"$5$"},{"key":"C","text":"$8$"},{"key":"D","text":"$10$"}]'::jsonb,
      'B',
      'Vì $|x - 1| + 2 \ge 2 > 0$ nên $B \le \dfrac{10}{2} = 5$. Dấu bằng xảy ra khi $x = 1$.',
      2.5, TRUE
    ) RETURNING id INTO v_q2_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic6_id, v_lesson3_id, 3, 'short_answer',
      'Tìm giá trị nhỏ nhất của biểu thức $C = x^2 - 6x + 15$.',
      '[]'::jsonb,
      '6',
      'Ta có $C = (x^2 - 6x + 9) + 6 = (x - 3)^2 + 6 \ge 6$. Dấu bằng xảy ra khi $x = 3$.',
      2.5, TRUE
    ) RETURNING id INTO v_q3_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic6_id, v_lesson4_id, 4, 'short_answer',
      'Với $x > 0$, tìm giá trị nhỏ nhất của biểu thức $D = x + \dfrac{9}{x} + 2$.',
      '[]'::jsonb,
      '8',
      'Xét $x + \dfrac{9}{x} - 6 = \dfrac{(x - 3)^2}{x} \ge 0 \implies x + \dfrac{9}{x} \ge 6$. Suy ra $D \ge 6 + 2 = 8$ (đạt tại $x = 3$).',
      2.5, TRUE
    ) RETURNING id INTO v_q4_id;

    -- ĐỀ THI THỬ CHUYÊN ĐỀ 6
    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (
      v_grade7_id,
      'Đề kiểm tra thử Chuyên đề 6: Bất đẳng thức & Cực trị',
      'Đề luyện tập tổng hợp 4 mức độ chuyên đề Bất đẳng thức và cực trị lớp 7.',
      15,
      10.0,
      TRUE
    ) RETURNING id INTO v_exam_id;

    INSERT INTO public.exam_questions (exam_id, question_id, order_index, points)
    VALUES
      (v_exam_id, v_q1_id, 1, 2.5),
      (v_exam_id, v_q2_id, 2, 2.5),
      (v_exam_id, v_q3_id, 3, 2.5),
      (v_exam_id, v_q4_id, 4, 2.5);
  END IF;
END $seed6$;
