-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH
-- Seed 014: Nạp chi tiết Chuyên đề 1 -> 5 Toán nâng cao Lớp 8 (4 mức độ + Đề thi)
-- ============================================================================

DO $seed8a$
DECLARE
  v_g8 INTEGER;
  v_t UUID;
  v_l1 UUID; v_l2 UUID; v_l3 UUID; v_l4 UUID;
  v_q1 UUID; v_q2 UUID; v_q3 UUID; v_q4 UUID;
  v_ex UUID;
BEGIN
  SELECT id INTO v_g8 FROM public.grades WHERE level = 8 LIMIT 1;
  IF v_g8 IS NULL THEN
    RAISE NOTICE 'Chưa có khối 8. Hãy chạy 013_seed_grade8_topics.sql trước.';
    RETURN;
  END IF;

  -- ==================== CHUYÊN ĐỀ 1 (LỚP 8) ====================
  SELECT id INTO v_t FROM public.topics WHERE grade_id = v_g8 AND order_index = 1 LIMIT 1;
  IF v_t IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_t) THEN
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 1, 1, 'Hằng đẳng thức bậc ba và phép nhân chia đa thức',
     '["Thuộc $7$ hằng đẳng thức đáng nhớ và áp dụng khai triển, rút gọn biểu thức.", "Thực hiện thành thạo phép chia đa thức một biến đã sắp xếp."]'::jsonb,
     '$$(a \pm b)^3 = a^3 \pm 3a^2b + 3ab^2 \pm b^3; \qquad a^3 \pm b^3 = (a \pm b)(a^2 \mp ab + b^2).$$',
     'Khi rút gọn biểu thức bậc ba, nhận diện nhanh dạng $A^3 \pm 3A^2B + 3AB^2 \pm B^3$ để thu gọn về $(A \pm B)^3$ trước khi thay số.',
     '[{"id":"g8-1-1","question":"Rút gọn biểu thức $A = (x + 1)^3 - (x - 1)^3 - 6x^2$.","steps":["Khai triển $(x+1)^3 = x^3 + 3x^2 + 3x + 1$ và $(x-1)^3 = x^3 - 3x^2 + 3x - 1$.","Trừ hai đa thức: $(x+1)^3 - (x-1)^3 = 6x^2 + 2$.","Vậy $A = 6x^2 + 2 - 6x^2 = 2$."]}]'::jsonb, TRUE) RETURNING id INTO v_l1;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 2, 1, 'Biến đổi hằng đẳng thức theo tổng và tích $(a+b, ab)$',
     '["Biểu diễn được $a^2+b^2, a^3+b^3, a^4+b^4$ qua $S = a+b$ và $P = ab$.", "Tính giá trị biểu thức đối xứng hai biến mà không cần tìm riêng $a, b$."]'::jsonb,
     '$$a^2 + b^2 = (a+b)^2 - 2ab; \qquad a^3 + b^3 = (a+b)^3 - 3ab(a+b).$$',
     'Đặt $S = a + b, P = ab$, thay vào công thức quy đổi để tính trực tiếp.',
     '[{"id":"g8-1-2","question":"Cho $a + b = 5$ và $ab = 6$. Tính $a^3 + b^3$.","steps":["Áp dụng $a^3 + b^3 = (a + b)^3 - 3ab(a + b)$.","Thay số: $a^3 + b^3 = 5^3 - 3 \\cdot 6 \\cdot 5 = 125 - 90 = 35$."]}]'::jsonb, TRUE) RETURNING id INTO v_l2;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 3, 1, 'Định lý Bézout và tìm dư trong phép chia đa thức',
     '["Nắm vững định lý Bézout về số dư khi chia $P(x)$ cho $(x - a)$.", "Tìm hệ số $a, b$ để đa thức $P(x)$ chia hết cho $(x - x_1)(x - x_2)$."]'::jsonb,
     '**Định lý Bézout**: Số dư của phép chia đa thức $P(x)$ cho nhị thức $(x - a)$ đúng bằng $P(a)$. Đặc biệt $P(x) \vdots (x - a) \iff P(a) = 0$.',
     'Viết $P(x) = Q(x) \cdot (x - x_1)(x - x_2) + (ax + b)$, sau đó thay $x = x_1$ và $x = x_2$ để lập hệ tìm $a, b$.',
     '[{"id":"g8-1-3","question":"Tìm $m$ để đa thức $P(x) = x^3 - 3x^2 + 5x + m$ chia hết cho $x - 2$.","steps":["Theo định lý Bézout, $P(x) \\vdots (x - 2) \\iff P(2) = 0$.","Tính $P(2) = 2^3 - 3 \\cdot 2^2 + 5 \\cdot 2 + m = 8 - 12 + 10 + m = 6 + m$.","Cho $6 + m = 0 \\implies m = -6$."]}]'::jsonb, TRUE) RETURNING id INTO v_l3;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 4, 1, 'Thử thách Olympic: Hằng đẳng thức bậc n và đa thức chia hết nâng cao',
     '["Vận dụng khai triển $a^n - b^n$ và $a^{2k+1} + b^{2k+1}$ chứng minh chia hết.", "Xác định đa thức dư bậc cao khi chia cho $(x^2 - 1)$ hoặc $(x^2 + 1)$."]'::jsonb,
     'Với mọi $n \in \mathbb{N}^*$: $(a^n - b^n) \vdots (a - b)$ ($a \neq b$). Với $n$ lẻ: $(a^n + b^n) \vdots (a + b)$.',
     'Thay $x = 1, x = -1$ hoặc tách $x^n - 1$ làm nhân tử để hạ bậc đa thức bị chia.',
     '[{"id":"g8-1-4","question":"Tìm đa thức dư khi chia $P(x) = x^{2025} + x^{2024} + 1$ cho $x^2 - 1$.","steps":["Vì đa thức chia bậc $2$ nên đa thức dư có dạng $R(x) = ax + b$.","Viết $P(x) = Q(x)(x^2 - 1) + ax + b$.","Thay $x = 1$: $P(1) = 1 + 1 + 1 = 3 \\implies a + b = 3$.","Thay $x = -1$: $P(-1) = -1 + 1 + 1 = 1 \\implies -a + b = 1$.","Giải hệ thu được $a = 1, b = 2$. Vậy dư là $x + 2$."]}]'::jsonb, TRUE) RETURNING id INTO v_l4;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l1, 1, 'short_answer', 'Hệ số của $x^2$ trong khai triển $(x + 2)^3$ bằng bao nhiêu?', '[]'::jsonb, '6', '$(x + 2)^3 = x^3 + 6x^2 + 12x + 8$, hệ số của $x^2$ là $6$.', 2.5, TRUE) RETURNING id INTO v_q1;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l2, 2, 'short_answer', 'Cho $a + b = 5$ và $ab = 6$. Giá trị của $a^3 + b^3$ bằng bao nhiêu?', '[]'::jsonb, '35', '$a^3 + b^3 = (a+b)^3 - 3ab(a+b) = 125 - 90 = 35$.', 2.5, TRUE) RETURNING id INTO v_q2;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l3, 3, 'short_answer', 'Số dư của phép chia đa thức $P(x) = x^3 - 2x + 5$ cho $(x - 2)$ là bao nhiêu?', '[]'::jsonb, '9', 'Theo định lý Bézout, số dư là $P(2) = 2^3 - 2(2) + 5 = 9$.', 2.5, TRUE) RETURNING id INTO v_q3;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l4, 4, 'short_answer', 'Cho $x^2 + y^2 = 10$ và $xy = 3$. Giá trị của $(x - y)^2$ bằng bao nhiêu?', '[]'::jsonb, '4', '$(x - y)^2 = x^2 + y^2 - 2xy = 10 - 6 = 4$.', 2.5, TRUE) RETURNING id INTO v_q4;

    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (v_g8, 'Đề kiểm tra thử Lớp 8 – CĐ 1: Đa thức & Hằng đẳng thức', 'Đề tổng hợp 4 mức độ Chuyên đề 1 Toán 8.', 15, 10.0, TRUE) RETURNING id INTO v_ex;
    INSERT INTO public.exam_questions (exam_id, question_id, order_index, points) VALUES (v_ex, v_q1, 1, 2.5), (v_ex, v_q2, 2, 2.5), (v_ex, v_q3, 3, 2.5), (v_ex, v_q4, 4, 2.5);
  END IF;

  -- ==================== CHUYÊN ĐỀ 2 (LỚP 8) ====================
  SELECT id INTO v_t FROM public.topics WHERE grade_id = v_g8 AND order_index = 2 LIMIT 1;
  IF v_t IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_t) THEN
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 1, 1, 'Phân tích đa thức bằng nhóm hạng tử và tách hạng tử bậc hai',
     '["Phân tích nhanh tam thức $ax^2 + bx + c$ thành nhân tử.", "Phối hợp các phương pháp cơ bản không bỏ sót nhân tử."]'::jsonb,
     '$ax^2 + bx + c$: tách $bx = b_1 x + b_2 x$ sao cho $b_1 \cdot b_2 = a \cdot c$.',
     'Tìm hai số có tổng bằng $b$ và tích bằng $ac$ rồi nhóm $2$ cặp.',
     '[{"id":"g8-2-1","question":"Phân tích $2x^2 - 5x + 2$ thành nhân tử.","steps":["Tích $a \\cdot c = 4$, tổng $b = -5 \\implies$ tách $-5x = -4x - x$.","$2x^2 - 4x - x + 2 = 2x(x - 2) - (x - 2) = (x - 2)(2x - 1)$."]}]'::jsonb, TRUE) RETURNING id INTO v_l1;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 2, 1, 'Kỹ thuật thêm bớt tạo hiệu hai bình phương cho đa thức bậc 4',
     '["Thành thạo phân tích $x^4 + x^2 + 1$ và $x^4 + 4a^4$.", "Ứng dụng phân tích đa thức để chứng minh hợp số."]'::jsonb,
     '$$x^4 + x^2 + 1 = (x^2 + 1)^2 - x^2 = (x^2 - x + 1)(x^2 + x + 1).$$',
     'Thêm và bớt $x^2$ (hoặc $2ax^2$) để xuất hiện bình phương đủ.',
     '[{"id":"g8-2-2","question":"Phân tích $x^4 + 64$ thành nhân tử.","steps":["Thêm bớt $16x^2$: $x^4 + 16x^2 + 64 - 16x^2 = (x^2 + 8)^2 - (4x)^2$.","Suy ra $(x^2 - 4x + 8)(x^2 + 4x + 8)$."]}]'::jsonb, TRUE) RETURNING id INTO v_l2;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 3, 1, 'Phương pháp hệ số bất định và đặt ẩn phụ bậc 4',
     '["Giải quyết đa thức bậc $4$ không có nghiệm hữu tỉ bằng đồng nhất hệ số.", "Đặt ẩn phụ $t = x^2 + ax + b$ cho biểu thức đối xứng."]'::jsonb,
     'Giả sử $x^4 + ax^3 + bx^2 + cx + d = (x^2 + px + q)(x^2 + rx + s)$, khai triển vế phải và đồng nhất hệ số từng bậc của $x$.',
     'Thử các cặp ước nguyên của hệ số tự do $d$ cho $q$ và $s$.',
     '[{"id":"g8-2-3","question":"Giải phương trình $(x^2 + 2x)^2 - 2(x^2 + 2x) - 3 = 0$.","steps":["Đặt $t = x^2 + 2x$, ta có $t^2 - 2t - 3 = 0 \\iff (t - 3)(t + 1) = 0$.","Với $t = -1$: $x^2 + 2x + 1 = 0 \\iff x = -1$.","Với $t = 3$: $x^2 + 2x - 3 = 0 \\iff (x - 1)(x + 3) = 0 \\implies x \\in \\{1, -3\\}$."]}]'::jsonb, TRUE) RETURNING id INTO v_l3;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 4, 1, 'Thử thách Olympic: Đa thức đối xứng và hoán vị vòng quanh',
     '["Phân tích đa thức $3$ biến dạng $a^3+b^3+c^3-3abc$ và $(a+b+c)^3 - a^3 - b^3 - c^3$.", "Sử dụng phép thử nghiệm đa thức để tìm nhân tử $(a - b)$."]'::jsonb,
     '$$(a + b + c)^3 - a^3 - b^3 - c^3 = 3(a + b)(b + c)(c + a).$$',
     'Coi đa thức như đa thức một biến theo $a$, thử $a = -b$ để phát hiện nhân tử $(a + b)$.',
     '[{"id":"g8-2-4","question":"Phân tích $P = (a + b + c)^3 - a^3 - b^3 - c^3$ thành nhân tử.","steps":["Nhóm $(a+b+c)^3 - a^3 = (b+c)[(a+b+c)^2 + a(a+b+c) + a^2]$.","Tương tự, $-(b^3+c^3) = -(b+c)(b^2-bc+c^2)$.","Đặt $(b+c)$ chung và rút gọn trong ngoặc được $3(a+b)(a+c)$.","Vậy $P = 3(a+b)(b+c)(c+a)$."]}]'::jsonb, TRUE) RETURNING id INTO v_l4;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l1, 1, 'multiple_choice', 'Đa thức $x^2 - 5x + 6$ phân tích thành nhân tử là:', '[{"key":"A","text":"$(x - 2)(x - 3)$"},{"key":"B","text":"$(x + 2)(x + 3)$"},{"key":"C","text":"$(x - 1)(x - 6)$"},{"key":"D","text":"$(x + 1)(x - 6)$"}]'::jsonb, 'A', '$x^2 - 2x - 3x + 6 = (x - 2)(x - 3)$.', 2.5, TRUE) RETURNING id INTO v_q1;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l2, 2, 'multiple_choice', 'Phân tích $x^4 + x^2 + 1$ thành nhân tử ta được:', '[{"key":"A","text":"$(x^2+1)(x^2-1)$"},{"key":"B","text":"$(x^2+x+1)(x^2-x+1)$"},{"key":"C","text":"$(x^2+2x+1)(x^2-2x+1)$"},{"key":"D","text":"$(x^2+1)^2$"}]'::jsonb, 'B', '$x^4 + 2x^2 + 1 - x^2 = (x^2 + 1)^2 - x^2 = (x^2 - x + 1)(x^2 + x + 1)$.', 2.5, TRUE) RETURNING id INTO v_q2;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l3, 3, 'short_answer', 'Tổng các nghiệm phân biệt của phương trình $(x^2 + 2x)^2 - 2(x^2 + 2x) - 3 = 0$ bằng bao nhiêu?', '[]'::jsonb, '-3', 'Nghiệm là $x \in \{-3, -1, 1\}$. Tổng các nghiệm là $-3 + (-1) + 1 = -3$.', 2.5, TRUE) RETURNING id INTO v_q3;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l4, 4, 'multiple_choice', 'Biểu thức $a^2(b - c) + b^2(c - a) + c^2(a - b)$ bằng:', '[{"key":"A","text":"$(a-b)(b-c)(c-a)$"},{"key":"B","text":"$(a+b)(b+c)(c+a)$"},{"key":"C","text":"$-(a-b)(b-c)(c-a)$"},{"key":"D","text":"$3abc$"}]'::jsonb, 'C', 'Thay $a=b, b=c, c=a$ và kiểm tra dấu của $a^2b$ cho thấy kết quả là $-(a-b)(b-c)(c-a)$.', 2.5, TRUE) RETURNING id INTO v_q4;

    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (v_g8, 'Đề kiểm tra thử Lớp 8 – CĐ 2: Phân tích đa thức nâng cao', 'Đề tổng hợp 4 mức độ Chuyên đề 2 Toán 8.', 15, 10.0, TRUE) RETURNING id INTO v_ex;
    INSERT INTO public.exam_questions (exam_id, question_id, order_index, points) VALUES (v_ex, v_q1, 1, 2.5), (v_ex, v_q2, 2, 2.5), (v_ex, v_q3, 3, 2.5), (v_ex, v_q4, 4, 2.5);
  END IF;

  -- ==================== CHUYÊN ĐỀ 3 (LỚP 8) ====================
  SELECT id INTO v_t FROM public.topics WHERE grade_id = v_g8 AND order_index = 3 LIMIT 1;
  IF v_t IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_t) THEN
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 1, 1, 'Điều kiện xác định và rút gọn phân thức đại số',
     '["Tìm đúng ĐKXĐ của phân thức $\\dfrac{A(x)}{B(x)}$ là $B(x) \\neq 0$.", "Phân tích tử và mẫu thành nhân tử để rút gọn phân thức."]'::jsonb,
     '$$\dfrac{A}{B} = \dfrac{A : M}{B : M} \quad (M \neq 0, B \neq 0).$$',
     'Luôn tìm ĐKXĐ trước khi rút gọn và đối chiếu nghiệm ở bước cuối.',
     '[{"id":"g8-3-1","question":"Rút gọn phân thức $P = \\dfrac{x^2 - 4}{x^2 - 4x + 4}$ ($x \\neq 2$).","steps":["Tử thức: $(x-2)(x+2)$. Mẫu thức: $(x-2)^2$.","Chia cả tử và mẫu cho $(x-2)$ được $P = \\dfrac{x+2}{x-2}$."]}]'::jsonb, TRUE) RETURNING id INTO v_l1;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 2, 1, 'Quy đồng mẫu thức nhiều phân thức và cộng trừ phân thức',
     '["Tìm mẫu thức chung (MTC) nhanh bằng phân tích đa thức.", "Thành thạo quy tắc đổi dấu $\\dfrac{A}{-B} = \\dfrac{-A}{B}$."]'::jsonb,
     'Đổi dấu cả tử và mẫu: $\dfrac{A}{B - C} = \dfrac{-A}{C - B}$.',
     'Phân tích các mẫu thành nhân tử, đổi dấu nếu hai mẫu đối nhau rồi tìm MTC.',
     '[{"id":"g8-3-2","question":"Rút gọn $Q = \\dfrac{1}{x(x+1)} + \\dfrac{1}{(x+1)(x+2)}$.","steps":["MTC là $x(x+1)(x+2)$.","Quy đồng: $Q = \\dfrac{x+2 + x}{x(x+1)(x+2)} = \\dfrac{2(x+1)}{x(x+1)(x+2)} = \\dfrac{2}{x(x+2)}$."]}]'::jsonb, TRUE) RETURNING id INTO v_l2;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 3, 1, 'Tìm giá trị nguyên của x để phân thức nhận giá trị nguyên',
     '["Biết chia tử cho mẫu để tách phần nguyên $Q(x) + \\dfrac{r}{B(x)}$.", "Xét ước nguyên của phần dư $r$ và đối chiếu ĐKXĐ."]'::jsonb,
     'Nếu $\dfrac{A(x)}{B(x)} = Q(x) + \dfrac{r}{B(x)}$ với $Q(x) \in \mathbb{Z}$ khi $x \in \mathbb{Z}$, thì phân thức nguyên $\iff B(x) \in \text{Ư}(r)$.',
     'Thực hiện phép chia đa thức $A(x)$ cho $B(x)$ hoặc tách tử theo mẫu.',
     '[{"id":"g8-3-3","question":"Tìm $x \\in \\mathbb{Z}$ để $M = \\dfrac{x^2 + 2x + 5}{x + 1}$ nhận giá trị nguyên.","steps":["Viết $M = \\dfrac{(x+1)^2 + 4}{x + 1} = (x + 1) + \\dfrac{4}{x + 1}$.","Để $M \\in \\mathbb{Z}$ thì $x + 1 \\in \\text{Ư}(4) = \\{\\pm 1, \\pm 2, \\pm 4\\}$.","Có $6$ giá trị nguyên của $x$ thỏa mãn."]}]'::jsonb, TRUE) RETURNING id INTO v_l3;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 4, 1, 'Thử thách Olympic: Rút gọn phân thức hữu tỉ có điều kiện ràng buộc',
     '["Biến đổi biểu thức từ điều kiện $abc = 1$ hoặc $a + b + c = 0$.", "Ứng dụng hằng đẳng thức bậc $3$ và tách phân thức."]'::jsonb,
     'Khi có $abc = 1$, thay $1 = abc$ vào một hoặc hai phân thức để đưa về cùng mẫu.',
     'Giữ nguyên phân thức đầu, nhân cả tử và mẫu của phân thức thứ hai với $a$, phân thức thứ ba với $ab$.',
     '[{"id":"g8-3-4","question":"Cho $abc = 1$. Tính $S = \\dfrac{1}{1 + a + ab} + \\dfrac{1}{1 + b + bc} + \\dfrac{1}{1 + c + ca}$.","steps":["Nhân tử mẫu phân thức 2 với $a$: $\\dfrac{a}{a + ab + abc} = \\dfrac{a}{a + ab + 1}$.","Thay $1 = abc$ ở phân thức 3 và rút gọn với $c$ (nhân $ab$): $\\dfrac{ab}{ab + abc + a^2bc} = \\dfrac{ab}{ab + 1 + a}$.","Cộng $3$ phân thức cùng mẫu: $S = \\dfrac{1 + a + ab}{1 + a + ab} = 1$."]}]'::jsonb, TRUE) RETURNING id INTO v_l4;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l1, 1, 'multiple_choice', 'Điều kiện xác định của phân thức $\dfrac{x + 1}{x^2 - 9}$ là:', '[{"key":"A","text":"$x \\neq 3$"},{"key":"B","text":"$x \\neq \\pm 3$"},{"key":"C","text":"$x \\neq -1$"},{"key":"D","text":"$x \\neq 9$"}]'::jsonb, 'B', '$x^2 - 9 \neq 0 \iff x \neq \pm 3$.', 2.5, TRUE) RETURNING id INTO v_q1;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l2, 2, 'short_answer', 'Giá trị của biểu thức $P = \dfrac{x^2 - 4}{x^2 - 4x + 4}$ tại $x = 4$ bằng bao nhiêu?', '[]'::jsonb, '3', 'Rút gọn $P = \dfrac{x+2}{x-2}$. Tại $x = 4$, $P = \dfrac{6}{2} = 3$.', 2.5, TRUE) RETURNING id INTO v_q2;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l3, 3, 'short_answer', 'Có bao nhiêu giá trị nguyên của $x$ để $\dfrac{x^2 + 2x + 5}{x + 1}$ nhận giá trị nguyên?', '[]'::jsonb, '6', '$x + 1 \in \text{Ư}(4) = \{\pm 1, \pm 2, \pm 4\}$, có $6$ giá trị.', 2.5, TRUE) RETURNING id INTO v_q3;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l4, 4, 'multiple_choice', 'Với $abc = 1$ (các mẫu khác $0$), giá trị của $\dfrac{1}{1+a+ab} + \dfrac{1}{1+b+bc} + \dfrac{1}{1+c+ca}$ là:', '[{"key":"A","text":"$0$"},{"key":"B","text":"$1$"},{"key":"C","text":"$3$"},{"key":"D","text":"$-1$"}]'::jsonb, 'B', 'Đưa về cùng mẫu $1 + a + ab$, tử số cũng là $1 + a + ab$, kết quả bằng $1$.', 2.5, TRUE) RETURNING id INTO v_q4;

    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (v_g8, 'Đề kiểm tra thử Lớp 8 – CĐ 3: Phân thức đại số', 'Đề tổng hợp 4 mức độ Chuyên đề 3 Toán 8.', 15, 10.0, TRUE) RETURNING id INTO v_ex;
    INSERT INTO public.exam_questions (exam_id, question_id, order_index, points) VALUES (v_ex, v_q1, 1, 2.5), (v_ex, v_q2, 2, 2.5), (v_ex, v_q3, 3, 2.5), (v_ex, v_q4, 4, 2.5);
  END IF;

  -- ==================== CHUYÊN ĐỀ 4 (LỚP 8) ====================
  SELECT id INTO v_t FROM public.topics WHERE grade_id = v_g8 AND order_index = 4 LIMIT 1;
  IF v_t IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_t) THEN
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 1, 1, 'Phương trình tích $A(x) \cdot B(x) = 0$',
     '["Giải thành thạo phương trình tích và đưa phương trình bậc hai về dạng tích."]'::jsonb,
     '$$A(x) \cdot B(x) = 0 \iff A(x) = 0 \text{ hoặc } B(x) = 0.$$',
     'Chuyển tất cả về một vế bằng $0$ rồi phân tích thành nhân tử.',
     '[{"id":"g8-4-1","question":"Giải phương trình $(2x - 6)(x + 4) = 0$.","steps":["$2x - 6 = 0 \\implies x = 3$ hoặc $x + 4 = 0 \\implies x = -4$."]}]'::jsonb, TRUE) RETURNING id INTO v_l1;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 2, 1, 'Phương trình chứa ẩn ở mẫu thức',
     '["Nhớ tìm ĐKXĐ trước khi khử mẫu và loại nghiệm ngoại lai ở bước kết luận."]'::jsonb,
     'Bước 1: Tìm ĐKXĐ. Bước 2: Quy đồng và khử mẫu. Bước 3: Giải phương trình nhận được. Bước 4: Đối chiếu ĐKXĐ.',
     'Kiểm tra kỹ xem nghiệm tìm được có làm mẫu nào bằng $0$ hay không.',
     '[{"id":"g8-4-2","question":"Giải phương trình $\\dfrac{x + 1}{x - 1} = 2$.","steps":["ĐKXĐ: $x \\neq 1$.","Khử mẫu: $x + 1 = 2(x - 1) \\iff x + 1 = 2x - 2 \\iff x = 3$ (thỏa mãn)."]}]'::jsonb, TRUE) RETURNING id INTO v_l2;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 3, 1, 'Phương trình bậc cao đưa về bậc hai bằng ẩn phụ',
     '["Giải phương trình trùng phương $ax^4 + bx^2 + c = 0$ và phương trình đối xứng bậc $4$."]'::jsonb,
     'Đặt $t = x^2 \ge 0$ để giải phương trình trùng phương.',
     'Với phương trình $(x+a)(x+b)(x+c)(x+d) = m$, ghép cặp có tổng bằng nhau để đặt ẩn phụ.',
     '[{"id":"g8-4-3","question":"Giải phương trình $x^4 - 5x^2 + 4 = 0$.","steps":["Đặt $t = x^2 \\ge 0$: $t^2 - 5t + 4 = 0 \\iff (t-1)(t-4) = 0$.","Suy ra $x^2 = 1 \\implies x = \\pm 1$ và $x^2 = 4 \\implies x = \\pm 2$."]}]'::jsonb, TRUE) RETURNING id INTO v_l3;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 4, 1, 'Thử thách Olympic: Phương trình đối xứng bậc 4 và phương trình vô tỉ cơ bản',
     '["Giải phương trình dạng $ax^4 + bx^3 + cx^2 + bx + a = 0$ bằng cách chia $x^2$ và đặt $t = x + \\dfrac{1}{x}$."]'::jsonb,
     'Nếu $t = x + \dfrac{1}{x}$ thì $x^2 + \dfrac{1}{x^2} = t^2 - 2$ và $|t| \ge 2$.',
     'Kiểm tra $x = 0$ không phải nghiệm rồi chia hai vế cho $x^2$.',
     '[{"id":"g8-4-4","question":"Giải phương trình $x^4 - 3x^3 + 4x^2 - 3x + 1 = 0$.","steps":["Vì $x = 0$ không là nghiệm, chia hai vế cho $x^2$: $(x^2 + \\dfrac{1}{x^2}) - 3(x + \\dfrac{1}{x}) + 4 = 0$.","Đặt $t = x + \\dfrac{1}{x}$, ta được $(t^2 - 2) - 3t + 4 = 0 \\iff t^2 - 3t + 2 = 0 \\iff t \\in \\{1, 2\\}$.","Vì $|t| \\ge 2$ nên loại $t = 1$. Với $t = 2 \\implies x = 1$."]}]'::jsonb, TRUE) RETURNING id INTO v_l4;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l1, 1, 'short_answer', 'Tổng các nghiệm của phương trình $(2x - 6)(x + 4) = 0$ bằng bao nhiêu?', '[]'::jsonb, '-1', 'Nghiệm là $x = 3$ và $x = -4$, tổng bằng $3 + (-4) = -1$.', 2.5, TRUE) RETURNING id INTO v_q1;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l2, 2, 'short_answer', 'Nghiệm của phương trình $\dfrac{x + 1}{x - 1} = 2$ là bao nhiêu?', '[]'::jsonb, '3', 'ĐKXĐ $x \neq 1$. $x + 1 = 2x - 2 \implies x = 3$.', 2.5, TRUE) RETURNING id INTO v_q2;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l3, 3, 'multiple_choice', 'Phương trình $\dfrac{x}{x - 2} - \dfrac{2}{x - 2} = 2$ có tập nghiệm là:', '[{"key":"A","text":"$\\{2\\}$"},{"key":"B","text":"$\\{0\\}$"},{"key":"C","text":"$\\mathbb{R} \\setminus \\{2\\}$"},{"key":"D","text":"$\\varnothing$"}]'::jsonb, 'D', 'Với $x \neq 2$, vế trái bằng $\dfrac{x-2}{x-2} = 1 \neq 2$, nên phương trình vô nghiệm.', 2.5, TRUE) RETURNING id INTO v_q3;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l4, 4, 'short_answer', 'Phương trình $x^4 - 5x^2 + 4 = 0$ có tất cả bao nhiêu nghiệm thực?', '[]'::jsonb, '4', '$(x^2 - 1)(x^2 - 4) = 0 \implies x \in \{-2, -1, 1, 2\}$, có $4$ nghiệm.', 2.5, TRUE) RETURNING id INTO v_q4;

    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (v_g8, 'Đề kiểm tra thử Lớp 8 – CĐ 4: Phương trình bậc nhất & bậc cao', 'Đề tổng hợp 4 mức độ Chuyên đề 4 Toán 8.', 15, 10.0, TRUE) RETURNING id INTO v_ex;
    INSERT INTO public.exam_questions (exam_id, question_id, order_index, points) VALUES (v_ex, v_q1, 1, 2.5), (v_ex, v_q2, 2, 2.5), (v_ex, v_q3, 3, 2.5), (v_ex, v_q4, 4, 2.5);
  END IF;

  -- ==================== CHUYÊN ĐỀ 5 (LỚP 8) ====================
  SELECT id INTO v_t FROM public.topics WHERE grade_id = v_g8 AND order_index = 5 LIMIT 1;
  IF v_t IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_t) THEN
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 1, 1, 'Bất phương trình bậc nhất một ẩn và biểu diễn tập nghiệm',
     '["Nhớ quy tắc nhân/chia với số âm phải đổi chiều bất đẳng thức."]'::jsonb,
     'Nếu $c < 0$ và $a < b$ thì $ac > bc$.',
     'Chuyển ẩn về một vế, chia hệ số của ẩn và chú ý dấu của hệ số đó.',
     '[{"id":"g8-5-1","question":"Tìm số nguyên dương $x$ thỏa mãn $2x - 5 < 3$.","steps":["$2x < 8 \\iff x < 4$. Vì $x$ nguyên dương nên $x \\in \\{1, 2, 3\\}$."]}]'::jsonb, TRUE) RETURNING id INTO v_l1;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 2, 1, 'Bất đẳng thức Cô-si (AM-GM) cho 2 số không âm',
     '["Vận dụng thành thạo $a + b \\ge 2\\sqrt{ab}$ và dạng hệ quả $(a+b)^2 \\ge 4ab$."]'::jsonb,
     'Với $a, b \ge 0$: $$a + b \ge 2\sqrt{ab} \quad \text{và} \quad ab \le \dfrac{(a+b)^2}{4}.$$ Dấu bằng khi $a = b$.',
     'Áp dụng trực tiếp để khử biến ở tích hoặc giữ tổng cố định tìm GTLN của tích.',
     '[{"id":"g8-5-2","question":"Cho $a, b > 0$ và $a + b = 6$. Tìm giá trị lớn nhất của $P = ab$.","steps":["Áp dụng AM-GM: $ab \\le \\dfrac{(a+b)^2}{4} = \\dfrac{36}{4} = 9$.","Dấu bằng xảy ra khi $a = b = 3$."]}]'::jsonb, TRUE) RETURNING id INTO v_l2;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 3, 1, 'Bất đẳng thức Bunyakovsky (Cauchy-Schwarz) cho 2 cặp số',
     '["Áp dụng $(a^2+b^2)(x^2+y^2) \\ge (ax+by)^2$ để tìm cực trị bậc nhất theo bậc hai."]'::jsonb,
     '$$(a^2 + b^2)(x^2 + y^2) \ge (ax + by)^2, \quad \text{dấu bằng khi } \dfrac{x}{a} = \dfrac{y}{b}.$$',
     'Tách biểu thức tuyến tính thành $a \cdot x + b \cdot y$ để ghép với giả thiết $x^2 + y^2$.',
     '[{"id":"g8-5-3","question":"Cho $x^2 + y^2 = 5$. Tìm giá trị lớn nhất của $S = x + 2y$.","steps":["Áp dụng Bunyakovsky: $(x + 2y)^2 \\le (1^2 + 2^2)(x^2 + y^2) = 5 \\cdot 5 = 25$.","Suy ra $S \\le 5$. Dấu bằng khi $x = 1, y = 2$."]}]'::jsonb, TRUE) RETURNING id INTO v_l3;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 4, 1, 'Thử thách Olympic: Kỹ thuật chọn điểm rơi trong AM-GM và Cauchy-Schwarz dạng phân thức',
     '["Sử dụng bất đẳng thức cộng mẫu $\\dfrac{a^2}{x} + \\dfrac{b^2}{y} \\ge \\dfrac{(a+b)^2}{x+y}$ và kỹ thuật tách ghép điểm rơi."]'::jsonb,
     'Với $x, y > 0$: $$\dfrac{a^2}{x} + \dfrac{b^2}{y} \ge \dfrac{(a+b)^2}{x+y}; \qquad \dfrac{1}{x} + \dfrac{1}{y} \ge \dfrac{4}{x + y}.$$',
     'Khi điều kiện cho $x \ge k$, dự đoán điểm rơi tại biên $x = k$ rồi tách hệ số phù hợp trước khi dùng AM-GM.',
     '[{"id":"g8-5-4","question":"Cho $x > 0, y > 0$ và $x + y = 2$. Tìm GTNN của $P = \\dfrac{1}{x} + \\dfrac{1}{y}$.","steps":["Áp dụng BĐT cộng mẫu: $\\dfrac{1}{x} + \\dfrac{1}{y} \\ge \\dfrac{(1+1)^2}{x+y} = \\dfrac{4}{2} = 2$.","Dấu bằng xảy ra khi $x = y = 1$."]}]'::jsonb, TRUE) RETURNING id INTO v_l4;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l1, 1, 'short_answer', 'Có bao nhiêu số nguyên dương $x$ thỏa mãn $2x - 5 < 3$?', '[]'::jsonb, '3', '$x < 4$ và $x \in \mathbb{N}^* \implies x \in \{1, 2, 3\}$, có $3$ số.', 2.5, TRUE) RETURNING id INTO v_q1;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l2, 2, 'short_answer', 'Với $x > 0$, giá trị nhỏ nhất của $A = x + \dfrac{4}{x}$ bằng bao nhiêu?', '[]'::jsonb, '4', 'Theo AM-GM: $x + \dfrac{4}{x} \ge 2\sqrt{x \cdot \dfrac{4}{x}} = 4$ (đạt tại $x = 2$).', 2.5, TRUE) RETURNING id INTO v_q2;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l2, 3, 'short_answer', 'Cho $a, b > 0$ và $a + b = 6$. Giá trị lớn nhất của $ab$ bằng bao nhiêu?', '[]'::jsonb, '9', '$ab \le \dfrac{(a+b)^2}{4} = 9$ (đạt tại $a = b = 3$).', 2.5, TRUE) RETURNING id INTO v_q3;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l3, 4, 'short_answer', 'Cho $x^2 + y^2 = 5$. Giá trị lớn nhất của biểu thức $S = x + 2y$ bằng bao nhiêu?', '[]'::jsonb, '5', '$(x + 2y)^2 \le (1^2 + 2^2)(x^2 + y^2) = 25 \implies S \le 5$.', 2.5, TRUE) RETURNING id INTO v_q4;

    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (v_g8, 'Đề kiểm tra thử Lớp 8 – CĐ 5: Bất đẳng thức & Cực trị', 'Đề tổng hợp 4 mức độ Chuyên đề 5 Toán 8.', 15, 10.0, TRUE) RETURNING id INTO v_ex;
    INSERT INTO public.exam_questions (exam_id, question_id, order_index, points) VALUES (v_ex, v_q1, 1, 2.5), (v_ex, v_q2, 2, 2.5), (v_ex, v_q3, 3, 2.5), (v_ex, v_q4, 4, 2.5);
  END IF;
END $seed8a$;
