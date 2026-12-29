/**
 * DỮ LIỆU MẪU GIAI ĐOẠN 2 (CHỈ DÙNG ĐỂ XEM TRƯỚC GIAO DIỆN)
 * Ở Giai đoạn 3, dữ liệu này sẽ được thay thế hoàn toàn bằng Supabase PostgreSQL.
 */

export const LEARNING_LEVELS = [
  { id: 1, name: 'Mức 1: Củng cố kiến thức', short: 'Mức 1', badgeClass: 'bg-emerald-50 text-emerald-700 border-emerald-200' },
  { id: 2, name: 'Mức 2: Vận dụng nâng cao', short: 'Mức 2', badgeClass: 'bg-green-100 text-green-800 border-green-300' },
  { id: 3, name: 'Mức 3: Học sinh giỏi', short: 'Mức 3', badgeClass: 'bg-amber-50 text-amber-800 border-amber-200' },
  { id: 4, name: 'Mức 4: Thử thách Olympic', short: 'Mức 4', badgeClass: 'bg-red-50 text-brand-red border-red-200' },
]

export const SAMPLE_TOPICS = [
  {
    id: 'cd-01',
    order: 1,
    title: 'Số hữu tỉ và các bài toán chia hết',
    description: 'Tính chất chia hết trên tập số nguyên, đồng dư thức cơ bản và bài toán chữ số tận cùng.',
    progress: 45,
    lessonCount: 8,
  },
  {
    id: 'cd-02',
    order: 2,
    title: 'Lũy thừa và các bài toán số học',
    description: 'Các phép biến đổi lũy thừa bậc cao, so sánh lũy thừa và tìm số nguyên thỏa mãn điều kiện.',
    progress: 25,
    lessonCount: 8,
  },
  {
    id: 'cd-03',
    order: 3,
    title: 'Tìm x và biểu thức đại số',
    description: 'Phương trình chứa dấu giá trị tuyệt đối, biến đổi phân thức và rút gọn biểu thức có quy luật.',
    progress: 60,
    lessonCount: 7,
  },
  {
    id: 'cd-04',
    order: 4,
    title: 'Phân tích đa thức và chứng minh đẳng thức',
    description: 'Hằng đẳng thức mở rộng, kỹ thuật tách hạng tử, thêm bớt và chứng minh đẳng thức có điều kiện.',
    progress: 10,
    lessonCount: 6,
  },
  {
    id: 'cd-05',
    order: 5,
    title: 'Tỉ lệ thức và dãy tỉ số bằng nhau',
    description: 'Tính chất dãy tỉ số bằng nhau nâng cao, đặt ẩn phụ k và ứng dụng giải toán có lời văn.',
    progress: 80,
    lessonCount: 6,
  },
  {
    id: 'cd-06',
    order: 6,
    title: 'Bất đẳng thức và cực trị',
    description: 'Đánh giá giá trị lớn nhất, nhỏ nhất của biểu thức đại số, bất đẳng thức cơ bản và điểm rơi.',
    progress: 0,
    lessonCount: 7,
  },
  {
    id: 'cd-07',
    order: 7,
    title: 'Phương trình và bài toán tìm nghiệm',
    description: 'Phương trình nghiệm nguyên, phương trình chứa tham số và các kỹ thuật đánh giá kẹp nghiệm.',
    progress: 0,
    lessonCount: 6,
  },
  {
    id: 'cd-08',
    order: 8,
    title: 'Hình học tam giác nâng cao',
    description: 'Các trường hợp bằng nhau của tam giác, tam giác cân, đều, vuông cân và đường phụ kinh điển.',
    progress: 30,
    lessonCount: 9,
  },
  {
    id: 'cd-09',
    order: 9,
    title: 'Các bài toán chứng minh hình học',
    description: 'Chứng minh ba điểm thẳng hàng, ba đường đồng quy, quan hệ vuông góc và bất đẳng thức hình học.',
    progress: 0,
    lessonCount: 8,
  },
  {
    id: 'cd-10',
    order: 10,
    title: 'Tổ hợp, logic và toán tư duy',
    description: 'Nguyên lý Dirichlet, bất biến, tô màu, đếm nâng cao và các bài toán suy luận logic Olympic.',
    progress: 15,
    lessonCount: 6,
  },
]

