-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH
-- Seed 003: Nạp bài học mẫu (4 mức độ), câu hỏi luyện tập và 01 đề thi thử cho Chuyên đề 1 Lớp 7
-- ============================================================================

DO $seed$
DECLARE
  v_grade7_id INTEGER;
  v_topic1_id UUID;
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
  SELECT id INTO v_topic1_id FROM public.topics WHERE grade_id = v_grade7_id AND order_index = 1 LIMIT 1;

  IF v_topic1_id IS NULL THEN
    RAISE NOTICE 'Chưa có chuyên đề 1 lớp 7. Hãy chạy 002_seed_grade7_topics.sql trước.';
    RETURN;
  END IF;

  -- Chỉ nạp nếu Chuyên đề 1 chưa có bài học nào
  IF NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_topic1_id) THEN
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES
      (
        v_topic1_id, 1, 1,
        'Tính chất chia hết của tổng và tích',
        '["Nắm vững tính chất chia hết của tổng, hiệu và tích hai hay nhiều số nguyên.", "Biết vận dụng phân tích một biểu thức thành tích để chứng minh chia hết."]'::jsonb,
        'Nếu $a \vdots m$ và $b \vdots m$ thì $(a + b) \vdots m$ và $(a - b) \vdots m$. Tích của $n$ số nguyên liên tiếp luôn chia hết cho $n!$, đặc biệt tích $3$ số nguyên liên tiếp luôn chia hết cho $6$.',
        'Bước 1: Phân tích biểu thức đa thức thành nhân tử. Bước 2: Nhận diện các thừa số là số nguyên liên tiếp hoặc tách hạng tử để xuất hiện bội của số chia.',
        '[{"id":"ex-1","question":"Chứng minh rằng với mọi số nguyên $n$, biểu thức $A = n^3 - n$ luôn chia hết cho $6$.","steps":["Phân tích đa thức thành nhân tử: $A = n^3 - n = n(n^2 - 1) = (n - 1)n(n + 1)$.","Vì $(n - 1), n, (n + 1)$ là $3$ số nguyên liên tiếp nên có ít nhất một số chia hết cho $2$ và đúng một số chia hết cho $3$.","Mà $(2, 3) = 1$ nên $A \\vdots (2 \\cdot 3) = 6$ với mọi $n \\in \\mathbb{Z}$."]}]'::jsonb,
        TRUE
      ) RETURNING id INTO v_lesson1_id;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES
      (
        v_topic1_id, 2, 1,
        'Kỹ thuật xét số dư và tách phần nguyên',
        '["Thành thạo phương pháp xét các trường hợp số dư khi chia cho $3, 4, 5$.", "Giải quyết các bài toán tìm $x \\in \\mathbb{Z}$ để phân thức nhận giá trị nguyên."]'::jsonb,
        'Mọi số chính phương khi chia cho $3$ chỉ có thể dư $0$ hoặc $1$; khi chia cho $4$ chỉ có thể dư $0$ hoặc $1$: $$n^2 \equiv 0 \text{ hoặc } 1 \pmod{4}$$',
        'Sử dụng phép chia có dư $n = kq + r$ với $0 \le r < k$, thay vào biểu thức cần chứng minh để kiểm tra từng trường hợp $r$.',
        '[{"id":"ex-2","question":"Chứng minh rằng $n^2 + 2$ không chia hết cho $4$ với mọi số nguyên $n$.","steps":["Nếu $n = 2k$ ($k \\in \\mathbb{Z}$) thì $n^2 + 2 = 4k^2 + 2$, chia $4$ dư $2$.","Nếu $n = 2k + 1$ thì $n^2 + 2 = 4k^2 + 4k + 3 = 4k(k + 1) + 3$, chia $4$ dư $3$.","Vậy trong mọi trường hợp, $n^2 + 2$ không chia hết cho $4$."]}]'::jsonb,
        TRUE
      ) RETURNING id INTO v_lesson2_id;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES
      (
        v_topic1_id, 3, 1,
        'Đồng dư thức và bài toán tìm chữ số tận cùng',
        '["Sử dụng ký hiệu đồng dư $a \\equiv b \\pmod{m}$ một cách chính xác.", "Tìm $1$ hoặc $2$ chữ số tận cùng của lũy thừa bậc lớn."]'::jsonb,
        'Nếu $a \equiv b \pmod{m}$ và $c \equiv d \pmod{m}$ thì: $$a + c \equiv b + d \pmod{m}, \quad a^k \equiv b^k \pmod{m} \; (k \in \mathbb{N}^*)$$',
        'Tìm số mũ $k$ nhỏ nhất sao cho $a^k \equiv \pm 1 \pmod{m}$ (hoặc lặp lại chu kỳ theo $\pmod{10}$, $\pmod{100}$).',
        '[{"id":"ex-3","question":"Tìm hai chữ số tận cùng của số $A = 7^{2026}$.","steps":["Ta có $7^2 = 49$, suy ra $7^4 = 49^2 = 2401 \\equiv 1 \\pmod{100}$.","Phân tích số mũ: $2026 = 4 \\cdot 506 + 2$.","Do đó $7^{2026} = (7^4)^{506} \\cdot 7^2 \\equiv 1^{506} \\cdot 49 \\equiv 49 \\pmod{100}$.","Vậy hai chữ số tận cùng của $7^{2026}$ là $49$."]}]'::jsonb,
        TRUE
      ) RETURNING id INTO v_lesson3_id;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES
      (
        v_topic1_id, 4, 1,
        'Thử thách Olympic: Phương trình nghiệm nguyên kết hợp chia hết',
        '["Giải quyết bài toán HSG cấp Thành phố kết hợp đồng dư và phân tích ước.", "Rèn luyện tư duy loại trừ và đánh giá chặn miền nghiệm."]'::jsonb,
        'Kỹ thuật đưa về dạng tích $A(x, y) \cdot B(x, y) = k$ hoặc chứng minh một biểu thức kẹp giữa hai số chính phương liên tiếp: $$m^2 < X < (m+1)^2 \implies X \text{ không thể là số chính phương.}$$',
        'Kết hợp đánh giá bất đẳng thức với điều kiện chia hết để thu hẹp tập giá trị hữu hạn của biến nguyên.',
        '[{"id":"ex-4","question":"Tìm các số nguyên dương $x, y$ thỏa mãn $2^x + 1 = y^2$.","steps":["Thử $x = 1, 2, 3$: chỉ có $x = 3$ cho $y = 3$ thỏa mãn.","Với $x \\ge 4$, $2^x \\vdots 8$ nên $y$ lẻ. Ta có $2^x = (y-1)(y+1)$.","Hai số chẵn liên tiếp $(y-1)$ và $(y+1)$ có $\\gcd = 2$, nên một thừa số chỉ chia hết cho $2$ mà không chia hết cho $4$, buộc thừa số đó bằng $2 \\implies y = 3 \\implies x = 3$ (vô lý vì $x \\ge 4$).","Vậy nghiệm duy nhất là $(x, y) = (3, 3)$."]}]'::jsonb,
        TRUE
      ) RETURNING id INTO v_lesson4_id;

    -- Thêm câu hỏi luyện tập cho bài học mức 1, 2, 3, 4
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES
      (
        v_topic1_id, v_lesson1_id, 1, 'multiple_choice',
        'Với mọi số nguyên $n$, biểu thức $M = n(n+1)(n+2)$ luôn chia hết cho số nào sau đây?',
        '[{"key":"A","text":"$4$"},{"key":"B","text":"$5$"},{"key":"C","text":"$6$"},{"key":"D","text":"$9$"}]'::jsonb,
        'C',
        'Vì $n, n+1, n+2$ là $3$ số nguyên liên tiếp nên tích của chúng luôn chia hết cho $2$ và $3$, suy ra chia hết cho $6$.',
        2.5, TRUE
      ) RETURNING id INTO v_q1_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES
      (
        v_topic1_id, v_lesson2_id, 2, 'short_answer',
        'Có bao nhiêu giá trị nguyên của $n$ để biểu thức $\dfrac{5}{n - 2}$ nhận giá trị nguyên?',
        '[]'::jsonb,
        '4',
        'Để $\dfrac{5}{n - 2} \in \mathbb{Z}$ thì $n - 2 \in \text{Ư}(5) = \{-5, -1, 1, 5\}$, suy ra $n \in \{-3, 1, 3, 7\}$. Có $4$ giá trị nguyên.',
        2.5, TRUE
      ) RETURNING id INTO v_q2_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES
      (
        v_topic1_id, v_lesson3_id, 3, 'multiple_choice',
        'Chữ số tận cùng của $2^{2025}$ là bao nhiêu?',
        '[{"key":"A","text":"$2$"},{"key":"B","text":"$4$"},{"key":"C","text":"$6$"},{"key":"D","text":"$8$"}]'::jsonb,
        'A',
        'Ta có $2^4 = 16 \equiv 6 \pmod{10}$ và $6^k \equiv 6 \pmod{10}$. Vì $2025 = 4 \cdot 506 + 1$ nên $2^{2025} = (2^4)^{506} \cdot 2 \equiv 6 \cdot 2 \equiv 2 \pmod{10}$.',
        2.5, TRUE
      ) RETURNING id INTO v_q3_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES
      (
        v_topic1_id, v_lesson4_id, 4, 'short_answer',
        'Tìm số nguyên tố $p$ duy nhất sao cho $p^2 + 2$ cũng là số nguyên tố.',
        '[]'::jsonb,
        '3',
        'Nếu $p = 3$ thì $p^2 + 2 = 11$ (số nguyên tố). Nếu $p \neq 3$ thì $p^2 \equiv 1 \pmod{3} \implies p^2 + 2 \vdots 3$ và lớn hơn $3$ (hợp số). Vậy $p = 3$.',
        2.5, TRUE
      ) RETURNING id INTO v_q4_id;

    -- Tạo 01 đề thi thử mẫu (15 phút, 10 điểm)
    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (
      v_grade7_id,
      'Đề kiểm tra thử Chuyên đề 1: Số hữu tỉ & Chia hết',
      'Đề tổng hợp 4 mức độ từ Củng cố đến Thử thách Olympic.',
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
END $seed$;
