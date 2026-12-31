-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH
-- Seed 015: Nạp chi tiết Chuyên đề 6 -> 10 Toán nâng cao Lớp 8 (4 mức độ + Đề thi)
-- ============================================================================

DO $seed8b$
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

  -- ==================== CHUYÊN ĐỀ 6 (LỚP 8) ====================
  SELECT id INTO v_t FROM public.topics WHERE grade_id = v_g8 AND order_index = 6 LIMIT 1;
  IF v_t IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_t) THEN
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 1, 1, 'Hàm số bậc nhất $y = ax + b$ ($a \neq 0$) và đồ thị đường thẳng',
     '["Xác định hệ số góc, giao điểm với trục $Ox, Oy$ của đồ thị $y = ax + b$."]'::jsonb,
     'Đồ thị $y = ax + b$ ($a \neq 0$) cắt $Oy$ tại $(0; b)$ và cắt $Ox$ tại $\left(-\dfrac{b}{a}; 0\right)$.',
     'Cho $x = 0$ để tìm tung độ giao điểm, cho $y = 0$ để tìm hoành độ giao điểm.',
     '[{"id":"g8-6-1","question":"Tìm tọa độ giao điểm của đường thẳng $y = 2x - 4$ với trục hoành $Ox$.","steps":["Cho $y = 0 \\implies 2x - 4 = 0 \\iff x = 2$.","Vậy giao điểm với $Ox$ là $A(2; 0)$."]}]'::jsonb, TRUE) RETURNING id INTO v_l1;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 2, 1, 'Vị trí tương đối của hai đường thẳng và điểm cố định',
     '["Nắm vững điều kiện song song ($a = a'', b \\neq b''$), cắt nhau ($a \\neq a''$), trùng nhau."]'::jsonb,
     'Hai đường thẳng $d_1: y = ax + b$ và $d_2: y = a''x + b''$ ($a, a'' \neq 0$) song song $\iff a = a''$ và $b \neq b''$.',
     'So sánh trực tiếp hệ số $a$ và tung độ gốc $b$.',
     '[{"id":"g8-6-2","question":"Tìm $m$ để hai đường thẳng $y = (m - 1)x + 3$ và $y = 2x - 1$ song song.","steps":["Điều kiện song song: $m - 1 = 2$ và $3 \\neq -1$ (luôn đúng).","Suy ra $m = 3$."]}]'::jsonb, TRUE) RETURNING id INTO v_l2;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 3, 1, 'Phương trình nghiệm nguyên dạng hiệu hai bình phương $x^2 - y^2 = k$',
     '["Phân tích $x^2 - y^2 = (x-y)(x+y) = k$ và xét tính cùng tính chẵn lẻ của $x-y$ và $x+y$."]'::jsonb,
     'Hai số $x - y$ và $x + y$ luôn cùng tính chẵn lẻ vì tổng của chúng là $2x$ (chẵn).',
     'Nếu $k$ chia $4$ dư $2$ thì phương trình $x^2 - y^2 = k$ vô nghiệm nguyên.',
     '[{"id":"g8-6-3","question":"Tìm các cặp số nguyên $(x, y)$ thỏa mãn $x^2 - y^2 = 7$.","steps":["Viết $(x - y)(x + y) = 7$.","Xét $4$ cặp ước của $7$: $(1, 7), (7, 1), (-1, -7), (-7, -1)$.","Giải ra $4$ nghiệm $(4, 3), (4, -3), (-4, -3), (-4, 3)$."]}]'::jsonb, TRUE) RETURNING id INTO v_l3;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 4, 1, 'Thử thách Olympic: Phương trình nghiệm nguyên bậc hai dùng tổng bình phương',
     '["Đưa phương trình bậc hai nhiều ẩn về dạng $\\sum A_i^2 = k$ hoặc xét biệt thức $\\Delta \\ge 0$."]'::jsonb,
     'Nhóm các hạng tử chứa $x$ và $y$ thành tổng bình phương $(x - a)^2 + (y - b)^2 = k$.',
     'Nhân $4$ nếu hệ số bậc nhất lẻ để ghép bình phương trọn vẹn.',
     '[{"id":"g8-6-4","question":"Tìm số nguyên $(x, y)$ thỏa mãn $x^2 + y^2 - 2x + 4y + 5 = 0$.","steps":["Nhóm hằng đẳng thức: $(x^2 - 2x + 1) + (y^2 + 4y + 4) = 0 \\iff (x - 1)^2 + (y + 2)^2 = 0$.","Suy ra $x = 1, y = -2$."]}]'::jsonb, TRUE) RETURNING id INTO v_l4;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l1, 1, 'short_answer', 'Đường thẳng $y = 2x - 4$ cắt trục hoành $Ox$ tại điểm có hoành độ bằng bao nhiêu?', '[]'::jsonb, '2', 'Cho $y = 0 \implies 2x - 4 = 0 \implies x = 2$.', 2.5, TRUE) RETURNING id INTO v_q1;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l2, 2, 'short_answer', 'Tìm $m$ để hai đường thẳng $y = (m - 1)x + 3$ và $y = 2x - 1$ song song với nhau.', '[]'::jsonb, '3', '$m - 1 = 2 \iff m = 3$.', 2.5, TRUE) RETURNING id INTO v_q2;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l3, 3, 'short_answer', 'Có bao nhiêu cặp số nguyên $(x, y)$ thỏa mãn $x^2 - y^2 = 7$?', '[]'::jsonb, '4', '$(x-y)(x+y) = 7$ cho $4$ cặp nghiệm nguyên $(\pm 4, \pm 3)$.', 2.5, TRUE) RETURNING id INTO v_q3;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l4, 4, 'short_answer', 'Phương trình $x^2 + y^2 - 2x + 4y + 5 = 0$ có tất cả bao nhiêu cặp nghiệm nguyên $(x, y)$?', '[]'::jsonb, '1', '$(x-1)^2 + (y+2)^2 = 0 \implies$ duy nhất $1$ nghiệm $(1, -2)$.', 2.5, TRUE) RETURNING id INTO v_q4;

    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (v_g8, 'Đề kiểm tra thử Lớp 8 – CĐ 6: Hàm số bậc nhất & PT nghiệm nguyên', 'Đề tổng hợp 4 mức độ Chuyên đề 6 Toán 8.', 15, 10.0, TRUE) RETURNING id INTO v_ex;
    INSERT INTO public.exam_questions (exam_id, question_id, order_index, points) VALUES (v_ex, v_q1, 1, 2.5), (v_ex, v_q2, 2, 2.5), (v_ex, v_q3, 3, 2.5), (v_ex, v_q4, 4, 2.5);
  END IF;

  -- ==================== CHUYÊN ĐỀ 7 (LỚP 8) ====================
  SELECT id INTO v_t FROM public.topics WHERE grade_id = v_g8 AND order_index = 7 LIMIT 1;
  IF v_t IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_t) THEN
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 1, 1, 'Tổng các góc tứ giác và đường trung bình của tam giác, hình thang',
     '["Tính góc trong tứ giác và vận dụng tính chất đường trung bình song song, bằng nửa đáy."]'::jsonb,
     'Tổng $4$ góc trong một tứ giác lồi bằng $360^\circ$. Đường trung bình hình thang có độ dài bằng $\dfrac{a + b}{2}$.',
     'Khi gặp hai trung điểm của hai cạnh trong tam giác hoặc hình thang, nối ngay chúng lại để tạo đường trung bình.',
     '[{"id":"g8-7-1","question":"Cho hình thang $ABCD$ ($AB \\parallel CD$) có $AB = 8\\text{ cm}, CD = 14\\text{ cm}$. Tính độ dài đường trung bình $MN$ của hình thang.","steps":["Áp dụng công thức: $MN = \\dfrac{AB + CD}{2} = \\dfrac{8 + 14}{2} = 11\\text{ cm}$."]}]'::jsonb, TRUE) RETURNING id INTO v_l1;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 2, 1, 'Hình bình hành và Hình chữ nhật',
     '["Nhận biết dấu hiệu $5$ cách chứng minh hình bình hành và $4$ cách chứng minh hình chữ nhật."]'::jsonb,
     'Tứ giác có hai đường chéo cắt nhau tại trung điểm mỗi đường là hình bình hành; thêm hai đường chéo bằng nhau (hoặc $1$ góc vuông) là hình chữ nhật.',
     'Chứng minh các cặp cạnh đối song song và bằng nhau hoặc sử dụng trung điểm hai đường chéo.',
     '[{"id":"g8-7-2","question":"Cho $\\triangle ABC$ vuông tại $A$, trung tuyến $AM$. Lấy $D$ đối xứng $A$ qua $M$. Chứng minh $ABDC$ là hình chữ nhật.","steps":["$M$ là trung điểm của $BC$ và $AD$ nên $ABDC$ là hình bình hành.","Lại có $\\widehat{BAC} = 90^\\circ$ nên $ABDC$ là hình chữ nhật."]}]'::jsonb, TRUE) RETURNING id INTO v_l2;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 3, 1, 'Hình thoi và Hình vuông – Đường chéo vuông góc & phân giác',
     '["Khai thác tính chất hai đường chéo vuông góc và định lý Pythagore trong hình thoi, hình vuông."]'::jsonb,
     'Trong hình thoi, hai đường chéo vuông góc với nhau tại trung điểm mỗi đường và là phân giác các góc. Trong hình vuông cạnh $a$, đường chéo dài $a\sqrt{2}$.',
     'Áp dụng định lý Pythagore cho tam giác vuông tạo bởi hai nửa đường chéo.',
     '[{"id":"g8-7-3","question":"Cho hình thoi có độ dài hai đường chéo là $6\\text{ cm}$ và $8\\text{ cm}$. Tính độ dài cạnh hình thoi.","steps":["Hai nửa đường chéo có độ dài $3\\text{ cm}$ và $4\\text{ cm}$ vuông góc với nhau.","Cạnh hình thoi là $\\sqrt{3^2 + 4^2} = 5\\text{ cm}$."]}]'::jsonb, TRUE) RETURNING id INTO v_l3;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 4, 1, 'Thử thách Olympic: Bài toán đối xứng và phép dựng hình phụ trong Hình vuông',
     '["Chứng minh các đoạn thẳng bằng nhau, vuông góc trong hình vuông bằng cách ghép tam giác bằng nhau."]'::jsonb,
     'Tứ giác tạo bởi trung điểm $4$ cạnh của một tứ giác bất kỳ luôn là hình bình hành (định lý Varignon).',
     'Nối đường chéo của tứ giác để tạo hai đường trung bình của hai tam giác chung đáy.',
     '[{"id":"g8-7-4","question":"Chứng minh trung điểm $4$ cạnh của hình chữ nhật $ABCD$ tạo thành một hình thoi.","steps":["Gọi $M, N, P, Q$ là trung điểm $AB, BC, CD, DA$.","Theo tính chất đường trung bình, $MN = PQ = \\dfrac{1}{2}AC$ và $NP = QM = \\dfrac{1}{2}BD$.","Vì $ABCD$ là hình chữ nhật nên $AC = BD \\implies MN = NP = PQ = QM$.","Vậy $MNPQ$ là hình thoi."]}]'::jsonb, TRUE) RETURNING id INTO v_l4;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l1, 1, 'short_answer', 'Tổng số đo bốn góc trong của một tứ giác lồi bằng bao nhiêu độ?', '[]'::jsonb, '360', 'Tổng $4$ góc của tứ giác lồi luôn bằng $360^\circ$.', 2.5, TRUE) RETURNING id INTO v_q1;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l1, 2, 'short_answer', 'Hình thang có độ dài hai đáy là $8\text{ cm}$ và $14\text{ cm}$. Độ dài đường trung bình của hình thang đó bằng bao nhiêu cm?', '[]'::jsonb, '11', 'Độ dài đường trung bình là $\dfrac{8 + 14}{2} = 11\text{ cm}$.', 2.5, TRUE) RETURNING id INTO v_q2;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l3, 3, 'short_answer', 'Một hình thoi có hai đường chéo dài $6\text{ cm}$ và $8\text{ cm}$. Độ dài cạnh của hình thoi đó bằng bao nhiêu cm?', '[]'::jsonb, '5', 'Cạnh hình thoi bằng $\sqrt{3^2 + 4^2} = 5\text{ cm}$.', 2.5, TRUE) RETURNING id INTO v_q3;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l4, 4, 'short_answer', 'Hình vuông $ABCD$ có đường chéo $AC = 6\sqrt{2}\text{ cm}$. Chu vi của hình vuông $ABCD$ bằng bao nhiêu cm?', '[]'::jsonb, '24', 'Cạnh hình vuông là $6\text{ cm}$, nên chu vi là $6 \cdot 4 = 24\text{ cm}$.', 2.5, TRUE) RETURNING id INTO v_q4;

    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (v_g8, 'Đề kiểm tra thử Lớp 8 – CĐ 7: Tứ giác nâng cao', 'Đề tổng hợp 4 mức độ Chuyên đề 7 Toán 8.', 15, 10.0, TRUE) RETURNING id INTO v_ex;
    INSERT INTO public.exam_questions (exam_id, question_id, order_index, points) VALUES (v_ex, v_q1, 1, 2.5), (v_ex, v_q2, 2, 2.5), (v_ex, v_q3, 3, 2.5), (v_ex, v_q4, 4, 2.5);
  END IF;

  -- ==================== CHUYÊN ĐỀ 8 (LỚP 8) ====================
  SELECT id INTO v_t FROM public.topics WHERE grade_id = v_g8 AND order_index = 8 LIMIT 1;
  IF v_t IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_t) THEN
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 1, 1, 'Định lý Thalès thuận – đảo và hệ quả trong tam giác',
     '["Viết đúng các cặp đoạn thẳng tỉ lệ khi có đường thẳng song song với một cạnh của tam giác."]'::jsonb,
     'Nếu $DE \parallel BC$ ($D \in AB, E \in AC$) thì $$\dfrac{AD}{AB} = \dfrac{AE}{AC} = \dfrac{DE}{BC} \quad \text{và} \quad \dfrac{AD}{DB} = \dfrac{AE}{EC}.$$',
     'Xác định đúng đỉnh đối diện với hai đoạn song song để lập tỉ lệ thức chính xác.',
     '[{"id":"g8-8-1","question":"Cho $\\triangle ABC$ có $DE \\parallel BC$ ($D \\in AB, E \\in AC$), biết $AD = 2, DB = 4, AE = 3$. Tính $EC$.","steps":["Theo định lý Thalès: $\\dfrac{AD}{DB} = \\dfrac{AE}{EC} \\implies \\dfrac{2}{4} = \\dfrac{3}{EC} \\implies EC = 6$."]}]'::jsonb, TRUE) RETURNING id INTO v_l1;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 2, 1, 'Tính chất đường phân giác trong và ngoài của tam giác',
     '["Áp dụng $\\dfrac{DB}{DC} = \\dfrac{AB}{AC}$ để tính độ dài đoạn thẳng chia bởi phân giác."]'::jsonb,
     'Trong $\triangle ABC$, nếu $AD$ là phân giác góc $A$ ($D \in BC$) thì $$\dfrac{DB}{DC} = \dfrac{AB}{AC}.$$',
     'Kết hợp với tính chất dãy tỉ số bằng nhau khi biết tổng $DB + DC = BC$.',
     '[{"id":"g8-8-2","question":"Cho $\\triangle ABC$ có $AB = 6, AC = 9, BC = 10$, phân giác $AD$. Tính $BD$.","steps":["Ta có $\\dfrac{BD}{DC} = \\dfrac{6}{9} = \\dfrac{2}{3} \\implies \\dfrac{BD}{2} = \\dfrac{DC}{3} = \\dfrac{10}{5} = 2 \\implies BD = 4$."]}]'::jsonb, TRUE) RETURNING id INTO v_l2;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 3, 1, 'Ba trường hợp đồng dạng của tam giác và tỉ số diện tích',
     '["Chứng minh hai tam giác đồng dạng (c.c.c, c.g.c, g.g) và tính tỉ số diện tích $k^2$."]'::jsonb,
     'Nếu $\triangle A''B''C'' \sim \triangle ABC$ theo tỉ số đồng dạng $k$ thì tỉ số chu vi bằng $k$ và tỉ số diện tích bằng $k^2$.',
     'Ưu tiên tìm $2$ góc bằng nhau (g.g) hoặc $1$ góc bằng nhau kẹp giữa $2$ cặp cạnh tỉ lệ (c.g.c).',
     '[{"id":"g8-8-3","question":"Cho $\\triangle A''B''C'' \\sim \\triangle ABC$ theo tỉ số $k = 2$. Biết $S_{ABC} = 12\\text{ cm}^2$, tính $S_{A''B''C''}$.","steps":["$S_{A''B''C''} = k^2 \\cdot S_{ABC} = 2^2 \\cdot 12 = 48\\text{ cm}^2$."]}]'::jsonb, TRUE) RETURNING id INTO v_l3;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 4, 1, 'Thử thách Olympic: Hệ thức lượng trong tam giác vuông suy từ đồng dạng',
     '["Chứng minh và vận dụng $AH^2 = BH \\cdot CH$, $AB^2 = BH \\cdot BC$ trong tam giác vuông."]'::jsonb,
     'Trong $\triangle ABC$ vuông tại $A$ đường cao $AH$: $$AH^2 = BH \cdot CH; \qquad AB^2 = BH \cdot BC; \qquad AC^2 = CH \cdot BC.$$',
     'Chứng minh $\triangle HBA \sim \triangle HAC$ (g.g) và $\triangle HBA \sim \triangle ABC$ (g.g).',
     '[{"id":"g8-8-4","question":"Cho $\\triangle ABC$ vuông tại $A$, đường cao $AH$ có $BH = 4, CH = 9$. Tính $AH$.","steps":["Vì $\\triangle HBA \\sim \\triangle HAC$ (g.g) nên $\\dfrac{AH}{CH} = \\dfrac{BH}{AH} \\implies AH^2 = BH \\cdot CH = 4 \\cdot 9 = 36 \\implies AH = 6$."]}]'::jsonb, TRUE) RETURNING id INTO v_l4;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l1, 1, 'short_answer', 'Cho $\triangle ABC$ có $DE \parallel BC$ ($D \in AB, E \in AC$), biết $AD = 2, DB = 4, AE = 3$. Độ dài $EC$ bằng bao nhiêu?', '[]'::jsonb, '6', 'Theo định lý Thalès: $\dfrac{2}{4} = \dfrac{3}{EC} \implies EC = 6$.', 2.5, TRUE) RETURNING id INTO v_q1;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l2, 2, 'short_answer', 'Cho $\triangle ABC$ có $AB = 6, AC = 9, BC = 10$ và đường phân giác $AD$ ($D \in BC$). Độ dài $BD$ bằng bao nhiêu?', '[]'::jsonb, '4', '$\dfrac{BD}{DC} = \dfrac{6}{9} = \dfrac{2}{3}$ và $BD + DC = 10 \implies BD = 4$.', 2.5, TRUE) RETURNING id INTO v_q2;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l3, 3, 'short_answer', 'Cho $\triangle A''B''C'' \sim \triangle ABC$ theo tỉ số $k = 2$. Biết diện tích $\triangle ABC$ là $12\text{ cm}^2$, diện tích $\triangle A''B''C''$ bằng bao nhiêu $\text{cm}^2$?', '[]'::jsonb, '48', '$S_{A''B''C''} = 2^2 \cdot 12 = 48\text{ cm}^2$.', 2.5, TRUE) RETURNING id INTO v_q3;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l4, 4, 'short_answer', 'Cho $\triangle ABC$ vuông tại $A$, đường cao $AH$ có $BH = 4\text{ cm}$ và $CH = 9\text{ cm}$. Độ dài đường cao $AH$ bằng bao nhiêu cm?', '[]'::jsonb, '6', '$AH^2 = BH \cdot CH = 4 \cdot 9 = 36 \implies AH = 6\text{ cm}$.', 2.5, TRUE) RETURNING id INTO v_q4;

    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (v_g8, 'Đề kiểm tra thử Lớp 8 – CĐ 8: Thalès & Tam giác đồng dạng', 'Đề tổng hợp 4 mức độ Chuyên đề 8 Toán 8.', 15, 10.0, TRUE) RETURNING id INTO v_ex;
    INSERT INTO public.exam_questions (exam_id, question_id, order_index, points) VALUES (v_ex, v_q1, 1, 2.5), (v_ex, v_q2, 2, 2.5), (v_ex, v_q3, 3, 2.5), (v_ex, v_q4, 4, 2.5);
  END IF;

  -- ==================== CHUYÊN ĐỀ 9 (LỚP 8) ====================
  SELECT id INTO v_t FROM public.topics WHERE grade_id = v_g8 AND order_index = 9 LIMIT 1;
  IF v_t IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_t) THEN
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 1, 1, 'Công thức diện tích tam giác, hình thang và hình thoi',
     '["Tính chính xác diện tích các đa giác cơ bản."]'::jsonb,
     'Tam giác vuông: $S = \dfrac{1}{2}ab$. Hình thoi: $S = \dfrac{1}{2}d_1 d_2$. Hình thang: $S = \dfrac{(a+b)h}{2}$.',
     'Chia đa giác phức tạp thành các tam giác hoặc hình chữ nhật đơn giản.',
     '[{"id":"g8-9-1","question":"Tính diện tích hình thoi có hai đường chéo dài $10\\text{ cm}$ và $12\\text{ cm}$.","steps":["$S = \\dfrac{1}{2} \\cdot 10 \\cdot 12 = 60\\text{ cm}^2$."]}]'::jsonb, TRUE) RETURNING id INTO v_l1;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 2, 1, 'Tỉ số diện tích hai tam giác có chung chiều cao hoặc chung đáy',
     '["Khai thác tính chất: trung tuyến chia tam giác thành hai phần có diện tích bằng nhau."]'::jsonb,
     'Hai tam giác có cùng chiều cao thì tỉ số diện tích bằng tỉ số hai đáy. Trọng tâm $G$ chia $\triangle ABC$ thành $3$ tam giác $GAB, GBC, GCA$ có diện tích bằng nhau và bằng $\dfrac{1}{3}S_{ABC}$.',
     'So sánh diện tích thông qua độ dài đoạn thẳng trên cùng một đường thẳng.',
     '[{"id":"g8-9-2","question":"Cho $\\triangle ABC$ có trọng tâm $G$ và $S_{ABC} = 36\\text{ cm}^2$. Tính $S_{GAB}$.","steps":["$S_{GAB} = \\dfrac{1}{3}S_{ABC} = \\dfrac{36}{3} = 12\\text{ cm}^2$."]}]'::jsonb, TRUE) RETURNING id INTO v_l2;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 3, 1, 'Phương pháp diện tích chứng minh thẳng hàng và đẳng thức hình học',
     '["Dùng đẳng thức tổng diện tích $S_{OAB} + S_{OBC} + S_{OCA} = S_{ABC}$ để chứng minh tổng các đường cao không đổi."]'::jsonb,
     'Trong tam giác đều cạnh $a$, tổng khoảng cách từ một điểm bên trong tam giác đến $3$ cạnh luôn bằng chiều cao $h$ của tam giác đều.',
     'Tính diện tích tam giác lớn bằng tổng diện tích $3$ tam giác nhỏ đỉnh $O$.',
     '[{"id":"g8-9-3","question":"Cho điểm $O$ nằm trong $\\triangle ABC$ đều có chiều cao $h$. Gọi $x, y, z$ là khoảng cách từ $O$ đến $3$ cạnh. Chứng minh $x + y + z = h$.","steps":["$S_{ABC} = S_{OAB} + S_{OBC} + S_{OCA} \\iff \\dfrac{1}{2}ah = \\dfrac{1}{2}a(x + y + z) \\implies x + y + z = h$."]}]'::jsonb, TRUE) RETURNING id INTO v_l3;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 4, 1, 'Thử thách Olympic: Cực trị diện tích đa giác và bất đẳng thức hình học',
     '["Tìm GTLN, GTNN của diện tích hình chữ nhật, tam giác khi chu vi hoặc cạnh cố định."]'::jsonb,
     'Trong tất cả các hình chữ nhật có cùng chu vi $2p$, hình vuông có diện tích lớn nhất bằng $\left(\dfrac{p}{2}\right)^2$.',
     'Biểu diễn diện tích theo biến độ dài rồi áp dụng BĐT Cô-si (AM-GM).',
     '[{"id":"g8-9-4","question":"Tìm diện tích lớn nhất của hình chữ nhật có chu vi $20\\text{ cm}$.","steps":["Nửa chu vi $a + b = 10$. Theo AM-GM: $S = ab \\le \\dfrac{(a+b)^2}{4} = 25\\text{ cm}^2$ (khi $a = b = 5$)."]}]'::jsonb, TRUE) RETURNING id INTO v_l4;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l1, 1, 'short_answer', 'Diện tích tam giác vuông có hai cạnh góc vuông $6\text{ cm}$ và $8\text{ cm}$ bằng bao nhiêu $\text{cm}^2$?', '[]'::jsonb, '24', '$S = \dfrac{1}{2} \cdot 6 \cdot 8 = 24\text{ cm}^2$.', 2.5, TRUE) RETURNING id INTO v_q1;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l1, 2, 'short_answer', 'Diện tích hình thoi có hai đường chéo dài $10\text{ cm}$ và $12\text{ cm}$ bằng bao nhiêu $\text{cm}^2$?', '[]'::jsonb, '60', '$S = \dfrac{1}{2} \cdot 10 \cdot 12 = 60\text{ cm}^2$.', 2.5, TRUE) RETURNING id INTO v_q2;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l2, 3, 'short_answer', 'Cho $\triangle ABC$ có diện tích $36\text{ cm}^2$ và trọng tâm $G$. Diện tích $\triangle GAB$ bằng bao nhiêu $\text{cm}^2$?', '[]'::jsonb, '12', '$S_{GAB} = \dfrac{1}{3} S_{ABC} = 12\text{ cm}^2$.', 2.5, TRUE) RETURNING id INTO v_q3;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l4, 4, 'short_answer', 'Diện tích lớn nhất có thể của một hình chữ nhật có chu vi $20\text{ cm}$ là bao nhiêu $\text{cm}^2$?', '[]'::jsonb, '25', 'Nửa chu vi là $10$, $S = ab \le \dfrac{10^2}{4} = 25\text{ cm}^2$.', 2.5, TRUE) RETURNING id INTO v_q4;

    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (v_g8, 'Đề kiểm tra thử Lớp 8 – CĐ 9: Diện tích đa giác & Cực trị hình học', 'Đề tổng hợp 4 mức độ Chuyên đề 9 Toán 8.', 15, 10.0, TRUE) RETURNING id INTO v_ex;
    INSERT INTO public.exam_questions (exam_id, question_id, order_index, points) VALUES (v_ex, v_q1, 1, 2.5), (v_ex, v_q2, 2, 2.5), (v_ex, v_q3, 3, 2.5), (v_ex, v_q4, 4, 2.5);
  END IF;

  -- ==================== CHUYÊN ĐỀ 10 (LỚP 8) ====================
  SELECT id INTO v_t FROM public.topics WHERE grade_id = v_g8 AND order_index = 10 LIMIT 1;
  IF v_t IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_t) THEN
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 1, 1, 'Xác suất thực nghiệm, xác suất cổ điển và đếm đường chéo đa giác',
     '["Tính xác suất biến cố đồng khả năng và số đường chéo đa giác lồi $n$ cạnh."]'::jsonb,
     'Số đường chéo của đa giác lồi $n$ cạnh là $\dfrac{n(n - 3)}{2}$. Xác suất $P(A) = \dfrac{n(A)}{n(\Omega)}$.',
     'Liệt kê đầy đủ không gian mẫu $n(\Omega)$ và số kết quả thuận lợi $n(A)$.',
     '[{"id":"g8-10-1","question":"Một đa giác lồi $6$ cạnh (lục giác) có bao nhiêu đường chéo?","steps":["Số đường chéo là $\\dfrac{6(6 - 3)}{2} = 9$ đường chéo."]}]'::jsonb, TRUE) RETURNING id INTO v_l1;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 2, 1, 'Nguyên lý Dirichlet hình học (chia hình vuông, tam giác thành miền nhỏ)',
     '["Áp dụng Dirichlet để chứng minh tồn tại $2$ điểm có khoảng cách nhỏ hơn hoặc bằng một ngưỡng."]'::jsonb,
     'Chia hình vuông cạnh $1$ thành $4$ hình vuông nhỏ cạnh $\dfrac{1}{2}$; hai điểm bất kỳ trong cùng hình vuông nhỏ có khoảng cách tối đa bằng đường chéo $\dfrac{\sqrt{2}}{2}$.',
     'Chia hình lớn thành $k$ hình nhỏ đồng dạng sao cho nếu lấy $k + 1$ điểm thì có ít nhất $2$ điểm rơi vào cùng $1$ hình nhỏ.',
     '[{"id":"g8-10-2","question":"Lấy $5$ điểm bất kỳ trong hình vuông cạnh $1$. Chứng minh tồn tại $2$ điểm có khoảng cách không vượt quá $\\dfrac{\\sqrt{2}}{2}$.","steps":["Chia hình vuông cạnh $1$ thành $4$ hình vuông con cạnh $0{,}5$.","Có $5$ điểm đặt vào $4$ ô nên có ít nhất $2$ điểm cùng thuộc $1$ ô vuông con.","Khoảng cách giữa $2$ điểm đó không vượt quá đường chéo ô con là $\\sqrt{0{,}5^2 + 0{,}5^2} = \\dfrac{\\sqrt{2}}{2}$."]}]'::jsonb, TRUE) RETURNING id INTO v_l2;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 3, 1, 'Lý thuyết đồ thị đơn giản (Bậc của đỉnh và tính chẵn lẻ)',
     '["Nắm vững định lý: tổng bậc của tất cả các đỉnh trong đồ thị bằng $2$ lần số cạnh (luôn là số chẵn)."]'::jsonb,
     'Trong mọi đồ thị, số đỉnh có bậc lẻ luôn là một số chẵn.',
     'Biểu diễn người/đối tượng là đỉnh, quan hệ kết bạn/nối đường là cạnh rồi cộng tổng bậc.',
     '[{"id":"g8-10-3","question":"Trong một lớp học có $25$ bạn, có thể xảy ra trường hợp mỗi bạn đều quen đúng $3$ bạn khác trong lớp không?","steps":["Tổng số lượt quen bằng $25 \\cdot 3 = 75$ (là số lẻ).","Vì mỗi cặp quen nhau đóng góp $2$ vào tổng bậc nên tổng số lượt quen phải là số chẵn.","Vô lý, nên không thể xảy ra."]}]'::jsonb, TRUE) RETURNING id INTO v_l3;

    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published) VALUES
    (v_t, 4, 1, 'Thử thách Olympic: Bất biến tô màu bàn cờ và bài toán phủ Domino',
     '["Sử dụng tô màu đen-trắng để chứng minh không thể lát kín bàn cờ bị khuyết $2$ ô cùng màu."]'::jsonb,
     'Mỗi quân Domino $1 \times 2$ luôn phủ đúng $1$ ô đen và $1$ ô trắng. Do đó điều kiện cần để lát kín hình là số ô đen phải bằng số ô trắng.',
     'Tô màu xen kẽ kiểu bàn cờ vua rồi đếm số ô đen và số ô trắng còn lại.',
     '[{"id":"g8-10-4","question":"Bàn cờ vua $8 \\times 8$ bị cắt bỏ $2$ ô ở hai góc đối diện. Có thể dùng $31$ quân Domino $1 \\times 2$ để lát kín phần còn lại không?","steps":["Hai ô ở hai góc đối diện của bàn cờ $8 \\times 8$ luôn có cùng màu (giả sử cùng màu trắng).","Khi cắt bỏ $2$ ô trắng, bàn cờ còn $32$ ô đen và $30$ ô trắng.","Mỗi quân Domino phủ đúng $1$ ô đen và $1$ ô trắng nên $31$ quân Domino phải phủ $31$ ô đen và $31$ ô trắng.","Vì $32 \\neq 30$ nên không thể lát kín được."]}]'::jsonb, TRUE) RETURNING id INTO v_l4;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l1, 1, 'short_answer', 'Một lục giác lồi ($6$ cạnh) có tất cả bao nhiêu đường chéo?', '[]'::jsonb, '9', 'Số đường chéo là $\dfrac{6(6-3)}{2} = 9$.', 2.5, TRUE) RETURNING id INTO v_q1;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l1, 2, 'multiple_choice', 'Gieo một con xúc xắc cân đối $6$ mặt một lần. Xác suất để xuất hiện mặt có số chấm chẵn là:', '[{"key":"A","text":"$\\dfrac{1}{3}$"},{"key":"B","text":"$\\dfrac{1}{2}$"},{"key":"C","text":"$\\dfrac{2}{3}$"},{"key":"D","text":"$\\dfrac{1}{6}$"}]'::jsonb, 'B', 'Có $3$ mặt chẵn ($2, 4, 6$) trên $6$ mặt, nên xác suất là $\dfrac{3}{6} = \dfrac{1}{2}$.', 2.5, TRUE) RETURNING id INTO v_q2;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l2, 3, 'short_answer', 'Cần lấy ít nhất bao nhiêu điểm trong hình vuông cạnh $1$ để chắc chắn có $2$ điểm có khoảng cách không quá $\dfrac{\sqrt{2}}{2}$?', '[]'::jsonb, '5', 'Chia hình vuông thành $4$ ô vuông con cạnh $0{,}5$, cần ít nhất $4 + 1 = 5$ điểm.', 2.5, TRUE) RETURNING id INTO v_q3;
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice) VALUES
    (v_t, v_l4, 4, 'multiple_choice', 'Bàn cờ $8 \times 8$ bị cắt bỏ $2$ ô ở hai góc đối diện. Có thể lát kín phần còn lại bằng các quân Domino $1 \times 2$ không?', '[{"key":"A","text":"Có thể lát kín"},{"key":"B","text":"Không thể vì số ô đen và ô trắng không bằng nhau"},{"key":"C","text":"Chỉ lát được nếu xoay dọc Domino"},{"key":"D","text":"Tùy thuộc vào vị trí đặt quân đầu tiên"}]'::jsonb, 'B', 'Hai góc đối diện cùng màu nên sau khi cắt còn $32$ ô màu này và $30$ ô màu kia, không thể lát kín.', 2.5, TRUE) RETURNING id INTO v_q4;

    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (v_g8, 'Đề kiểm tra thử Lớp 8 – CĐ 10: Tổ hợp, Logic & Xác suất', 'Đề tổng hợp 4 mức độ Chuyên đề 10 Toán 8.', 15, 10.0, TRUE) RETURNING id INTO v_ex;
    INSERT INTO public.exam_questions (exam_id, question_id, order_index, points) VALUES (v_ex, v_q1, 1, 2.5), (v_ex, v_q2, 2, 2.5), (v_ex, v_q3, 3, 2.5), (v_ex, v_q4, 4, 2.5);
  END IF;
END $seed8b$;
