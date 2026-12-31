-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH
-- Seed 013: Kích hoạt Khối 8 và nạp 10 chuyên đề Toán nâng cao Lớp 8
-- ============================================================================

UPDATE public.grades
SET is_active = TRUE, name = 'Toán nâng cao Lớp 8 (Olympiad Math 8)'
WHERE level = 8;

INSERT INTO public.topics (grade_id, order_index, title, description, is_published)
SELECT
  g.id,
  v.order_index,
  v.title,
  v.description,
  TRUE
FROM public.grades g
CROSS JOIN (
  VALUES
    (1, 'Đa thức, hằng đẳng thức mở rộng và chia đa thức', 'Hằng đẳng thức bậc ba, bậc n, định lý Bézout, lược đồ Horner và bài toán chia hết đa thức.'),
    (2, 'Phân tích đa thức thành nhân tử nâng cao', 'Phương pháp hệ số bất định, xét giá trị riêng, đa thức đối xứng và hoán vị vòng quanh.'),
    (3, 'Phân thức đại số và rút gọn biểu thức', 'Biến đổi phân thức hữu tỉ phức tạp, phân thức có điều kiện và tính giá trị biểu thức.'),
    (4, 'Phương trình bậc nhất, phương trình tích và phương trình chứa ẩn ở mẫu', 'Kỹ thuật đặt ẩn phụ, phương trình bậc cao đưa về bậc hai và phương trình chứa dấu giá trị tuyệt đối.'),
    (5, 'Bất phương trình, bất đẳng thức và cực trị đại số', 'Bất đẳng thức Cô-si (AM-GM), Bunyakovsky (Cauchy-Schwarz) cho 2–3 số và kỹ thuật chọn điểm rơi.'),
    (6, 'Hàm số bậc nhất, đồ thị và phương trình nghiệm nguyên', 'Tọa độ, hệ số góc, phương trình nghiệm nguyên bậc hai và phương trình ước số nâng cao.'),
    (7, 'Tứ giác nâng cao (Hình thang, Hình bình hành, Chữ nhật, Thoi, Vuông)', 'Đường trung bình của tam giác và hình thang, tính chất đối xứng tâm, đối xứng trục.'),
    (8, 'Định lý Thalès và Tam giác đồng dạng', 'Định lý Thalès thuận – đảo, tính chất đường phân giác, 3 trường hợp đồng dạng và hệ thức lượng cơ bản.'),
    (9, 'Diện tích đa giác và các bài toán chứng minh hình học', 'Phương pháp diện tích chứng minh thẳng hàng, đồng quy, tỉ số đoạn thẳng và cực trị hình học.'),
    (10, 'Tổ hợp, logic, bất biến và xác suất cơ bản', 'Đồ thị đơn giản, nguyên lý Dirichlet nâng cao, bất biến, trò chơi và xác suất thực nghiệm.')
) AS v(order_index, title, description)
WHERE g.level = 8
ON CONFLICT (grade_id, order_index) DO NOTHING;
