-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH
-- Seed 010: Nạp Chuyên đề 8 Lớp 7 - Hình học tam giác nâng cao
-- ============================================================================

DO $seed8$
DECLARE
  v_grade7_id INTEGER;
  v_topic8_id UUID;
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
  SELECT id INTO v_topic8_id FROM public.topics WHERE grade_id = v_grade7_id AND order_index = 8 LIMIT 1;

  IF v_topic8_id IS NULL THEN
    RAISE NOTICE 'Chưa có chuyên đề 8 lớp 7. Hãy chạy 002_seed_grade7_topics.sql trước.';
    RETURN;
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_topic8_id) THEN
    -- MỨC 1: CỦNG CỐ KIẾN THỨC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic8_id, 1, 1,
      'Các trường hợp bằng nhau của tam giác và tam giác cân, tam giác đều',
      '["Thành thạo $3$ trường hợp bằng nhau của tam giác thường (c.c.c, c.g.c, g.c.g) và các trường hợp của tam giác vuông.", "Vận dụng tính chất góc ở đáy và đường cao, trung tuyến của tam giác cân."]'::jsonb,
      'Trong $\triangle ABC$ cân tại $A$: $AB = AC$, $\widehat{B} = \widehat{C} = \dfrac{180^\circ - \widehat{A}}{2}$. Định lý góc ngoài: góc ngoài tại một đỉnh bằng tổng hai góc trong không kề với nó.',
      'Để chứng minh hai đoạn thẳng hoặc hai góc bằng nhau, tìm cặp tam giác chứa chúng và chứng minh bằng nhau theo c.c.c, c.g.c hoặc g.c.g.',
      '[{"id":"ex-8-1","question":"Cho $\\triangle ABC$ cân tại $A$ có $\\widehat{A} = 50^\\circ$. Trên cạnh $AB, AC$ lần lượt lấy điểm $D, E$ sao cho $AD = AE$. Chứng minh $BE = CD$ và tính $\\widehat{B}$.","steps":["Xét $\\triangle ABE$ và $\\triangle ACD$ có: $AB = AC$ (giả thiết), $\\widehat{A}$ chung, $AE = AD$ (giả thiết).","Suy ra $\\triangle ABE = \\triangle ACD$ (c.g.c) $\\implies BE = CD$ (hai cạnh tương ứng).","Vì $\\triangle ABC$ cân tại $A$ nên $\\widehat{B} = \\dfrac{180^\\circ - 50^\\circ}{2} = 65^\\circ$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson1_id;

    -- MỨC 2: VẬN DỤNG NÂNG CAO
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic8_id, 2, 1,
      'Kỹ thuật vẽ đường phụ: Kéo dài trung tuyến gấp đôi và tạo tam giác cân',
      '["Biết cách lấy điểm đối xứng qua trung điểm để biến đổi đoạn thẳng trung tuyến.", "Sử dụng tính chất đường trung tuyến ứng với cạnh huyền trong tam giác vuông."]'::jsonb,
      'Trong tam giác vuông, đường trung tuyến ứng với cạnh huyền bằng nửa cạnh huyền: $$AM = \dfrac{1}{2}BC \quad (\text{khi } \widehat{BAC} = 90^\circ, MB = MC).$$',
      'Khi gặp trung tuyến $AM$ của $\triangle ABC$ và cần so sánh $AM$ với các cạnh $AB, AC$, ta kéo dài $AM$ một đoạn $MD = MA$ để tạo $\triangle ABM = \triangle DCM$.',
      '[{"id":"ex-8-2","question":"Cho $\\triangle ABC$ có trung tuyến $AM$. Chứng minh rằng $AM < \\dfrac{AB + AC}{2}$.","steps":["Trên tia đối của tia $MA$ lấy điểm $D$ sao cho $MD = MA$.","Xét $\\triangle ABM$ và $\\triangle DCM$ có $MB = MC$, $\\widehat{AMB} = \\widehat{DMC}$ (đối đỉnh), $MA = MD \\implies \\triangle ABM = \\triangle DCM$ (c.g.c).","Suy ra $CD = AB$.","Áp dụng bất đẳng thức tam giác cho $\\triangle ACD$: $AD < AC + CD = AC + AB \\implies 2AM < AB + AC \\implies AM < \\dfrac{AB + AC}{2}$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson2_id;

    -- MỨC 3: HỌC SINH GIỎI
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic8_id, 3, 1,
      'Tam giác vuông cân và các bài toán góc $30^\circ, 45^\circ, 60^\circ$',
      '["Nắm vững tính chất cạnh đối diện với góc $30^\\circ$ trong tam giác vuông bằng nửa cạnh huyền.", "Vận dụng vẽ thêm tam giác đều để giải các bài toán tính góc hoặc chứng minh cạnh."]'::jsonb,
      'Trong tam giác vuông có một góc nhọn bằng $30^\circ$, cạnh góc vuông đối diện với góc $30^\circ$ bằng nửa cạnh huyền.',
      'Khi bài toán xuất hiện góc $60^\circ$ hoặc $30^\circ$, thường dựng thêm một tam giác đều hoặc kẻ đường vuông góc để khai thác tỉ lệ $1:2$.',
      '[{"id":"ex-8-3","question":"Cho $\\triangle ABC$ vuông tại $A$ có $\\widehat{C} = 30^\\circ$. Chứng minh rằng $AB = \\dfrac{1}{2}BC$.","steps":["Trên tia đối của tia $AB$ lấy điểm $D$ sao cho $AD = AB$.","Khi đó $AC$ vừa là đường cao vừa là trung tuyến của $\\triangle BCD$, nên $\\triangle BCD$ cân tại $C$.","Lại có $\\widehat{B} = 90^\\circ - 30^\\circ = 60^\\circ$, nên $\\triangle BCD$ là tam giác đều.","Suy ra $BD = BC \\implies 2AB = BC \\implies AB = \\dfrac{1}{2}BC$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson3_id;

    -- MỨC 4: THỬ THÁCH OLYMPIC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic8_id, 4, 1,
      'Thử thách Olympic: Kỹ thuật dựng tam giác đều phụ và phép quay hình học',
      '["Thành thạo kỹ thuật dựng tam giác đều bên trong hoặc bên ngoài tam giác để chứng minh tổng đoạn thẳng.", "Giải quyết các bài toán HSG về tam giác cân góc $20^\\circ - 80^\\circ - 80^\\circ$ kinh điển."]'::jsonb,
      'Với hai đoạn thẳng bằng nhau chung gốc tạo góc $60^\circ$ ($OA = OB, \widehat{AOB} = 60^\circ$), nối $AB$ ta luôn thu được $\triangle OAB$ đều.',
      'Dựng tam giác đều phụ lên một cạnh hoặc lấy điểm đối xứng qua tia phân giác để chuyển các đoạn thẳng rời rạc về cùng một tam giác.',
      '[{"id":"ex-8-4","question":"Cho $\\triangle ABC$ cân tại $A$ có $\\widehat{A} = 20^\\circ$. Trên cạnh $AC$ lấy điểm $D$ sao cho $AD = BC$. Tính số đo góc $\\widehat{ABD}$.","steps":["Dựng tam giác đều $BCE$ nằm trong $\\triangle ABC$ ($E$ cùng phía $A$ bờ $BC$).","Ta có $\\widehat{ABC} = \\widehat{ACB} = 80^\\circ \\implies \\widehat{ACE} = 80^\\circ - 60^\\circ = 20^\\circ$.","Xét $\\triangle ABE$ và $\\triangle ACE$: $AB = AC, EB = EC, AE$ chung $\\implies \\triangle ABE = \\triangle ACE$ (c.c.c) $\\implies \\widehat{BAE} = \\widehat{CAE} = 10^\\circ$.","Xét $\\triangle ABD$ và $\\triangle CAE$ có: $AD = CE$ (cùng bằng $BC$), $\\widehat{BAD} = \\widehat{ACE} = 20^\\circ$, $AB = AC$.","Suy ra $\\triangle ABD = \\triangle CAE$ (c.g.c) $\\implies \\widehat{ABD} = \\widehat{CAE} = 10^\\circ$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson4_id;

    -- CÂU HỎI LUYỆN TẬP (4 mức độ)
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic8_id, v_lesson1_id, 1, 'short_answer',
      'Cho $\triangle ABC$ cân tại $A$ có $\widehat{A} = 40^\circ$. Số đo góc $\widehat{B}$ bằng bao nhiêu độ?',
      '[]'::jsonb,
      '70',
      'Vì $\triangle ABC$ cân tại $A$ nên $\widehat{B} = \dfrac{180^\circ - 40^\circ}{2} = 70^\circ$.',
      2.5, TRUE
    ) RETURNING id INTO v_q1_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic8_id, v_lesson2_id, 2, 'short_answer',
      'Cho $\triangle ABC$ vuông tại $A$ có cạnh huyền $BC = 12\text{ cm}$. Độ dài đường trung tuyến $AM$ ứng với cạnh huyền bằng bao nhiêu cm?',
      '[]'::jsonb,
      '6',
      'Trong tam giác vuông, đường trung tuyến ứng với cạnh huyền bằng nửa cạnh huyền: $AM = \dfrac{12}{2} = 6\text{ cm}$.',
      2.5, TRUE
    ) RETURNING id INTO v_q2_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic8_id, v_lesson3_id, 3, 'multiple_choice',
      'Cho $\triangle ABC$ có $AB = 5\text{ cm}$ và $AC = 8\text{ cm}$. Có bao nhiêu giá trị nguyên cho độ dài cạnh $BC$ (tính theo cm)?',
      '[{"key":"A","text":"$7$"},{"key":"B","text":"$8$"},{"key":"C","text":"$9$"},{"key":"D","text":"$10$"}]'::jsonb,
      'C',
      'Theo bất đẳng thức tam giác: $8 - 5 < BC < 8 + 5 \iff 3 < BC < 13$. Các giá trị nguyên từ $4$ đến $12$ có $12 - 4 + 1 = 9$ giá trị.',
      2.5, TRUE
    ) RETURNING id INTO v_q3_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic8_id, v_lesson4_id, 4, 'short_answer',
      'Cho $\triangle ABC$ có $\widehat{A} = 60^\circ$ và $\widehat{B} = 2\widehat{C}$. Số đo góc $\widehat{C}$ bằng bao nhiêu độ?',
      '[]'::jsonb,
      '40',
      'Tổng ba góc trong tam giác: $\widehat{A} + \widehat{B} + \widehat{C} = 180^\circ \implies 60^\circ + 2\widehat{C} + \widehat{C} = 180^\circ \implies 3\widehat{C} = 120^\circ \implies \widehat{C} = 40^\circ$.',
      2.5, TRUE
    ) RETURNING id INTO v_q4_id;

    -- ĐỀ THI THỬ CHUYÊN ĐỀ 8
    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (
      v_grade7_id,
      'Đề kiểm tra thử Chuyên đề 8: Hình học tam giác nâng cao',
      'Đề luyện tập tổng hợp 4 mức độ chuyên đề Hình học tam giác lớp 7.',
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
END $seed8$;
