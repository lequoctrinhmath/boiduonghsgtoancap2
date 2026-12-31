-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH
-- Seed 006: Nạp Chuyên đề 4 Lớp 7 - Phân tích đa thức và chứng minh đẳng thức
-- ============================================================================

DO $seed4$
DECLARE
  v_grade7_id INTEGER;
  v_topic4_id UUID;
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
  SELECT id INTO v_topic4_id FROM public.topics WHERE grade_id = v_grade7_id AND order_index = 4 LIMIT 1;

  IF v_topic4_id IS NULL THEN
    RAISE NOTICE 'Chưa có chuyên đề 4 lớp 7. Hãy chạy 002_seed_grade7_topics.sql trước.';
    RETURN;
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_topic4_id) THEN
    -- MỨC 1: CỦNG CỐ KIẾN THỨC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic4_id, 1, 1,
      'Phân tích đa thức bằng đặt nhân tử chung, nhóm hạng tử và hằng đẳng thức',
      '["Thành thạo $7$ hằng đẳng thức đáng nhớ.", "Biết phối hợp đặt nhân tử chung và nhóm hạng tử để phân tích đa thức."]'::jsonb,
      'Các hằng đẳng thức thường dùng: $$(a \pm b)^2 = a^2 \pm 2ab + b^2; \quad a^2 - b^2 = (a - b)(a + b); \quad a^3 \pm b^3 = (a \pm b)(a^2 \mp ab + b^2).$$',
      'Ưu tiên theo thứ tự: (1) Đặt nhân tử chung → (2) Dùng hằng đẳng thức → (3) Nhóm các hạng tử thích hợp.',
      '[{"id":"ex-4-1","question":"Phân tích đa thức $A = x^2 - y^2 - 2x + 2y$ thành nhân tử.","steps":["Nhóm hai hạng tử đầu và hai hạng tử sau: $A = (x^2 - y^2) - (2x - 2y)$.","Áp dụng hằng đẳng thức hiệu hai bình phương: $A = (x - y)(x + y) - 2(x - y)$.","Đặt nhân tử chung $(x - y)$: $A = (x - y)(x + y - 2)$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson1_id;

    -- MỨC 2: VẬN DỤNG NÂNG CAO
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic4_id, 2, 1,
      'Kỹ thuật tách hạng tử và thêm bớt hạng tử',
      '["Phân tích được tam thức bậc hai $ax^2 + bx + c$ bằng cách tách hạng tử.", "Biết kỹ thuật thêm bớt $2ab$ để tạo hiệu hai bình phương $A^2 - B^2$."]'::jsonb,
      'Với tam thức $x^2 + bx + c$, ta tìm hai số $p, q$ sao cho $p + q = b$ và $p \cdot q = c$, khi đó: $$x^2 + bx + c = (x + p)(x + q).$$',
      'Với đa thức dạng $x^4 + ax^2 + b$ (như $x^4 + 4$), ta thêm và bớt cùng một biểu thức $kx^2$ để đưa về dạng $(x^2 + m)^2 - (nx)^2$.',
      '[{"id":"ex-4-2","question":"Phân tích đa thức $B = x^4 + 4$ thành nhân tử.","steps":["Thêm và bớt $4x^2$: $B = x^4 + 4x^2 + 4 - 4x^2$.","Nhận diện hằng đẳng thức: $B = (x^2 + 2)^2 - (2x)^2$.","Áp dụng hiệu hai bình phương: $B = (x^2 - 2x + 2)(x^2 + 2x + 2)$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson2_id;

    -- MỨC 3: HỌC SINH GIỎI
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic4_id, 3, 1,
      'Kỹ thuật đặt ẩn phụ và chứng minh đẳng thức có điều kiện',
      '["Giải quyết các đa thức bậc $4$ đối xứng hoặc tích $4$ biểu thức liên tiếp bằng ẩn phụ.", "Vận dụng $a + b + c = 0 \\implies a^3 + b^3 + c^3 = 3abc$ để chứng minh đẳng thức."]'::jsonb,
      'Hằng đẳng thức mở rộng quan trọng: $$a^3 + b^3 + c^3 - 3abc = (a + b + c)(a^2 + b^2 + c^2 - ab - bc - ca).$$ Nếu $a + b + c = 0$ thì $a^3 + b^3 + c^3 = 3abc$.',
      'Với tích $(x+a)(x+b)(x+c)(x+d)$ có $a+b = c+d$, ta nhân từng cặp có tổng bằng nhau rồi đặt ẩn phụ chung $t = x^2 + (a+b)x$.',
      '[{"id":"ex-4-3","question":"Phân tích đa thức $C = (x + 1)(x + 2)(x + 3)(x + 4) - 24$ thành nhân tử.","steps":["Nhóm $(x + 1)(x + 4)$ và $(x + 2)(x + 3)$ vì $1 + 4 = 2 + 3 = 5$:","Ta có $C = (x^2 + 5x + 4)(x^2 + 5x + 6) - 24$.","Đặt $t = x^2 + 5x + 4$, khi đó $C = t(t + 2) - 24 = t^2 + 2t - 24 = (t - 4)(t + 6)$.","Thay lại $t$: $C = (x^2 + 5x)(x^2 + 5x + 10) = x(x + 5)(x^2 + 5x + 10)$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson3_id;

    -- MỨC 4: THỬ THÁCH OLYMPIC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic4_id, 4, 1,
      'Thử thách Olympic: Đa thức hoán vị vòng quanh & Chứng minh đẳng thức nâng cao',
      '["Phân tích đa thức hoán vị vòng quanh $a^2(b - c) + b^2(c - a) + c^2(a - b)$.", "Chứng minh các đẳng thức Olympic từ điều kiện ràng buộc đối xứng."]'::jsonb,
      'Đa thức vòng quanh bậc $3$: $$a^2(b - c) + b^2(c - a) + c^2(a - b) = -(a - b)(b - c)(c - a).$$ Nếu thay $a = b$ làm đa thức bằng $0$ thì đa thức chứa nhân tử $(a - b)$.',
      'Tách một hạng tử (ví dụ tách $c - a = -(a - b) - (b - c)$) để làm xuất hiện ngay nhân tử chung $(a - b)$.',
      '[{"id":"ex-4-4","question":"Cho $a, b, c$ thỏa mãn $\\dfrac{1}{a} + \\dfrac{1}{b} + \\dfrac{1}{c} = \\dfrac{1}{a + b + c}$. Chứng minh rằng $\\dfrac{1}{a^3} + \\dfrac{1}{b^3} + \\dfrac{1}{c^3} = \\dfrac{1}{a^3 + b^3 + c^3}$.","steps":["Từ giả thiết quy đồng: $(ab + bc + ca)(a + b + c) = abc \\iff (a + b)(b + c)(c + a) = 0$.","Suy ra tồn tại ít nhất hai số đối nhau, giả sử $a + b = 0 \\implies b = -a$.","Khi đó $a^3 + b^3 = 0$ và $\\dfrac{1}{a^3} + \\dfrac{1}{b^3} = 0$.","Do vậy vế trái bằng $\\dfrac{1}{c^3}$ và vế phải bằng $\\dfrac{1}{c^3}$. Đẳng thức được chứng minh."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson4_id;

    -- CÂU HỎI LUYỆN TẬP (4 mức độ)
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic4_id, v_lesson1_id, 1, 'multiple_choice',
      'Kết quả phân tích đa thức $x^2 - 6x + 9 - y^2$ thành nhân tử là:',
      '[{"key":"A","text":"$(x - 3 - y)(x - 3 + y)$"},{"key":"B","text":"$(x + 3 - y)(x + 3 + y)$"},{"key":"C","text":"$(x - y - 3)(x + y + 3)$"},{"key":"D","text":"$(x - 3)^2(y - 3)^2$"}]'::jsonb,
      'A',
      'Ta có $x^2 - 6x + 9 - y^2 = (x - 3)^2 - y^2 = (x - 3 - y)(x - 3 + y)$.',
      2.5, TRUE
    ) RETURNING id INTO v_q1_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic4_id, v_lesson2_id, 2, 'short_answer',
      'Tổng tất cả các nghiệm của phương trình $x^2 - 7x + 12 = 0$ bằng bao nhiêu?',
      '[]'::jsonb,
      '7',
      'Phân tích thành nhân tử: $x^2 - 3x - 4x + 12 = (x - 3)(x - 4) = 0 \implies x \in \{3, 4\}$. Tổng các nghiệm là $3 + 4 = 7$.',
      2.5, TRUE
    ) RETURNING id INTO v_q2_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic4_id, v_lesson3_id, 3, 'short_answer',
      'Cho $a + b + c = 0$ và $abc = 5$. Giá trị của biểu thức $M = a^3 + b^3 + c^3$ bằng bao nhiêu?',
      '[]'::jsonb,
      '15',
      'Vì $a + b + c = 0$ nên $a^3 + b^3 + c^3 = 3abc = 3 \cdot 5 = 15$.',
      2.5, TRUE
    ) RETURNING id INTO v_q3_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic4_id, v_lesson4_id, 4, 'multiple_choice',
      'Giá trị của biểu thức $K = \dfrac{(2025 - 2024)^3 + (2024 - 2026)^3 + (2026 - 2025)^3}{3(2025 - 2024)(2024 - 2026)(2026 - 2025)}$ bằng bao nhiêu?',
      '[{"key":"A","text":"$0$"},{"key":"B","text":"$1$"},{"key":"C","text":"$3$"},{"key":"D","text":"$-1$"}]'::jsonb,
      'B',
      'Đặt $a = 2025 - 2024$, $b = 2024 - 2026$, $c = 2026 - 2025$. Vì $a + b + c = 0$ nên $a^3 + b^3 + c^3 = 3abc$, suy ra $K = 1$.',
      2.5, TRUE
    ) RETURNING id INTO v_q4_id;

    -- ĐỀ THI THỬ CHUYÊN ĐỀ 4
    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (
      v_grade7_id,
      'Đề kiểm tra thử Chuyên đề 4: Phân tích đa thức & Đẳng thức',
      'Đề luyện tập tổng hợp 4 mức độ chuyên đề Phân tích đa thức lớp 7.',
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
END $seed4$;
