-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH
-- Seed 007: Nạp Chuyên đề 5 Lớp 7 - Tỉ lệ thức và dãy tỉ số bằng nhau
-- ============================================================================

DO $seed5$
DECLARE
  v_grade7_id INTEGER;
  v_topic5_id UUID;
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
  SELECT id INTO v_topic5_id FROM public.topics WHERE grade_id = v_grade7_id AND order_index = 5 LIMIT 1;

  IF v_topic5_id IS NULL THEN
    RAISE NOTICE 'Chưa có chuyên đề 5 lớp 7. Hãy chạy 002_seed_grade7_topics.sql trước.';
    RETURN;
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_topic5_id) THEN
    -- MỨC 1: CỦNG CỐ KIẾN THỨC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic5_id, 1, 1,
      'Tính chất tỉ lệ thức và dãy tỉ số bằng nhau cơ bản',
      '["Nắm vững tính chất nhân chéo của tỉ lệ thức $\\dfrac{a}{b} = \\dfrac{c}{d} \\iff a \\cdot d = b \\cdot c$.", "Áp dụng tính chất dãy tỉ số bằng nhau để tìm $x, y, z$ khi biết tổng hoặc hiệu."]'::jsonb,
      'Từ dãy tỉ số bằng nhau $\dfrac{a}{b} = \dfrac{c}{d} = \dfrac{e}{f}$, ta suy ra: $$\dfrac{a}{b} = \dfrac{c}{d} = \dfrac{e}{f} = \dfrac{a + c + e}{b + d + f} = \dfrac{a - c + e}{b - d + f}$$ (giả thiết các mẫu số khác $0$).',
      'Bước 1: Nhân hệ số thích hợp vào tử và mẫu của từng tỉ số để khớp với biểu thức điều kiện (ví dụ $2x - 3y$). Bước 2: Áp dụng tính chất dãy tỉ số bằng nhau.',
      '[{"id":"ex-5-1","question":"Tìm hai số $x, y$ biết $\\dfrac{x}{3} = \\dfrac{y}{5}$ và $2x + y = 22$.","steps":["Áp dụng tính chất dãy tỉ số bằng nhau: $\\dfrac{x}{3} = \\dfrac{y}{5} = \\dfrac{2x}{6} = \\dfrac{2x + y}{6 + 5} = \\dfrac{22}{11} = 2$.","Suy ra $x = 3 \\cdot 2 = 6$ và $y = 5 \\cdot 2 = 10$.","Vậy $(x, y) = (6, 10)$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson1_id;

    -- MỨC 2: VẬN DỤNG NÂNG CAO
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic5_id, 2, 1,
      'Kỹ thuật đặt ẩn phụ k và nối nhiều tỉ lệ thức',
      '["Biết cách đặt $\\dfrac{x}{a} = \\dfrac{y}{b} = \\dfrac{z}{c} = k$ để giải bài toán có điều kiện bậc hai (như $x^2 + y^2$, $xyz$).", "Thành thạo kỹ thuật bắc cầu nối hai tỉ lệ thức thành một dãy tỉ số bằng nhau."]'::jsonb,
      'Khi điều kiện ràng buộc có dạng tích hoặc bình phương (không phải bậc nhất), ta đặt: $$\dfrac{x}{a} = \dfrac{y}{b} = \dfrac{z}{c} = k \implies x = ak, \; y = bk, \; z = ck.$$',
      'Để nối hai tỉ lệ thức $\dfrac{x}{a} = \dfrac{y}{b}$ và $\dfrac{y}{c} = \dfrac{z}{d}$, ta quy đồng mẫu chung cho $y$ bằng $\text{BCNN}(b, c)$.',
      '[{"id":"ex-5-2","question":"Tìm các số $x, y, z$ biết $\\dfrac{x}{2} = \\dfrac{y}{3} = \\dfrac{z}{4}$ và $x^2 + y^2 - z^2 = -12$.","steps":["Đặt $\\dfrac{x}{2} = \\dfrac{y}{3} = \\dfrac{z}{4} = k$, suy ra $x = 2k, y = 3k, z = 4k$.","Thay vào giả thiết: $(2k)^2 + (3k)^2 - (4k)^2 = -12 \\iff 4k^2 + 9k^2 - 16k^2 = -12$.","Rút gọn: $-3k^2 = -12 \\iff k^2 = 4 \\implies k = 2$ hoặc $k = -2$.","Với $k = 2$: $(x, y, z) = (4, 6, 8)$. Với $k = -2$: $(x, y, z) = (-4, -6, -8)$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson2_id;

    -- MỨC 3: HỌC SINH GIỎI
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic5_id, 3, 1,
      'Dãy tỉ số bằng nhau có ẩn ở mẫu và phương pháp xét trường hợp tổng bằng 0',
      '["Không bỏ sót trường hợp khi áp dụng dãy tỉ số bằng nhau có tổng các tử hoặc tổng các mẫu bằng $0$.", "Giải các bài toán chứng minh tỉ lệ thức $\\dfrac{a}{b} = \\dfrac{c}{d} \\implies$ đẳng thức mới."]'::jsonb,
      'Chú ý cạm bẫy kinh điển: Khi xét $\dfrac{a}{b + c} = \dfrac{b}{c + a} = \dfrac{c}{a + b}$, nếu $a + b + c = 0$ thì mỗi tỉ số đều bằng $-1$, còn nếu $a + b + c \neq 0$ thì mỗi tỉ số bằng $\dfrac{1}{2}$.',
      'Luôn chia rõ $2$ trường hợp: (1) Tổng các tử số (hoặc mẫu số) bằng $0$; (2) Tổng đó khác $0$ rồi mới chia.',
      '[{"id":"ex-5-3","question":"Cho $a, b, c$ đôi một khác $0$ thỏa mãn $\\dfrac{a + b - c}{c} = \\dfrac{b + c - a}{a} = \\dfrac{c + a - b}{b}$. Tính giá trị biểu thức $P = \\left(1 + \\dfrac{b}{a}\\right)\\left(1 + \\dfrac{c}{b}\\right)\\left(1 + \\dfrac{a}{c}\\right)$.","steps":["Cộng $2$ vào mỗi tỉ số, ta được $\\dfrac{a+b+c}{c} = \\dfrac{a+b+c}{a} = \\dfrac{a+b+c}{b}$.","Trường hợp 1: $a + b + c = 0 \\implies a + b = -c, b + c = -a, c + a = -b$. Khi đó $P = \\dfrac{a+b}{a} \\cdot \\dfrac{b+c}{b} \\cdot \\dfrac{c+a}{c} = \\dfrac{-c}{a} \\cdot \\dfrac{-a}{b} \\cdot \\dfrac{-b}{c} = -1$.","Trường hợp 2: $a + b + c \\neq 0 \\implies a = b = c$. Khi đó $P = (1+1)(1+1)(1+1) = 8$.","Vậy $P = -1$ hoặc $P = 8$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson3_id;

    -- MỨC 4: THỬ THÁCH OLYMPIC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic5_id, 4, 1,
      'Thử thách Olympic: Hệ tỉ số hoán vị và bài toán biến đổi dãy tỉ số nâng cao',
      '["Giải các hệ phương trình $3$ ẩn dạng dãy tỉ số vòng quanh không chuẩn.", "Sử dụng kỹ thuật nhân thêm, trừ chéo hoặc chứng minh $x = y = z$ từ dãy tỉ số."]'::jsonb,
      'Nếu có dãy tỉ số $\dfrac{bz - cy}{a} = \dfrac{cx - az}{b} = \dfrac{ay - bx}{c}$, ta nhân tử và mẫu của ba phân thức lần lượt với $a, b, c$ rồi cộng lại sẽ được tử số bằng $0$.',
      'Tìm bộ số nhân thích hợp cho từng tỉ số sao cho tổng các tử mới triệt tiêu hoàn toàn về $0$.',
      '[{"id":"ex-5-4","question":"Cho $\\dfrac{bz - cy}{a} = \\dfrac{cx - az}{b} = \\dfrac{ay - bx}{c}$ ($a, b, c \\neq 0$). Chứng minh rằng $\\dfrac{x}{a} = \\dfrac{y}{b} = \\dfrac{z}{c}$.","steps":["Nhân cả tử và mẫu của ba tỉ số lần lượt với $a, b, c$:","Ta có $\\dfrac{abz - acy}{a^2} = \\dfrac{bcx - abz}{b^2} = \\dfrac{acy - bcx}{c^2}$.","Áp dụng tính chất dãy tỉ số bằng nhau: mỗi tỉ số bằng $\\dfrac{(abz - acy) + (bcx - abz) + (acy - bcx)}{a^2 + b^2 + c^2} = \\dfrac{0}{a^2 + b^2 + c^2} = 0$.","Suy ra $bz - cy = 0 \\implies \\dfrac{y}{b} = \\dfrac{z}{c}$ và $cx - az = 0 \\implies \\dfrac{x}{a} = \\dfrac{z}{c}$. Vậy $\\dfrac{x}{a} = \\dfrac{y}{b} = \\dfrac{z}{c}$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson4_id;

    -- CÂU HỎI LUYỆN TẬP (4 mức độ)
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic5_id, v_lesson1_id, 1, 'short_answer',
      'Biết $\dfrac{x}{4} = \dfrac{y}{7}$ và $y - x = 15$. Giá trị của $x + y$ bằng bao nhiêu?',
      '[]'::jsonb,
      '55',
      'Ta có $\dfrac{x}{4} = \dfrac{y}{7} = \dfrac{y - x}{7 - 4} = \dfrac{15}{3} = 5$. Suy ra $x = 20, y = 35$, nên $x + y = 55$.',
      2.5, TRUE
    ) RETURNING id INTO v_q1_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic5_id, v_lesson2_id, 2, 'multiple_choice',
      'Cho $\dfrac{x}{2} = \dfrac{y}{3}$ và $\dfrac{y}{5} = \dfrac{z}{4}$, biết $x + y + z = 37$. Giá trị của $z$ là:',
      '[{"key":"A","text":"$10$"},{"key":"B","text":"$12$"},{"key":"C","text":"$15$"},{"key":"D","text":"$16$"}]'::jsonb,
      'B',
      'Quy đồng $y$: $\dfrac{x}{10} = \dfrac{y}{15} = \dfrac{z}{12} = \dfrac{x+y+z}{10+15+12} = \dfrac{37}{37} = 1$. Vậy $z = 12$.',
      2.5, TRUE
    ) RETURNING id INTO v_q2_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic5_id, v_lesson3_id, 3, 'multiple_choice',
      'Cho $x, y, z > 0$ thỏa mãn $\dfrac{x}{y+z} = \dfrac{y}{z+x} = \dfrac{z}{x+y}$. Giá trị của mỗi tỉ số trên bằng bao nhiêu?',
      '[{"key":"A","text":"$-1$"},{"key":"B","text":"$\\dfrac{1}{2}$"},{"key":"C","text":"$1$"},{"key":"D","text":"$2$"}]'::jsonb,
      'B',
      'Vì $x, y, z > 0$ nên $x + y + z > 0$. Áp dụng dãy tỉ số bằng nhau: $\dfrac{x+y+z}{2(x+y+z)} = \dfrac{1}{2}$.',
      2.5, TRUE
    ) RETURNING id INTO v_q3_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic5_id, v_lesson4_id, 4, 'short_answer',
      'Cho $\dfrac{2x - 3y}{5} = \dfrac{3z - 2x}{4} = \dfrac{3y - 3z}{3}$ và $x + y + z = 63$. Tìm giá trị của $x$.',
      '[]'::jsonb,
      '27',
      'Áp dụng tính chất dãy tỉ số bằng nhau bằng cách cộng ba tỉ số lại, ta được tử số bằng $(2x - 3y) + (3z - 2x) + (3y - 3z) = 0$. Suy ra $2x = 3y = 3z$, hay $\dfrac{x}{3} = \dfrac{y}{2} = \dfrac{z}{2} = \dfrac{x + y + z}{3 + 2 + 2} = \dfrac{63}{7} = 9$. Vậy $x = 3 \cdot 9 = 27$.',
      2.5, TRUE
    ) RETURNING id INTO v_q4_id;

    -- ĐỀ THI THỬ CHUYÊN ĐỀ 5
    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (
      v_grade7_id,
      'Đề kiểm tra thử Chuyên đề 5: Tỉ lệ thức & Dãy tỉ số bằng nhau',
      'Đề luyện tập tổng hợp 4 mức độ chuyên đề Tỉ lệ thức lớp 7.',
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
END $seed5$;
