-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH
-- Seed 009: Nạp Chuyên đề 7 Lớp 7 - Phương trình và bài toán tìm nghiệm
-- ============================================================================

DO $seed7$
DECLARE
  v_grade7_id INTEGER;
  v_topic7_id UUID;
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
  SELECT id INTO v_topic7_id FROM public.topics WHERE grade_id = v_grade7_id AND order_index = 7 LIMIT 1;

  IF v_topic7_id IS NULL THEN
    RAISE NOTICE 'Chưa có chuyên đề 7 lớp 7. Hãy chạy 002_seed_grade7_topics.sql trước.';
    RETURN;
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_topic7_id) THEN
    -- MỨC 1: CỦNG CỐ KIẾN THỨC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic7_id, 1, 1,
      'Phương trình bậc nhất một ẩn và tìm nghiệm đa thức một biến',
      '["Thành thạo phép biến đổi tương đương giải phương trình dạng $ax + b = 0$ ($a \\neq 0$).", "Hiểu khái niệm nghiệm của đa thức $P(x)$ là giá trị $x_0$ sao cho $P(x_0) = 0$."]'::jsonb,
      'Phương trình $ax + b = 0$ ($a \neq 0$) có nghiệm duy nhất $x = -\dfrac{b}{a}$. Số $x_0$ là nghiệm của đa thức $P(x) \iff P(x_0) = 0$.',
      'Bước 1: Phá ngoặc, quy đồng khử mẫu (nếu có). Bước 2: Chuyển các hạng tử chứa ẩn $x$ sang vế trái, hằng số sang vế phải rồi thu gọn.',
      '[{"id":"ex-7-1","question":"Tìm nghiệm của đa thức $P(x) = 3(x - 2) - 2(x + 1) + 5$.","steps":["Thu gọn đa thức: $P(x) = 3x - 6 - 2x - 2 + 5 = x - 3$.","Cho $P(x) = 0 \\iff x - 3 = 0 \\iff x = 3$.","Vậy nghiệm của đa thức $P(x)$ là $x = 3$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson1_id;

    -- MỨC 2: VẬN DỤNG NÂNG CAO
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic7_id, 2, 1,
      'Phương trình nghiệm nguyên đưa về dạng tích $A(x,y) \cdot B(x,y) = k$',
      '["Biết tách và nhóm hạng tử để đưa phương trình $2$ ẩn nguyên về tích các biểu thức nguyên.", "Lập bảng xét ước số nguyên của $k$ đầy đủ, không sót nghiệm âm."]'::jsonb,
      'Với $x, y \in \mathbb{Z}$ và $k \in \mathbb{Z} \setminus \{0\}$: $$A(x,y) \cdot B(x,y) = k \implies A(x,y) \text{ và } B(x,y) \text{ là các ước nguyên của } k.$$',
      'Với phương trình dạng $axy + bx + cy = d$, nhân hai vế với $a$ rồi thêm bớt hằng số để phân tích vế trái thành $(ax + c)(ay + b)$.',
      '[{"id":"ex-7-2","question":"Tìm các cặp số nguyên $(x, y)$ thỏa mãn $xy - x - y = 2$.","steps":["Nhóm hai số hạng đầu: $x(y - 1) - y = 2$.","Thêm $1$ vào hai vế để xuất hiện nhân tử $(y - 1)$: $x(y - 1) - (y - 1) = 3 \\iff (x - 1)(y - 1) = 3$.","Vì $x, y \\in \\mathbb{Z}$ nên $x - 1, y - 1 \\in \\text{Ư}(3) = \\{\\pm 1, \\pm 3\\}$.","Xét $4$ trường hợp: $(1, 3) \\to (2, 4)$; $(3, 1) \\to (4, 2)$; $(-1, -3) \\to (0, -2)$; $(-3, -1) \\to (-2, 0)$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson2_id;

    -- MỨC 3: HỌC SINH GIỎI
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic7_id, 3, 1,
      'Phương trình chứa tham số $m$ và bài toán biện luận nghiệm',
      '["Biết giải và biện luận phương trình $A(m)x = B(m)$ theo tham số $m$.", "Tìm điều kiện của $m$ để phương trình có nghiệm nguyên hoặc vô nghiệm."]'::jsonb,
      'Xét phương trình $ax = b$: Nếu $a \neq 0$ thì có nghiệm duy nhất $x = \dfrac{b}{a}$; nếu $a = 0, b \neq 0$ thì vô nghiệm; nếu $a = 0, b = 0$ thì vô số nghiệm.',
      'Chuyển hết các hạng tử chứa $x$ về một vế, đặt $x$ làm nhân tử chung để xác định hệ số $a = A(m)$ và $b = B(m)$, sau đó xét $A(m) = 0$ và $A(m) \neq 0$.',
      '[{"id":"ex-7-3","question":"Tìm số nguyên $m$ để phương trình $(m^2 - 1)x = m + 1$ có nghiệm nguyên dương.","steps":["Phân tích: $(m - 1)(m + 1)x = m + 1$.","Nếu $m = -1$: $0 \\cdot x = 0$ (vô số nghiệm nguyên dương, thỏa mãn).","Nếu $m = 1$: $0 \\cdot x = 2$ (vô nghiệm, loại).","Nếu $m \\neq \\pm 1$: $x = \\dfrac{1}{m - 1}$. Để $x$ nguyên dương thì $m - 1 = 1 \\iff m = 2$.","Vậy $m \\in \\{-1, 2\\}$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson3_id;

    -- MỨC 4: THỬ THÁCH OLYMPIC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic7_id, 4, 1,
      'Thử thách Olympic: Phương trình nghiệm nguyên bậc hai & Phương pháp kẹp nghiệm',
      '["Sử dụng bất đẳng thức hoặc tổng các bình phương để tìm nghiệm phương trình nhiều ẩn.", "Áp dụng kỹ thuật đánh giá kẹp giữa hai số chính phương liên tiếp."]'::jsonb,
      'Nếu $A_1^2 + A_2^2 + \dots + A_k^2 = 0$ thì $A_1 = A_2 = \dots = A_k = 0$. Với $m \in \mathbb{Z}$, không tồn tại số chính phương nào nằm nghiêm ngặt giữa $m^2$ và $(m+1)^2$.',
      'Khi gặp phương trình bậc $2$ hai ẩn $x, y$, thử ghép toàn bộ về tổng các bình phương không âm hoặc dùng tính đối xứng giả sử $x \le y \le z$ để chặn biến nhỏ nhất.',
      '[{"id":"ex-7-4","question":"Tìm các số nguyên dương $x, y, z$ thỏa mãn $x + y + z = xyz$.","steps":["Do vai trò $x, y, z$ như nhau, giả sử $1 \\le x \\le y \\le z$.","Khi đó $xyz = x + y + z \\le 3z$. Chia hai vế cho $z > 0$, ta được $xy \\le 3$.","Vì $1 \\le x \\le y$ nên $(x, y) \\in \\{(1, 1), (1, 2), (1, 3)\\}$.","Thử vào phương trình: $(1,1) \\to 2 + z = z$ (loại); $(1,2) \\to 3 + z = 2z \\implies z = 3$; $(1,3) \\to 4 + z = 3z \\implies z = 2 < 3$ (loại).","Vậy $(x, y, z)$ là các hoán vị của bộ $(1, 2, 3)$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson4_id;

    -- CÂU HỎI LUYỆN TẬP (4 mức độ)
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic7_id, v_lesson1_id, 1, 'short_answer',
      'Nghiệm của phương trình $2(x - 3) + 5 = 3x - 4$ là bao nhiêu?',
      '[]'::jsonb,
      '3',
      'Biến đổi: $2x - 6 + 5 = 3x - 4 \iff 2x - 1 = 3x - 4 \iff x = 3$.',
      2.5, TRUE
    ) RETURNING id INTO v_q1_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic7_id, v_lesson2_id, 2, 'multiple_choice',
      'Có bao nhiêu cặp số nguyên $(x, y)$ thỏa mãn $(x - 1)(y + 2) = 5$?',
      '[{"key":"A","text":"$2$"},{"key":"B","text":"$3$"},{"key":"C","text":"$4$"},{"key":"D","text":"$6$"}]'::jsonb,
      'C',
      'Số $5$ có $4$ ước nguyên là $\pm 1, \pm 5$. Mỗi ước cho duy nhất một cặp $(x, y)$ nguyên tương ứng, nên có $4$ cặp.',
      2.5, TRUE
    ) RETURNING id INTO v_q2_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic7_id, v_lesson3_id, 3, 'short_answer',
      'Tìm giá trị của tham số $m$ để phương trình $mx - 2 = 3x + m$ nhận $x = 2$ làm nghiệm.',
      '[]'::jsonb,
      '8',
      'Thay $x = 2$ vào phương trình: $2m - 2 = 6 + m \iff m = 8$.',
      2.5, TRUE
    ) RETURNING id INTO v_q3_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic7_id, v_lesson4_id, 4, 'short_answer',
      'Có bao nhiêu cặp số nguyên dương $(x, y)$ thỏa mãn $xy - 2x - 3y = 1$?',
      '[]'::jsonb,
      '2',
      'Biến đổi: $x(y - 2) - 3(y - 2) = 7 \iff (x - 3)(y - 2) = 7$. Vì $x, y \ge 1$ nên $x - 3 \ge -2$ và $y - 2 \ge -1$, chỉ nhận $(1, 7) \to (4, 9)$ và $(7, 1) \to (10, 3)$. Có $2$ cặp.',
      2.5, TRUE
    ) RETURNING id INTO v_q4_id;

    -- ĐỀ THI THỬ CHUYÊN ĐỀ 7
    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (
      v_grade7_id,
      'Đề kiểm tra thử Chuyên đề 7: Phương trình & Bài toán tìm nghiệm',
      'Đề luyện tập tổng hợp 4 mức độ chuyên đề Phương trình lớp 7.',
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
END $seed7$;
