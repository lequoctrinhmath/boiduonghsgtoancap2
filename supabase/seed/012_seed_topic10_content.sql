-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH
-- Seed 012: Nạp Chuyên đề 10 Lớp 7 - Tổ hợp, logic và toán tư duy
-- ============================================================================

DO $seed10$
DECLARE
  v_grade7_id INTEGER;
  v_topic10_id UUID;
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
  SELECT id INTO v_topic10_id FROM public.topics WHERE grade_id = v_grade7_id AND order_index = 10 LIMIT 1;

  IF v_topic10_id IS NULL THEN
    RAISE NOTICE 'Chưa có chuyên đề 10 lớp 7. Hãy chạy 002_seed_grade7_topics.sql trước.';
    RETURN;
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.lessons WHERE topic_id = v_topic10_id) THEN
    -- MỨC 1: CỦNG CỐ KIẾN THỨC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic10_id, 1, 1,
      'Quy tắc cộng, quy tắc nhân và bài toán đếm cơ bản',
      '["Phân biệt và áp dụng đúng quy tắc cộng và quy tắc nhân trong bài toán đếm.", "Biết cách đếm số đoạn thẳng, số bắt tay và lập số tự nhiên có điều kiện."]'::jsonb,
      'Quy tắc nhân: Nếu một công việc gồm $k$ công đoạn liên tiếp, công đoạn $i$ có $n_i$ cách chọn thì tổng số cách là $n_1 \cdot n_2 \cdots n_k$. Số cặp chọn từ $n$ phần tử phân biệt là $\dfrac{n(n - 1)}{2}$.',
      'Bước 1: Xác định xem công việc chia thành các trường hợp rời nhau (cộng) hay các bước liên tiếp (nhân). Bước 2: Ưu tiên chọn chữ số có điều kiện ràng buộc trước (hàng đơn vị chẵn/lẻ, hàng đầu khác $0$).',
      '[{"id":"ex-10-1","question":"Từ các chữ số $\\{0, 1, 2, 3, 4\\}$ có thể lập được bao nhiêu số tự nhiên có $3$ chữ số đôi một khác nhau?","steps":["Chọn chữ số hàng trăm: khác $0$ nên có $4$ cách chọn.","Chọn chữ số hàng chục: khác chữ số hàng trăm nên còn $4$ cách chọn.","Chọn chữ số hàng đơn vị: khác hai chữ số đã chọn nên còn $3$ cách chọn.","Theo quy tắc nhân, có $4 \\cdot 4 \\cdot 3 = 48$ số."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson1_id;

    -- MỨC 2: VẬN DỤNG NÂNG CAO
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic10_id, 2, 1,
      'Nguyên lý Dirichlet (Nguyên lý chuồng bồ câu) và bài toán suy luận xấu nhất',
      '["Hiểu bản chất nguyên lý Dirichlet: nhốt $n+1$ thỏ vào $n$ chuồng thì có ít nhất $1$ chuồng chứa từ $2$ thỏ trở lên.", "Giải các bài toán tìm số lượng tối thiểu cần lấy để chắc chắn thỏa mãn điều kiện."]'::jsonb,
      'Nguyên lý Dirichlet tổng quát: Nếu chia $N$ đối tượng vào $k$ nhóm mà $N > k \cdot m$ thì tồn tại ít nhất một nhóm chứa từ $m + 1$ đối tượng trở lên.',
      'Xác định rõ đâu là "thỏ" (đối tượng), đâu là "chuồng" (nhóm tính chất, ví dụ số dư khi chia cho $m$). Với bài toán "lấy ít nhất bao nhiêu", xét trường hợp xấu nhất (chưa thỏa mãn) rồi cộng thêm $1$.',
      '[{"id":"ex-10-2","question":"Chứng minh rằng trong $6$ số nguyên bất kỳ luôn chọn được $2$ số có hiệu chia hết cho $5$.","steps":["Khi chia một số nguyên cho $5$, có $5$ khả năng số dư là $\\{0, 1, 2, 3, 4\\}$ (xem là $5$ chuồng).","Có $6$ số nguyên (xem là $6$ con thỏ) xếp vào $5$ chuồng số dư.","Theo nguyên lý Dirichlet, tồn tại ít nhất $2$ số có cùng số dư khi chia cho $5$.","Hiệu của hai số cùng số dư khi chia cho $5$ luôn chia hết cho $5$."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson2_id;

    -- MỨC 3: HỌC SINH GIỎI
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic10_id, 3, 1,
      'Phương pháp suy luận logic và nguyên lý cực hạn trong tổ hợp',
      '["Sử dụng bảng chân trị / phương pháp loại trừ để giải các bài toán nói thật – nói dối.", "Áp dụng nguyên lý cực hạn (xét phần tử lớn nhất hoặc nhỏ nhất) để chứng minh."]'::jsonb,
      'Trong một tập hữu hạn khác rỗng các số thực, luôn tồn tại phần tử lớn nhất và phần tử nhỏ nhất. Kỹ thuật phản chứng: giả sử điều ngược lại đúng và dẫn đến mâu thuẫn.',
      'Với bài toán suy luận đúng/sai, giả sử một người nói thật (hoặc nói dối), suy ra tính đúng/sai của các câu còn lại và kiểm tra xem có mâu thuẫn với giả thiết không.',
      '[{"id":"ex-10-3","question":"Trong một giải đấu cờ vua có $15$ kỳ thủ thi đấu vòng tròn một lượt (hai người bất kỳ đấu với nhau đúng $1$ ván). Chứng minh rằng tại mọi thời điểm luôn có ít nhất $2$ kỳ thủ có số ván đã đấu bằng nhau.","steps":["Mỗi kỳ thủ có thể đấu từ $0$ đến $14$ ván (có $15$ khả năng số ván).","Tuy nhiên, không thể đồng thời có một kỳ thủ đấu $0$ ván (chưa đấu với ai) và một kỳ thủ đấu $14$ ván (đã đấu với tất cả mọi người).","Do đó, số ván đã đấu thực tế của $15$ kỳ thủ chỉ rơi vào tối đa $14$ giá trị khác nhau.","Theo nguyên lý Dirichlet, luôn có ít nhất $2$ kỳ thủ có cùng số ván đã đấu."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson3_id;

    -- MỨC 4: THỬ THÁCH OLYMPIC
    INSERT INTO public.lessons (topic_id, level, order_index, title, objectives, core_knowledge, solving_methods, examples, is_published)
    VALUES (
      v_topic10_id, 4, 1,
      'Thử thách Olympic: Phương pháp bất biến và tô màu bàn cờ',
      '["Tìm đại lượng bất biến (tính chẵn lẻ, tổng không đổi, số dư mod $m$) qua các bước biến đổi.", "Sử dụng kỹ thuật tô màu đen-trắng (bàn cờ) để chứng minh không thể phủ hình hoặc di chuyển."]'::jsonb,
      'Tính chẵn lẻ của $a + b$ và $|a - b|$ luôn giống nhau: $$a + b \equiv |a - b| \pmod{2}.$$ Một đại lượng không thay đổi sau mỗi phép biến đổi gọi là **bất biến**.',
      'Bước 1: Quan sát trạng thái ban đầu và trạng thái kết thúc. Bước 2: Tìm đại lượng giữ nguyên (bất biến) hoặc chỉ thay đổi theo một chiều (đơn biến) sau mỗi thao tác.',
      '[{"id":"ex-10-4","question":"Trên bảng viết $2025$ số tự nhiên từ $1$ đến $2025$. Mỗi lần xóa hai số $a, b$ bất kỳ và viết lên bảng số $|a - b|$. Sau $2024$ lần thực hiện, trên bảng còn lại đúng $1$ số. Hỏi số cuối cùng đó là số chẵn hay số lẻ?","steps":["Gọi $S$ là tổng các số hiện có trên bảng. Ban đầu $S = 1 + 2 + \\dots + 2025 = \\dfrac{2025 \\cdot 2026}{2} = 2025 \\cdot 1013$, là một số lẻ.","Sau mỗi bước xóa $a, b$ và thay bằng $|a - b|$, tổng $S$ thay đổi một lượng là $(a + b) - |a - b| = 2 \\min(a, b)$, luôn là số chẵn.","Vì ban đầu $S$ lẻ và mỗi bước chỉ thay đổi một số chẵn nên tính lẻ của tổng $S$ là bất biến.","Do đó số cuối cùng còn lại trên bảng chắc chắn là số lẻ."]}]'::jsonb,
      TRUE
    ) RETURNING id INTO v_lesson4_id;

    -- CÂU HỎI LUYỆN TẬP (4 mức độ)
    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic10_id, v_lesson1_id, 1, 'short_answer',
      'Từ tập chữ số $\{1, 2, 3, 4, 5\}$ có thể lập được bao nhiêu số tự nhiên chẵn có $2$ chữ số (các chữ số có thể lặp lại)?',
      '[]'::jsonb,
      '10',
      'Chữ số hàng đơn vị phải chẵn nên có $2$ cách chọn ($2$ hoặc $4$). Chữ số hàng chục có $5$ cách chọn. Tổng cộng có $5 \cdot 2 = 10$ số.',
      2.5, TRUE
    ) RETURNING id INTO v_q1_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic10_id, v_lesson2_id, 2, 'short_answer',
      'Trong hộp có $5$ viên bi đỏ, $7$ viên bi xanh và $4$ viên bi vàng. Cần lấy ra ít nhất bao nhiêu viên bi (không nhìn) để chắc chắn có ít nhất $2$ viên bi cùng màu?',
      '[]'::jsonb,
      '4',
      'Trường hợp xấu nhất là lấy được $3$ viên bi thuộc $3$ màu khác nhau. Khi lấy thêm viên thứ $4$, chắc chắn có ít nhất $2$ viên cùng màu.',
      2.5, TRUE
    ) RETURNING id INTO v_q2_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic10_id, v_lesson3_id, 3, 'short_answer',
      'Trong một buổi gặp mặt có $10$ học sinh, mỗi bạn bắt tay với tất cả các bạn còn lại đúng $1$ lần. Có tất cả bao nhiêu cái bắt tay?',
      '[]'::jsonb,
      '45',
      'Số cái bắt tay bằng số cặp chọn từ $10$ học sinh: $\dfrac{10 \cdot 9}{2} = 45$ cái bắt tay.',
      2.5, TRUE
    ) RETURNING id INTO v_q3_id;

    INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
    VALUES (
      v_topic10_id, v_lesson4_id, 4, 'multiple_choice',
      'Trên bảng viết các số $1, 2, 3, \dots, 2025$. Mỗi lần xóa hai số $a, b$ và thay bằng $|a - b|$. Số cuối cùng còn lại trên bảng sẽ là:',
      '[{"key":"A","text":"Số chẵn"},{"key":"B","text":"Số lẻ"},{"key":"C","text":"Có thể chẵn hoặc lẻ"},{"key":"D","text":"Luôn bằng $0$"}]'::jsonb,
      'B',
      'Tổng ban đầu $1 + 2 + \dots + 2025 = 2025 \cdot 1013$ là số lẻ. Tính chẵn lẻ của tổng các số trên bảng là bất biến sau mỗi lần thay $a, b$ bằng $|a - b|$, nên số cuối cùng luôn là số lẻ.',
      2.5, TRUE
    ) RETURNING id INTO v_q4_id;

    -- ĐỀ THI THỬ CHUYÊN ĐỀ 10
    INSERT INTO public.exams (grade_id, title, description, duration_minutes, total_points, is_published)
    VALUES (
      v_grade7_id,
      'Đề kiểm tra thử Chuyên đề 10: Tổ hợp, Logic & Toán tư duy',
      'Đề luyện tập tổng hợp 4 mức độ chuyên đề Tổ hợp và Logic lớp 7.',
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
END $seed10$;
