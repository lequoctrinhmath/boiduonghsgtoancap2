-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH
-- Seed 004: Nạp Chuyên đề 2 Lớp 7 - Lũy thừa và các bài toán số học (4 mức độ + Đề thi thử)
-- ============================================================================

DO $seed2$
DECLARE
  v_grade7_id INTEGER;
  v_topic2_id UUID;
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
  SELECT id INTO v_topic2_id FROM public.topics WHERE grade_id = v_grade7_id AND order_index = 2 LIMIT 1;

  IF v_topic2_id IS NULL THEN
    RAISE NOTICE 'Chưa có chuyên đề 2 lớp 7. Hãy chạy 002_seed_grade7_topics.sql trước.';
    RETURN;
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_topic2_id) THEN
    -- MỨC 1: CỦNG CỐ KIẾN THỨC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic2_id, 1, 1,
      'Các phép toán lũy thừa với số mũ tự nhiên và số hữu tỉ',
      '["Thành thạo các công thức nhân, chia hai lũy thừa cùng cơ số và lũy thừa của lũy thừa.", "Biết đưa các số về cùng cơ số hoặc cùng số mũ để rút gọn biểu thức."]'::jsonb,
      'Với $x, y \in \mathbb{Q}$ và $m, n \in \mathbb{N}$: $$x^m \cdot x^n = x^{m+n}; \quad \dfrac{x^m}{x^n} = x^{m-n} \; (x \neq 0, m \ge n); \quad (x^m)^n = x^{m \cdot n}; \quad (x \cdot y)^n = x^n \cdot y^n.$$',
      'Bước 1: Phân tích các hợp số ở cơ số ra thừa số nguyên tố (ví dụ $4 = 2^2, 8 = 2^3, 9 = 3^2$). Bước 2: Áp dụng quy tắc lũy thừa để gom về cùng cơ số rồi rút gọn tử và mẫu.',
      '[{"id":"ex-2-1","question":"Rút gọn biểu thức $A = \\dfrac{4^5 \\cdot 9^4 - 2 \\cdot 6^9}{2^{10} \\cdot 3^8 + 6^8 \\cdot 20}$.","steps":["Đưa tất cả về tích các lũy thừa cơ số $2$ và $3$: $4^5 \\cdot 9^4 = 2^{10} \\cdot 3^8$ và $2 \\cdot 6^9 = 2^{10} \\cdot 3^9$.","Tử số: $2^{10} \\cdot 3^8 - 2^{10} \\cdot 3^9 = 2^{10} \\cdot 3^8 (1 - 3) = -2^{11} \\cdot 3^8$.","Mẫu số: $2^{10} \\cdot 3^8 + 2^8 \\cdot 3^8 \\cdot 2^2 \\cdot 5 = 2^{10} \\cdot 3^8 (1 + 5) = 6 \\cdot 2^{10} \\cdot 3^8 = 2^{11} \\cdot 3^9$.","Vậy $A = \\dfrac{-2^{11} \\cdot 3^8}{2^{11} \\cdot 3^9} = -\\dfrac{1}{3}$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson1_id;

    -- MỨC 2: VẬN DỤNG NÂNG CAO
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic2_id, 2, 1,
      'So sánh lũy thừa bằng phương pháp trung gian và cùng số mũ',
      '["Biết cách so sánh hai lũy thừa lớn khi không cùng cơ số và không cùng số mũ.", "Vận dụng kỹ thuật chọn lũy thừa trung gian hoặc đưa về cùng số mũ."]'::jsonb,
      'Với $a > b > 0$ và $n > 0$ thì $a^n > b^n$. Với $a > 1$ và $m > n > 0$ thì $a^m > a^n$. Nếu $A > C$ và $C > B$ thì $A > B$ (bắc cầu).',
      'Cách 1: Tìm $\text{ƯCLN}$ của hai số mũ để đưa về cùng số mũ. Cách 2: Làm trội hoặc làm giảm một vế để tạo số trung gian dễ so sánh.',
      '[{"id":"ex-2-2","question":"So sánh hai số $A = 2^{300}$ và $B = 3^{200}$.","steps":["Nhận thấy $\\text{ƯCLN}(300, 200) = 100$.","Ta viết $A = 2^{3 \\cdot 100} = (2^3)^{100} = 8^{100}$.","Và $B = 3^{2 \\cdot 100} = (3^2)^{100} = 9^{100}$.","Vì $8 < 9$ nên $8^{100} < 9^{100}$, suy ra $2^{300} < 3^{200}$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson2_id;

    -- MỨC 3: HỌC SINH GIỎI
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic2_id, 3, 1,
      'Tính tổng dãy lũy thừa theo quy luật và chứng minh chia hết',
      '["Thành thạo kỹ thuật nhân thêm cơ số $q$ để tính tổng cấp số nhân $S = 1 + q + q^2 + \\dots + q^n$.", "Vận dụng nhóm hạng tử để chứng minh một tổng lũy thừa chia hết cho $m$."]'::jsonb,
      'Với tổng $S = 1 + a + a^2 + \dots + a^n$ ($a \neq 1$), ta có: $$(a - 1)S = a^{n+1} - 1 \implies S = \dfrac{a^{n+1} - 1}{a - 1}.$$',
      'Để chứng minh $S \vdots m$, ta thường nhóm $k$ số hạng liên tiếp lại sao cho tổng của mỗi nhóm đều chia hết cho $m$.',
      '[{"id":"ex-2-3","question":"Chứng minh rằng $S = 2 + 2^2 + 2^3 + \\dots + 2^{60}$ chia hết cho $21$.","steps":["Số số hạng của $S$ là $60$. Để chia hết cho $21$, ta kiểm tra chia hết cho $3$ và $7$ (vì $(3, 7) = 1$).","Nhóm $2$ số liên tiếp: $S = 2(1+2) + 2^3(1+2) + \\dots + 2^{59}(1+2) = 3(2 + 2^3 + \\dots + 2^{59}) \\vdots 3$.","Nhóm $3$ số liên tiếp: $S = 2(1+2+2^2) + 2^4(1+2+2^2) + \\dots + 2^{58}(1+2+2^2) = 7(2 + 2^4 + \\dots + 2^{58}) \\vdots 7$.","Vì $S \\vdots 3$, $S \\vdots 7$ và $(3, 7) = 1$ nên $S \\vdots 21$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson3_id;

    -- MỨC 4: THỬ THÁCH OLYMPIC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic2_id, 4, 1,
      'Thử thách Olympic: Phương trình mũ và đánh giá bất đẳng thức lũy thừa',
      '["Giải các bài toán tìm số tự nhiên $x, y$ trong phương trình chứa lũy thừa khác cơ số.", "Sử dụng kỹ thuật xét tính chẵn lẻ, đồng dư $\\pmod{3}, \\pmod{4}, \\pmod{8}$ và chặn nghiệm."]'::jsonb,
      'Hằng đẳng thức hiệu hai lũy thừa: $a^n - b^n$ luôn chia hết cho $a - b$ ($a \neq b$). Ngoài ra với $k \in \mathbb{N}$: $$(-1)^{2k} = 1, \quad (-1)^{2k+1} = -1.$$',
      'Thử các giá trị nhỏ trước, sau đó dùng đồng dư để chứng minh với số mũ lớn hơn phương trình vô nghiệm.',
      '[{"id":"ex-2-4","question":"Tìm các số tự nhiên $x, y$ thỏa mãn $2^x + 624 = 5^y$.","steps":["Nếu $x = 0$ thì $1 + 624 = 625 = 5^4 \\implies y = 4$. Vậy $(x, y) = (0, 4)$ là một nghiệm.","Nếu $x \\ge 1$ thì $2^x$ là số chẵn, suy ra $2^x + 624$ là số chẵn. Trong khi đó $5^y$ luôn là số lẻ với mọi $y \\in \\mathbb{N}$ (vô lý).","Vậy cặp số tự nhiên duy nhất thỏa mãn là $(x, y) = (0, 4)$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson4_id;

    -- CÂU HỎI LUYỆN TẬP (4 mức độ)
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic2_id, v_lesson1_id, 1, 'multiple_choice',
      'Giá trị của biểu thức $P = \dfrac{8^{10} + 4^{10}}{8^4 + 4^{11}}$ bằng bao nhiêu?',
      '[{"key":"A","text":"$16$"},{"key":"B","text":"$64$"},{"key":"C","text":"$256$"},{"key":"D","text":"$512$"}]'::jsonb,
      'C',
      'Ta có $P = \dfrac{2^{30} + 2^{20}}{2^{12} + 2^{22}} = \dfrac{2^{20}(2^{10} + 1)}{2^{12}(1 + 2^{10})} = 2^8 = 256$.',
      2.5, TRUE
    ) RETURNING id INTO v_q1_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic2_id, v_lesson2_id, 2, 'multiple_choice',
      'Khẳng định nào sau đây là đúng khi so sánh $5^{300}$ và $3^{500}$?',
      '[{"key":"A","text":"$5^{300} > 3^{500}$"},{"key":"B","text":"$5^{300} < 3^{500}$"},{"key":"C","text":"$5^{300} = 3^{500}$"},{"key":"D","text":"Không so sánh được"}]'::jsonb,
      'B',
      'Ta có $5^{300} = (5^3)^{100} = 125^{100}$ và $3^{500} = (3^5)^{100} = 243^{100}$. Vì $125 < 243$ nên $5^{300} < 3^{500}$.',
      2.5, TRUE
    ) RETURNING id INTO v_q2_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic2_id, v_lesson3_id, 3, 'short_answer',
      'Cho $A = 1 + 3 + 3^2 + 3^3 + \dots + 3^{20}$. Tìm giá trị của $2A + 1$ viết dưới dạng $3^n$, khi đó $n$ bằng bao nhiêu?',
      '[]'::jsonb,
      '21',
      'Ta có $3A = 3 + 3^2 + \dots + 3^{21} \implies 3A - A = 2A = 3^{21} - 1 \implies 2A + 1 = 3^{21}$. Vậy $n = 21$.',
      2.5, TRUE
    ) RETURNING id INTO v_q3_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic2_id, v_lesson4_id, 4, 'short_answer',
      'Tìm số tự nhiên $x$ thỏa mãn $3^x + 3^{x+1} + 3^{x+2} = 1053$.',
      '[]'::jsonb,
      '4',
      'Đặt nhân tử chung: $3^x(1 + 3 + 9) = 1053 \implies 13 \cdot 3^x = 1053 \implies 3^x = 81 = 3^4 \implies x = 4$.',
      2.5, TRUE
    ) RETURNING id INTO v_q4_id;

    -- ĐỀ THI THỬ CHUYÊN ĐỀ 2
    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (
      v_grade7_id,
      'Đề kiểm tra thử Chuyên đề 2: Lũy thừa & Số học',
      'Đề luyện tập tổng hợp 4 mức độ chuyên đề Lũy thừa lớp 7.',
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
END $seed2$;