export const SAMPLE_ASSIGNMENTS = [
  {
    id: 'bt-1',
    title: 'Chuyên đề 1 – Mức 3: Bài toán chia hết & đồng dư',
    topicId: 'cd-01',
    dueText: 'Hạn nộp: 20:00 hôm nay',
    urgent: true,
    questionCount: 6,
  },
  {
    id: 'bt-2',
    title: 'Chuyên đề 5 – Mức 2: Dãy tỉ số bằng nhau nâng cao',
    topicId: 'cd-05',
    dueText: 'Hạn nộp: Thứ Sáu, 21:00',
    urgent: false,
    questionCount: 8,
  },
]

export const SAMPLE_LESSON_DETAIL = {
  topicId: 'cd-01',
  topicTitle: 'Số hữu tỉ và các bài toán chia hết',
  lessonsByLevel: {
    1: [
      {
        id: 'l-1-1',
        title: 'Tính chất chia hết của tổng và tích',
        objectives: [
          'Nắm vững tính chất chia hết của tổng, hiệu và tích hai hay nhiều số nguyên.',
          'Biết vận dụng phân tích một biểu thức thành tích để chứng minh chia hết.',
        ],
        coreKnowledge:
          'Nếu $a \\vdots m$ và $b \\vdots m$ thì $(a + b) \\vdots m$ và $(a - b) \\vdots m$. Ngoài ra, tích của $n$ số nguyên liên tiếp luôn chia hết cho $n!$, đặc biệt tích $3$ số nguyên liên tiếp luôn chia hết cho $6$.',
        solvingMethods:
          'Bước 1: Phân tích biểu thức đa thức thành nhân tử. Bước 2: Nhận diện các thừa số là số nguyên liên tiếp hoặc tách hạng tử để xuất hiện bội của số chia.',
        examples: [
          {
            id: 'ex-1',
            question: 'Chứng minh rằng với mọi số nguyên $n$, biểu thức $A = n^3 - n$ luôn chia hết cho $6$.',
            steps: [
              'Ta phân tích đa thức thành nhân tử: $A = n^3 - n = n(n^2 - 1) = (n - 1)n(n + 1)$.',
              'Vì $(n - 1)$, $n$, $(n + 1)$ là $3$ số nguyên liên tiếp nên có ít nhất một số chia hết cho $2$ và đúng một số chia hết cho $3$.',
              'Mà $(2, 3) = 1$ nên $A \\vdots (2 \\cdot 3) = 6$ với mọi $n \\in \\mathbb{Z}$.',
            ],
          },
        ],
        practiceExercises: [
          {
            id: 'p-1',
            type: 'Tự luyện',
            question: 'Chứng minh rằng $B = n(n + 1)(2n + 1)$ chia hết cho $6$ với mọi $n \\in \\mathbb{Z}$.',
            answer: 'Phân tích $2n + 1 = (n - 1) + (n + 2)$, từ đó $B = (n - 1)n(n + 1) + n(n + 1)(n + 2) \\vdots 6$.',
          },
        ],
        advancedExercises: [
          {
            id: 'a-1',
            type: 'Nâng cao',
            question: 'Tìm tất cả các số nguyên $n$ sao cho $n^2 + 3n + 5$ chia hết cho $n + 1$.',
            answer: 'Ta có $n^2 + 3n + 5 = (n + 1)(n + 2) + 3$. Để chia hết cho $n + 1$ thì $3 \\vdots (n + 1)$, suy ra $n \\in \\{-4, -2, 0, 2\\}$.',
          },
        ],
      },
    ],
    2: [
      {
        id: 'l-2-1',
        title: 'Kỹ thuật xét số dư và tách phần nguyên',
        objectives: [
          'Thành thạo phương pháp xét các trường hợp số dư khi chia cho $3, 4, 5$.',
          'Giải quyết các bài toán tìm $x \\in \\mathbb{Z}$ để phân thức nhận giá trị nguyên.',
        ],
        coreKnowledge:
          'Mọi số chính phương khi chia cho $3$ chỉ có thể dư $0$ hoặc $1$; khi chia cho $4$ chỉ có thể dư $0$ hoặc $1$: $$n^2 \\equiv 0 \\text{ hoặc } 1 \\pmod{4}$$',
        solvingMethods:
          'Sử dụng phép chia có dư $n = kq + r$ với $0 \\le r < k$, thay vào biểu thức cần chứng minh để kiểm tra từng trường hợp $r$.',
        examples: [
          {
            id: 'ex-2',
            question: 'Chứng minh rằng $n^2 + 2$ không chia hết cho $4$ với mọi số nguyên $n$.',
            steps: [
              'Nếu $n = 2k$ ($k \\in \\mathbb{Z}$) thì $n^2 + 2 = 4k^2 + 2$, chia $4$ dư $2$.',
              'Nếu $n = 2k + 1$ thì $n^2 + 2 = 4k^2 + 4k + 3 = 4k(k + 1) + 3$, chia $4$ dư $3$.',
              'Vậy trong mọi trường hợp, $n^2 + 2$ không chia hết cho $4$.',
            ],
          },
        ],
        practiceExercises: [
          {
            id: 'p-2',
            type: 'Tự luyện',
            question: 'Chứng minh rằng $p^2 - 1 \\vdots 24$ với mọi số nguyên tố $p > 3$.',
            answer: 'Vì $p > 3$ là số nguyên tố nên $p$ lẻ ($p^2 - 1 \\vdots 8$) và $p$ không chia hết cho $3$ ($p^2 - 1 \\vdots 3$). Do $(8, 3) = 1$ nên $p^2 - 1 \\vdots 24$.',
          },
        ],
        advancedExercises: [
          {
            id: 'a-2',
            type: 'Nâng cao',
            question: 'Tìm các số nguyên $x, y$ thỏa mãn $x^2 + y^2 = 2027$.',
            answer: 'Vì $2027 \\equiv 3 \\pmod{4}$ mà tổng hai số chính phương $x^2 + y^2$ chia $4$ chỉ có thể dư $0, 1$ hoặc $2$ nên phương trình vô nghiệm nguyên.',
          },
        ],
      },
    ],
    3: [
      {
        id: 'l-3-1',
        title: 'Đồng dư thức và bài toán tìm chữ số tận cùng',
        objectives: [
          'Sử dụng ký hiệu đồng dư $a \\equiv b \\pmod{m}$ một cách chính xác.',
          'Tìm $1$ hoặc $2$ chữ số tận cùng của lũy thừa bậc lớn.',
        ],
        coreKnowledge:
          'Nếu $a \\equiv b \\pmod{m}$ và $c \\equiv d \\pmod{m}$ thì: $$a + c \\equiv b + d \\pmod{m}, \\quad a^k \\equiv b^k \\pmod{m} \\; (k \\in \\mathbb{N}^*)$$',
        solvingMethods:
          'Tìm số mũ $k$ nhỏ nhất sao cho $a^k \\equiv \\pm 1 \\pmod{m}$ (hoặc lặp lại chu kỳ theo $\\pmod{10}$, $\\pmod{100}$).',
        examples: [
          {
            id: 'ex-3',
            question: 'Tìm hai chữ số tận cùng của số $A = 7^{2026}$.',
            steps: [
              'Ta có $7^2 = 49$, suy ra $7^4 = 49^2 = 2401 \\equiv 1 \\pmod{100}$.',
              'Phân tích số mũ: $2026 = 4 \\cdot 506 + 2$.',
              'Do đó $7^{2026} = (7^4)^{506} \\cdot 7^2 \\equiv 1^{506} \\cdot 49 \\equiv 49 \\pmod{100}$.',
              'Vậy hai chữ số tận cùng của $7^{2026}$ là $49$.',
            ],
          },
        ],
        practiceExercises: [
          {
            id: 'p-3',
            type: 'Tự luyện',
            question: 'Tìm số dư khi chia $2^{100}$ cho $7$.',
            answer: 'Vì $2^3 = 8 \\equiv 1 \\pmod{7}$ và $100 = 3 \\cdot 33 + 1$ nên $2^{100} = (2^3)^{33} \\cdot 2 \\equiv 2 \\pmod{7}$. Số dư là $2$.',
          },
        ],
        advancedExercises: [
          {
            id: 'a-3',
            type: 'Nâng cao',
            question: 'Chứng minh rằng $2025^{2026} + 2027^{2026}$ chia hết cho $2026$.',
            answer: 'Ta có $2025 \\equiv -1 \\pmod{2026}$ và $2027 \\equiv 1 \\pmod{2026}$. Nhưng chú ý số mũ chẵn: kiểm tra lại bài toán với dấu trừ: $2027^{2026} - 2025^{2026} \\equiv 1 - 1 = 0 \\pmod{2026}$, còn với dấu cộng thì $2025^{2025} + 2027^{2025} \\equiv (-1)^{2025} + 1^{2025} = 0 \\pmod{2026}$.',
          },
        ],
      },
    ],
    4: [
      {
        id: 'l-4-1',
        title: 'Thử thách Olympic: Phương trình nghiệm nguyên kết hợp chia hết',
        objectives: [
          'Giải quyết bài toán HSG cấp Thành phố kết hợp đồng dư và phân tích ước.',
          'Rèn luyện tư duy loại trừ và đánh giá chặn miền nghiệm.',
        ],
        coreKnowledge:
          'Kỹ thuật đưa về dạng tích $A(x, y) \\cdot B(x, y) = k$ hoặc chứng minh một biểu thức kẹp giữa hai số chính phương liên tiếp: $$m^2 < X < (m+1)^2 \\implies X \\text{ không thể là số chính phương.}$$',
        solvingMethods:
          'Kết hợp đánh giá bất đẳng thức với điều kiện chia hết để thu hẹp tập giá trị hữu hạn của biến nguyên.',
        examples: [
          {
            id: 'ex-4',
            question: 'Tìm các số nguyên dương $x, y$ thỏa mãn $2^x + 1 = y^2$.',
            steps: [
              'Nếu $x = 1$ thì $y^2 = 3$ (loại). Nếu $x = 2$ thì $y^2 = 5$ (loại). Nếu $x = 3$ thì $y^2 = 9 \\implies y = 3$ (thỏa mãn).',
              'Xét $x \\ge 4$: khi đó $2^x \\vdots 8$, suy ra $y^2 = 2^x + 1$ là số lẻ nên $y = 2k + 1$.',
              'Ta có $2^x = y^2 - 1 = (y - 1)(y + 1)$. Vì $(y - 1)$ và $(y + 1)$ là hai số chẵn liên tiếp nên một số chia hết cho $2$ nhưng không chia hết cho $4$.',
              'Mà $(y + 1) - (y - 1) = 2$, nên ước chung lớn nhất của chúng là $2$. Do đó thừa số không chia hết cho $4$ phải bằng $2$ (vì $2^x$ chỉ có ước nguyên tố là $2$), suy ra $y - 1 = 2 \\implies y = 3 \\implies x = 3$ (mâu thuẫn với $x \\ge 4$).',
              'Vậy nghiệm duy nhất là $(x, y) = (3, 3)$.',
            ],
          },
        ],
        practiceExercises: [
          {
            id: 'p-4',
            type: 'Tự luyện Olympic',
            question: 'Tìm tất cả các số nguyên tố $p$ sao cho $p^2 + 2$ cũng là số nguyên tố.',
            answer: 'Nếu $p = 3$ thì $p^2 + 2 = 11$ (thỏa mãn). Nếu $p \\neq 3$ thì $p^2 \\equiv 1 \\pmod{3} \\implies p^2 + 2 \\vdots 3$ và lớn hơn $3$ (hợp số). Vậy $p = 3$.',
          },
        ],
        advancedExercises: [
          {
            id: 'a-4',
            type: 'Thử thách Olympic',
            question: 'Tìm các số nguyên $x, y$ thỏa mãn $x^2 + xy + y^2 = x^2y^2$.',
            answer: 'Nhân $4$ hai vế hoặc biến đổi $(x + y)^2 = xy(xy + 1)$. Vì $xy$ và $xy + 1$ là hai số nguyên liên tiếp nguyên tố cùng nhau mà tích là số chính phương nên $xy = 0$ hoặc $xy + 1 = 0$. Từ đó tìm được $(x, y) \\in \\{(0, 0), (1, -1), (-1, 1)\\}$.',
          },
        ],
      },
    ],
  },
}
