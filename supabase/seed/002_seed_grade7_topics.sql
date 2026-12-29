-- ============================================================================
-- TOÁN THẦY TRỊNH – OLYMPIAD MATH 7
-- Seed 002: Khởi tạo 4 khối Cấp 2 và 10 chuyên đề Toán nâng cao lớp 7
-- ============================================================================

INSERT INTO public.grades (level, name, is_active) VALUES
  (6, 'Toán nâng cao Lớp 6', FALSE),
  (7, 'Toán nâng cao Lớp 7 (Olympiad Math 7)', TRUE),
  (8, 'Toán nâng cao Lớp 8', FALSE),
  (9, 'Toán nâng cao Lớp 9', FALSE)
ON CONFLICT (level) DO NOTHING;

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
    (1, 'Số hữu tỉ và các bài toán chia hết', 'Tính chất chia hết trên tập số nguyên, đồng dư thức cơ bản và bài toán chữ số tận cùng.'),
    (2, 'Lũy thừa và các bài toán số học', 'Các phép biến đổi lũy thừa bậc cao, so sánh lũy thừa và tìm số nguyên thỏa mãn điều kiện.'),
    (3, 'Tìm x và biểu thức đại số', 'Phương trình chứa dấu giá trị tuyệt đối, biến đổi phân thức và rút gọn biểu thức có quy luật.'),
    (4, 'Phân tích đa thức và chứng minh đẳng thức', 'Hằng đẳng thức mở rộng, kỹ thuật tách hạng tử, thêm bớt và chứng minh đẳng thức có điều kiện.'),
    (5, 'Tỉ lệ thức và dãy tỉ số bằng nhau', 'Tính chất dãy tỉ số bằng nhau nâng cao, đặt ẩn phụ k và ứng dụng giải toán có lời văn.'),
    (6, 'Bất đẳng thức và cực trị', 'Đánh giá giá trị lớn nhất, nhỏ nhất của biểu thức đại số, bất đẳng thức cơ bản và điểm rơi.'),
    (7, 'Phương trình và bài toán tìm nghiệm', 'Phương trình nghiệm nguyên, phương trình chứa tham số và các kỹ thuật đánh giá kẹp nghiệm.'),
    (8, 'Hình học tam giác nâng cao', 'Các trường hợp bằng nhau của tam giác, tam giác cân, đều, vuông cân và đường phụ kinh điển.'),
    (9, 'Các bài toán chứng minh hình học', 'Chứng minh ba điểm thẳng hàng, ba đường đồng quy, quan hệ vuông góc và bất đẳng thức hình học.'),
    (10, 'Tổ hợp, logic và toán tư duy', 'Nguyên lý Dirichlet, bất biến, tô màu, đếm nâng cao và các bài toán suy luận logic Olympic.')
) AS v(order_index, title, description)
WHERE g.level = 7
ON CONFLICT (grade_id, order_index) DO NOTHING;
