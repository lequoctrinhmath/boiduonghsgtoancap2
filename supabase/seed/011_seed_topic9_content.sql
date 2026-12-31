-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH
-- Seed 011: Nạp Chuyên đề 9 Lớp 7 - Các bài toán chứng minh hình học
-- ============================================================================

DO $seed9$
DECLARE
  v_grade7_id INTEGER;
  v_topic9_id UUID;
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
  SELECT id INTO v_topic9_id FROM public.topics WHERE grade_id = v_grade7_id AND order_index = 9 LIMIT 1;

  IF v_topic9_id IS NULL THEN
    RAISE NOTICE 'Chưa có chuyên đề 9 lớp 7. Hãy chạy 002_seed_grade7_topics.sql trước.';
    RETURN;
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_topic9_id) THEN
    -- MỨC 1: CỦNG CỐ KIẾN THỨC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic9_id, 1, 1,
      'Tính chất các đường đồng quy trong tam giác (Trung tuyến, Phân giác, Trung trực, Đường cao)',
      '["Phân biệt và vận dụng đúng tính chất $4$ đường đồng quy trong tam giác.", "Áp dụng tỉ số trọng tâm $AG = \\dfrac{2}{3}AM$ và tính chất điểm cách đều."]'::jsonb,
      'Trọng tâm $G$ cách mỗi đỉnh bằng $\dfrac{2}{3}$ độ dài đường trung tuyến đi qua đỉnh đó. Giao điểm ba đường trung trực cách đều ba đỉnh; giao điểm ba đường phân giác cách đều ba cạnh.',
      'Xác định rõ điểm cần chứng minh thuộc đường đồng quy nào (trực tâm, trọng tâm, tâm ngoại tiếp hay tâm nội tiếp) để khai thác tính chất vuông góc hoặc tỉ lệ.',
      '[{"id":"ex-9-1","question":"Cho $\\triangle ABC$ có hai đường cao $BD$ và $CE$ cắt nhau tại $H$. Chứng minh $AH \\perp BC$.","steps":["Trong $\\triangle ABC$, $BD \\perp AC$ và $CE \\perp AB$ nên $BD, CE$ là hai đường cao của tam giác.","Giao điểm $H$ của $BD$ và $CE$ chính là trực tâm của $\\triangle ABC$.","Theo tính chất ba đường cao cùng đi qua trực tâm, đường thẳng $AH$ là đường cao thứ ba, suy ra $AH \\perp BC$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson1_id;

    -- MỨC 2: VẬN DỤNG NÂNG CAO
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic9_id, 2, 1,
      'Chứng minh hai đường thẳng vuông góc, song song và góc tạo bởi đường cao',
      '["Sử dụng tính chất góc có cạnh tương ứng vuông góc hoặc tổng hai góc nhọn phụ nhau.", "Chứng minh $3$ đường thẳng đồng quy bằng cách chỉ ra đường thứ ba đi qua trực tâm hoặc trọng tâm."]'::jsonb,
      'Hai góc nhọn có hai cặp cạnh tương ứng vuông góc thì bằng nhau; góc giữa hai đường cao xuất phát từ $B, C$ của tam giác nhọn $ABC$ thỏa mãn $\widehat{BHC} = 180^\circ - \widehat{A}$.',
      'Để chứng minh $MN \perp PQ$, thường đưa về việc chứng minh $M$ (hoặc $N$) là trực tâm của một tam giác nhận $PQ$ làm cạnh đáy.',
      '[{"id":"ex-9-2","question":"Cho $\\triangle ABC$ nhọn có $\\widehat{A} = 60^\\circ$, các đường cao $BD, CE$ cắt nhau tại $H$. Tính số đo góc $\\widehat{BHC}$.","steps":["Xét $\\triangle ABD$ vuông tại $D$: $\\widehat{ABD} = 90^\\circ - \\widehat{A} = 30^\\circ$.","Xét $\\triangle BEH$ vuông tại $E$: $\\widehat{BHE} = 90^\\circ - \\widehat{EBH} = 60^\\circ$.","Vì $\\widehat{BHC}$ kề bù với $\\widehat{BHE}$ nên $\\widehat{BHC} = 180^\\circ - 60^\\circ = 120^\\circ$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson2_id;

    -- MỨC 3: HỌC SINH GIỎI
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic9_id, 3, 1,
      'Chứng minh ba điểm thẳng hàng bằng phương pháp cộng góc và tính chất đối xứng',
      '["Nắm vững $3$ phương pháp chứng minh ba điểm $A, B, C$ thẳng hàng: góc bẹt, tiên đề Ơ-clit (song song/vuông góc), và cùng nằm trên trung trực/phân giác.", "Vận dụng linh hoạt các cặp tam giác bằng nhau để suy ra tổng góc bằng $180^\\circ$."]'::jsonb,
      'Ba điểm $M, N, P$ thẳng hàng nếu thỏa mãn một trong các điều kiện: (1) $\widehat{MNP} = 180^\circ$; (2) $MN \parallel d$ và $NP \parallel d$; (3) $MN \perp d$ và $NP \perp d$.',
      'Khi thấy hai tia chung gốc $NM$ và $NP$ đối nhau, hãy chứng minh $\widehat{MNA} + \widehat{ANB} + \widehat{BNP} = 180^\circ$ hoặc chứng minh chúng cùng vuông góc với một đường thẳng.',
      '[{"id":"ex-9-3","question":"Cho $\\triangle ABC$ cân tại $A$, $M$ là trung điểm $BC$, $H$ là trực tâm. Chứng minh $A, H, M$ thẳng hàng.","steps":["Vì $\\triangle ABC$ cân tại $A$ có $AM$ là trung tuyến nên $AM$ đồng thời là đường cao: $AM \\perp BC$.","Mặt khác, trực tâm $H$ là giao điểm ba đường cao nên $AH \\perp BC$.","Qua điểm $A$ nằm ngoài đường thẳng $BC$ chỉ có duy nhất một đường thẳng vuông góc với $BC$ (theo tiên đề Ơ-clit mở rộng).","Do đó hai đường thẳng $AM$ và $AH$ trùng nhau, suy ra $A, H, M$ thẳng hàng."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson3_id;

    -- MỨC 4: THỬ THÁCH OLYMPIC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic9_id, 4, 1,
      'Thử thách Olympic: Bất đẳng thức hình học nâng cao và điểm bên trong tam giác',
      '["Chứng minh bất đẳng thức liên quan đến chu vi, tổng ba trung tuyến và điểm nằm trong tam giác.", "Vận dụng kỹ thuật cộng vế các bất đẳng thức tam giác."]'::jsonb,
      'Với điểm $O$ bất kỳ nằm bên trong $\triangle ABC$: $$OA + OB < CA + CB \quad \text{và} \quad \dfrac{AB + BC + CA}{2} < OA + OB + OC < AB + BC + CA.$$',
      'Kéo dài tia $AO$ cắt cạnh $BC$ tại $D$, áp dụng bất đẳng thức tam giác cho $\triangle ABD$ và $\triangle ODC$ rồi cộng vế theo vế.',
      '[{"id":"ex-9-4","question":"Cho điểm $O$ nằm trong $\\triangle ABC$. Chứng minh rằng $OA + OB + OC < AB + BC + CA$.","steps":["Kéo dài $AO$ cắt $BC$ tại $D$. Trong $\\triangle ABD$: $OA + OD = AD < AB + BD$.","Trong $\\triangle ODC$: $OC < OD + DC$.","Cộng vế theo vế: $OA + OD + OC < AB + BD + OD + DC \\iff OA + OC < AB + BC$.","Tương tự: $OA + OB < AC + BC$ và $OB + OC < AB + AC$.","Cộng ba bất đẳng thức: $2(OA + OB + OC) < 2(AB + BC + CA) \\implies OA + OB + OC < AB + BC + CA$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson4_id;

    -- CÂU HỎI LUYỆN TẬP (4 mức độ)
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic9_id, v_lesson1_id, 1, 'short_answer',
      'Cho $\triangle ABC$ có trọng tâm $G$ và đường trung tuyến $AM = 12\text{ cm}$. Độ dài đoạn thẳng $AG$ bằng bao nhiêu cm?',
      '[]'::jsonb,
      '8',
      'Theo tính chất trọng tâm tam giác: $AG = \dfrac{2}{3}AM = \dfrac{2}{3} \cdot 12 = 8\text{ cm}$.',
      2.5, TRUE
    ) RETURNING id INTO v_q1_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic9_id, v_lesson2_id, 2, 'short_answer',
      'Cho $\triangle ABC$ nhọn có $\widehat{A} = 65^\circ$, trực tâm $H$. Số đo góc $\widehat{BHC}$ bằng bao nhiêu độ?',
      '[]'::jsonb,
      '115',
      'Trong tam giác nhọn $ABC$ có trực tâm $H$, ta luôn có $\widehat{BHC} = 180^\circ - \widehat{A} = 180^\circ - 65^\circ = 115^\circ$.',
      2.5, TRUE
    ) RETURNING id INTO v_q2_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic9_id, v_lesson3_id, 3, 'multiple_choice',
      'Điểm cách đều ba đỉnh của một tam giác là giao điểm của ba đường nào sau đây?',
      '[{"key":"A","text":"Ba đường trung tuyến"},{"key":"B","text":"Ba đường phân giác"},{"key":"C","text":"Ba đường trung trực"},{"key":"D","text":"Ba đường cao"}]'::jsonb,
      'C',
      'Giao điểm ba đường trung trực là tâm đường tròn ngoại tiếp tam giác nên cách đều ba đỉnh của tam giác.',
      2.5, TRUE
    ) RETURNING id INTO v_q3_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic9_id, v_lesson4_id, 4, 'short_answer',
      'Cho $\triangle ABC$ có $AB = 6\text{ cm}$, $AC = 10\text{ cm}$ và $AM$ là đường trung tuyến. Giá trị nguyên lớn nhất có thể của độ dài $AM$ (tính theo cm) là bao nhiêu?',
      '[]'::jsonb,
      '7',
      'Theo bất đẳng thức đường trung tuyến: $AM < \dfrac{AB + AC}{2} = \dfrac{6 + 10}{2} = 8\text{ cm}$. Vậy giá trị nguyên lớn nhất của $AM$ là $7\text{ cm}$.',
      2.5, TRUE
    ) RETURNING id INTO v_q4_id;

    -- ĐỀ THI THỬ CHUYÊN ĐỀ 9
    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (
      v_grade7_id,
      'Đề kiểm tra thử Chuyên đề 9: Các bài toán chứng minh hình học',
      'Đề luyện tập tổng hợp 4 mức độ chuyên đề Chứng minh hình học lớp 7.',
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
END $seed9$;
