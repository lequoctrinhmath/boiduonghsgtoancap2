-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH
-- Seed 005: Nạp Chuyên đề 3 Lớp 7 - Tìm x và biểu thức đại số (4 mức độ + Đề thi thử)
-- ============================================================================

DO $seed3$
DECLARE
  v_grade7_id INTEGER;
  v_topic3_id UUID;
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
  SELECT id INTO v_topic3_id FROM public.topics WHERE grade_id = v_grade7_id AND order_index = 3 LIMIT 1;

  IF v_topic3_id IS NULL THEN
    RAISE NOTICE 'Chưa có chuyên đề 3 lớp 7. Hãy chạy 002_seed_grade7_topics.sql trước.';
    RETURN;
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_topic3_id) THEN
    -- MỨC 1: CỦNG CỐ KIẾN THỨC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic3_id, 1, 1,
      'Tìm x chứa phân số và dấu giá trị tuyệt đối cơ bản',
      '["Thành thạo quy tắc chuyển vế đổi dấu và quy đồng mẫu số tìm x.", "Nắm vững định nghĩa giá trị tuyệt đối $|A| = B$ ($B \\ge 0$) để giải phương trình cơ bản."]'::jsonb,
      'Với $B \ge 0$, ta có: $$|A| = B \iff A = B \text{ hoặc } A = -B.$$ Nếu $B < 0$ thì phương trình $|A| = B$ vô nghiệm.',
      'Bước 1: Cô lập biểu thức chứa $|A|$ về một vế. Bước 2: Kiểm tra điều kiện không âm của vế còn lại rồi chia $2$ trường hợp.',
      '[{"id":"ex-3-1","question":"Tìm $x$ biết $\\left|2x - \\dfrac{1}{3}\\right| - \\dfrac{2}{3} = 1$.","steps":["Chuyển vế: $\\left|2x - \\dfrac{1}{3}\\right| = 1 + \\dfrac{2}{3} = \\dfrac{5}{3} > 0$.","Trường hợp 1: $2x - \\dfrac{1}{3} = \\dfrac{5}{3} \\implies 2x = 2 \\implies x = 1$.","Trường hợp 2: $2x - \\dfrac{1}{3} = -\\dfrac{5}{3} \\implies 2x = -\\dfrac{4}{3} \\implies x = -\\dfrac{2}{3}$.","Vậy $x \\in \\left\\{1; -\\dfrac{2}{3}\\right\\}$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson1_id;

    -- MỨC 2: VẬN DỤNG NÂNG CAO
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic3_id, 2, 1,
      'Phương trình dạng tích và rút gọn biểu thức có quy luật (Sai phân)',
      '["Biết đưa bài toán tìm $x$ về dạng tích $A(x) \\cdot B(x) = 0$.", "Sử dụng kỹ thuật tách phân số $\\dfrac{k}{n(n+k)} = \\dfrac{1}{n} - \\dfrac{1}{n+k}$ để rút gọn tổng."]'::jsonb,
      'Công thức sai phân cơ bản: $$\dfrac{1}{n(n+1)} = \dfrac{1}{n} - \dfrac{1}{n+1}; \quad \dfrac{k}{n(n+k)} = \dfrac{1}{n} - \dfrac{1}{n+k}.$$',
      'Khi gặp dãy phân số có mẫu là tích các số cách đều nhau $k$ đơn vị, nhân hoặc tách tử số đúng bằng $k$ để triệt tiêu liên tiếp (khử liên hoàn).',
      '[{"id":"ex-3-2","question":"Tìm $x$ biết $\\dfrac{1}{1 \\cdot 3} + \\dfrac{1}{3 \\cdot 5} + \\dfrac{1}{5 \\cdot 7} + \\dots + \\dfrac{1}{19 \\cdot 21} = \\dfrac{x}{21}$.","steps":["Đặt $S = \\dfrac{1}{1 \\cdot 3} + \\dfrac{1}{3 \\cdot 5} + \\dots + \\dfrac{1}{19 \\cdot 21}$.","Nhân $2$ hai vế: $2S = \\dfrac{2}{1 \\cdot 3} + \\dfrac{2}{3 \\cdot 5} + \\dots + \\dfrac{2}{19 \\cdot 21} = \\left(1 - \\dfrac{1}{3}\\right) + \\left(\\dfrac{1}{3} - \\dfrac{1}{5}\\right) + \\dots + \\left(\\dfrac{1}{19} - \\dfrac{1}{21}\\right)$.","Rút gọn: $2S = 1 - \\dfrac{1}{21} = \\dfrac{20}{21} \\implies S = \\dfrac{10}{21}$.","Suy ra $\\dfrac{x}{21} = \\dfrac{10}{21} \\implies x = 10$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson2_id;

    -- MỨC 3: HỌC SINH GIỎI
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic3_id, 3, 1,
      'Tìm x chứa nhiều dấu giá trị tuyệt đối và tính giá trị biểu thức',
      '["Giải phương trình dạng $|x - a| + |x - b| = c$ bằng phương pháp lập bảng xét dấu.", "Biết thay giá trị hoặc biến đổi điều kiện để tính giá trị biểu thức đại số."]'::jsonb,
      'Bất đẳng thức giá trị tuyệt đối: $$|A| + |B| \ge |A + B|, \quad \text{dấu bằng xảy ra khi } A \cdot B \ge 0.$$',
      'Bước 1: Tìm nghiệm các biểu thức trong dấu giá trị tuyệt đối để chia trục số thành các khoảng. Bước 2: Phá dấu giá trị tuyệt đối trên từng khoảng và đối chiếu điều kiện.',
      '[{"id":"ex-3-3","question":"Tìm $x$ biết $|x - 2| + |x - 5| = 3$.","steps":["Áp dụng bất đẳng thức $|A| + |B| \\ge |A + B|$ với $A = x - 2$ và $B = 5 - x$:","Ta có $|x - 2| + |x - 5| = |x - 2| + |5 - x| \\ge |(x - 2) + (5 - x)| = |3| = 3$.","Dấu bằng xảy ra khi và chỉ khi $(x - 2)(5 - x) \\ge 0 \\iff 2 \\le x \\le 5$.","Vậy nghiệm của phương trình là $2 \\le x \\le 5$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson3_id;

    -- MỨC 4: THỬ THÁCH OLYMPIC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic3_id, 4, 1,
      'Thử thách Olympic: Phương trình phân thức cộng số hạng khéo léo & Cực trị trị tuyệt đối',
      '["Giải quyết phương trình phân thức có tử số khác nhau bằng kỹ thuật cộng thêm $1$ (hoặc trừ $1$) vào mỗi phân thức.", "Tìm $x$ để tổng nhiều giá trị tuyệt đối đạt giá trị nhỏ nhất."]'::jsonb,
      'Nếu phương trình có dạng $\dfrac{x + a}{b} + \dfrac{x + c}{d} = \dfrac{x + e}{f} + \dfrac{x + g}{h}$ với $a+b = c+d = e+f = g+h = S$, ta cộng thêm $1$ vào mỗi phân thức để xuất hiện nhân tử chung $(x + S)$.',
      'Quan sát tổng (hoặc hiệu) của tử và mẫu ở từng phân thức để phát hiện đại lượng bất biến, từ đó đặt nhân tử chung.',
      '[{"id":"ex-3-4","question":"Tìm $x$ biết $\\dfrac{x - 1}{99} + \\dfrac{x - 2}{98} + \\dfrac{x - 3}{97} = \\dfrac{x - 4}{96} + \\dfrac{x - 5}{95} + \\dfrac{x - 6}{94}$.","steps":["Nhận thấy ở mỗi phân thức, tổng phần số bị trừ và mẫu số đều bằng $100$ (ví dụ $1+99=100, 2+98=100$).","Trừ $1$ ở mỗi phân thức (tổng cộng trừ $3$ ở cả hai vế):","Ta được $\\left(\\dfrac{x-1}{99}-1\\right) + \\left(\\dfrac{x-2}{98}-1\\right) + \\left(\\dfrac{x-3}{97}-1\\right) = \\left(\\dfrac{x-4}{96}-1\\right) + \\left(\\dfrac{x-5}{95}-1\\right) + \\left(\\dfrac{x-6}{94}-1\\right)$.","Đặt nhân tử chung: $(x - 100)\\left(\\dfrac{1}{99} + \\dfrac{1}{98} + \\dfrac{1}{97} - \\dfrac{1}{96} - \\dfrac{1}{95} - \\dfrac{1}{94}\\right) = 0$.","Vì tổng trong ngoặc khác $0$ (do $\\dfrac{1}{99} < \\dfrac{1}{96}, \\dfrac{1}{98} < \\dfrac{1}{95}, \\dfrac{1}{97} < \\dfrac{1}{94}$) nên $x - 100 = 0 \\implies x = 100$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson4_id;

    -- CÂU HỎI LUYỆN TẬP (4 mức độ)
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic3_id, v_lesson1_id, 1, 'short_answer',
      'Tổng tất cả các giá trị của $x$ thỏa mãn $|3x - 6| = 9$ bằng bao nhiêu?',
      '[]'::jsonb,
      '4',
      'Ta có $3x - 6 = 9 \implies x = 5$ hoặc $3x - 6 = -9 \implies x = -1$. Tổng các giá trị của $x$ là $5 + (-1) = 4$.',
      2.5, TRUE
    ) RETURNING id INTO v_q1_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic3_id, v_lesson2_id, 2, 'multiple_choice',
      'Tìm $x$ biết $\dfrac{1}{1 \cdot 2} + \dfrac{1}{2 \cdot 3} + \dots + \dfrac{1}{x(x+1)} = \dfrac{99}{100}$ ($x \in \mathbb{N}^*$).',
      '[{"key":"A","text":"$98$"},{"key":"B","text":"$99$"},{"key":"C","text":"$100$"},{"key":"D","text":"$101$"}]'::jsonb,
      'B',
      'Vế trái rút gọn thành $1 - \dfrac{1}{x+1} = \dfrac{x}{x+1}$. Do đó $\dfrac{x}{x+1} = \dfrac{99}{100} \implies x = 99$.',
      2.5, TRUE
    ) RETURNING id INTO v_q2_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic3_id, v_lesson3_id, 3, 'short_answer',
      'Giá trị nhỏ nhất của biểu thức $P = |x - 3| + |x - 10| + 5$ bằng bao nhiêu?',
      '[]'::jsonb,
      '12',
      'Ta có $|x - 3| + |x - 10| = |x - 3| + |10 - x| \ge |x - 3 + 10 - x| = 7$. Suy ra $P \ge 7 + 5 = 12$ (đạt được khi $3 \le x \le 10$).',
      2.5, TRUE
    ) RETURNING id INTO v_q3_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic3_id, v_lesson4_id, 4, 'short_answer',
      'Tìm $x$ biết $\dfrac{x + 2023}{2} + \dfrac{x + 2022}{3} = \dfrac{x + 2021}{4} + \dfrac{x + 2020}{5}$.',
      '[]'::jsonb,
      '-2025',
      'Cộng thêm $1$ vào mỗi phân thức, ta được $(x + 2025)\left(\dfrac{1}{2} + \dfrac{1}{3} - \dfrac{1}{4} - \dfrac{1}{5}\right) = 0$. Vì biểu thức trong ngoặc khác $0$ nên $x = -2025$.',
      2.5, TRUE
    ) RETURNING id INTO v_q4_id;

    -- ĐỀ THI THỬ CHUYÊN ĐỀ 3
    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (
      v_grade7_id,
      'Đề kiểm tra thử Chuyên đề 3: Tìm x & Biểu thức đại số',
      'Đề luyện tập tổng hợp 4 mức độ chuyên đề Tìm x và biểu thức đại số lớp 7.',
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
END $seed3$;
