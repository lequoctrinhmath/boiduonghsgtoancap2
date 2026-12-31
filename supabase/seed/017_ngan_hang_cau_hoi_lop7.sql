-- ============================================================================
-- Seed 017: Ngân hàng 120 câu hỏi lớp 7 (10 chuyên đề x 4 mức x 3 câu)
-- Chạy nhiều lần không tạo câu trùng
-- ============================================================================
INSERT INTO public.questions (topic_id, lesson_id, level, type, content_latex, options, correct_answer, solution_latex, points, is_practice)
SELECT t.id, l.id, v.level, v.type, v.content, v.options, v.answer, v.solution, 2.5, TRUE
FROM jsonb_to_recordset($bank$[
 {
  "topic": 1,
  "level": 1,
  "type": "short_answer",
  "content": "Tích của $4$ số nguyên liên tiếp luôn chia hết cho số tự nhiên lớn nhất nào?",
  "options": [],
  "answer": "24",
  "solution": "Trong $4$ số liên tiếp có một số chia hết cho $4$, một số chẵn khác và ít nhất một số chia hết cho $3$, nên tích chia hết cho $24$. Mà $1\\cdot2\\cdot3\\cdot4=24$ nên không thể lớn hơn."
 },
 {
  "topic": 1,
  "level": 1,
  "type": "multiple_choice",
  "content": "Cho $a \\vdots 6$ và $b \\vdots 9$. Khẳng định nào sau đây luôn đúng?",
  "options": [
   {
    "key": "A",
    "text": "$(a+b) \\vdots 15$"
   },
   {
    "key": "B",
    "text": "$(a+b) \\vdots 6$"
   },
   {
    "key": "C",
    "text": "$(a+b) \\vdots 3$"
   },
   {
    "key": "D",
    "text": "$(a+b) \\vdots 9$"
   }
  ],
  "answer": "C",
  "solution": "Vì $a \\vdots 3$ và $b \\vdots 3$ nên $(a+b) \\vdots 3$. Với $a=6, b=9$ thì $a+b=15$ không chia hết cho $6$ và $9$; với $a=6, b=18$ thì $a+b=24$ không chia hết cho $15$."
 },
 {
  "topic": 1,
  "level": 1,
  "type": "short_answer",
  "content": "Có bao nhiêu chữ số $x$ để số $\\overline{123x4}$ chia hết cho $3$?",
  "options": [],
  "answer": "3",
  "solution": "Tổng các chữ số là $10+x$. Để chia hết cho $3$ thì $x \\in \\{2;5;8\\}$."
 },
 {
  "topic": 1,
  "level": 2,
  "type": "short_answer",
  "content": "Tìm số nguyên $n$ lớn nhất để $\\dfrac{n+7}{n-3}$ nhận giá trị nguyên.",
  "options": [],
  "answer": "13",
  "solution": "$\\dfrac{n+7}{n-3}=1+\\dfrac{10}{n-3}$. Ước lớn nhất của $10$ là $10$ nên $n-3=10$, $n=13$."
 },
 {
  "topic": 1,
  "level": 2,
  "type": "multiple_choice",
  "content": "Bình phương của một số lẻ khi chia cho $8$ có số dư là:",
  "options": [
   {
    "key": "A",
    "text": "$3$"
   },
   {
    "key": "B",
    "text": "$5$"
   },
   {
    "key": "C",
    "text": "$7$"
   },
   {
    "key": "D",
    "text": "$1$"
   }
  ],
  "answer": "D",
  "solution": "$(2k+1)^2=4k(k+1)+1$. Vì $k(k+1)$ chẵn nên $4k(k+1) \\vdots 8$."
 },
 {
  "topic": 1,
  "level": 2,
  "type": "short_answer",
  "content": "Số tự nhiên $a$ chia $5$ dư $3$, số tự nhiên $b$ chia $5$ dư $4$. Tích $ab$ chia $5$ dư bao nhiêu?",
  "options": [],
  "answer": "2",
  "solution": "$ab \\equiv 3\\cdot4 = 12 \\equiv 2 \\pmod 5$."
 },
 {
  "topic": 1,
  "level": 3,
  "type": "short_answer",
  "content": "Tìm chữ số tận cùng của $3^{2026}$.",
  "options": [],
  "answer": "9",
  "solution": "$3^4=81$ tận cùng là $1$ và $2026=4\\cdot506+2$ nên $3^{2026}$ tận cùng như $3^2=9$."
 },
 {
  "topic": 1,
  "level": 3,
  "type": "short_answer",
  "content": "Tìm số dư khi chia $2^{100}$ cho $7$.",
  "options": [],
  "answer": "2",
  "solution": "$2^3 \\equiv 1 \\pmod 7$ và $100=3\\cdot33+1$ nên $2^{100}\\equiv 2 \\pmod 7$."
 },
 {
  "topic": 1,
  "level": 3,
  "type": "multiple_choice",
  "content": "Hai chữ số tận cùng của $6^{2026}$ là:",
  "options": [
   {
    "key": "A",
    "text": "$36$"
   },
   {
    "key": "B",
    "text": "$56$"
   },
   {
    "key": "C",
    "text": "$76$"
   },
   {
    "key": "D",
    "text": "$16$"
   }
  ],
  "answer": "B",
  "solution": "Từ $6^2$, hai chữ số tận cùng lặp theo chu kì $5$: $36, 16, 96, 76, 56$. Vì $2026-2=2024$ chia $5$ dư $4$ nên kết quả là $56$."
 },
 {
  "topic": 1,
  "level": 4,
  "type": "short_answer",
  "content": "Tìm số nguyên dương $n$ lớn nhất để $n^3+100$ chia hết cho $n+10$.",
  "options": [],
  "answer": "890",
  "solution": "$n^3+100=(n+10)(n^2-10n+100)-900$. Do đó $(n+10)$ là ước của $900$, lớn nhất khi $n+10=900$, tức $n=890$."
 },
 {
  "topic": 1,
  "level": 4,
  "type": "multiple_choice",
  "content": "Số cặp số nguyên $(x,y)$ thỏa mãn $x^2-3y^2=17$ là:",
  "options": [
   {
    "key": "A",
    "text": "Vô số"
   },
   {
    "key": "B",
    "text": "$4$"
   },
   {
    "key": "C",
    "text": "$0$"
   },
   {
    "key": "D",
    "text": "$2$"
   }
  ],
  "answer": "C",
  "solution": "$x^2 = 3y^2+17 \\equiv 2 \\pmod 3$. Số chính phương chia $3$ chỉ dư $0$ hoặc $1$ nên phương trình vô nghiệm."
 },
 {
  "topic": 1,
  "level": 4,
  "type": "short_answer",
  "content": "Có bao nhiêu cặp số nguyên dương $(x,y)$ với $x \\le y$ thỏa mãn $\\dfrac{1}{x}+\\dfrac{1}{y}=\\dfrac{1}{6}$?",
  "options": [],
  "answer": "5",
  "solution": "Biến đổi được $(x-6)(y-6)=36$ với $x,y>6$. Vì $x\\le y$ nên $x-6 \\in \\{1;2;3;4;6\\}$, có $5$ cặp."
 },
 {
  "topic": 2,
  "level": 1,
  "type": "short_answer",
  "content": "Tính giá trị của $\\dfrac{27^4\\cdot 4^6}{6^{11}}$.",
  "options": [],
  "answer": "6",
  "solution": "$\\dfrac{3^{12}\\cdot 2^{12}}{2^{11}\\cdot 3^{11}}=6$."
 },
 {
  "topic": 2,
  "level": 1,
  "type": "short_answer",
  "content": "Tìm số tự nhiên $n$ biết $9^n=3^{n+5}$.",
  "options": [],
  "answer": "5",
  "solution": "$3^{2n}=3^{n+5}$ nên $2n=n+5$, $n=5$."
 },
 {
  "topic": 2,
  "level": 1,
  "type": "multiple_choice",
  "content": "Kết quả của $\\left(-\\dfrac{1}{2}\\right)^3\\cdot 16$ là:",
  "options": [
   {
    "key": "A",
    "text": "$-8$"
   },
   {
    "key": "B",
    "text": "$-2$"
   },
   {
    "key": "C",
    "text": "$2$"
   },
   {
    "key": "D",
    "text": "$-4$"
   }
  ],
  "answer": "B",
  "solution": "$\\left(-\\dfrac12\\right)^3=-\\dfrac18$, nhân với $16$ được $-2$."
 },
 {
  "topic": 2,
  "level": 2,
  "type": "multiple_choice",
  "content": "So sánh $2^{91}$ và $5^{35}$, khẳng định đúng là:",
  "options": [
   {
    "key": "A",
    "text": "$2^{91}=5^{35}$"
   },
   {
    "key": "B",
    "text": "Không so sánh được"
   },
   {
    "key": "C",
    "text": "$2^{91}>5^{35}$"
   },
   {
    "key": "D",
    "text": "$2^{91}<5^{35}$"
   }
  ],
  "answer": "C",
  "solution": "$2^{91}=(2^{13})^7=8192^7$ và $5^{35}=(5^5)^7=3125^7$. Vì $8192>3125$ nên $2^{91}>5^{35}$."
 },
 {
  "topic": 2,
  "level": 2,
  "type": "multiple_choice",
  "content": "Số lớn nhất trong các số $2^{60}$, $3^{40}$, $5^{30}$, $7^{20}$ là:",
  "options": [
   {
    "key": "A",
    "text": "$2^{60}$"
   },
   {
    "key": "B",
    "text": "$7^{20}$"
   },
   {
    "key": "C",
    "text": "$3^{40}$"
   },
   {
    "key": "D",
    "text": "$5^{30}$"
   }
  ],
  "answer": "D",
  "solution": "Đưa về số mũ $10$: $64^{10}, 81^{10}, 125^{10}, 49^{10}$. Lớn nhất là $125^{10}=5^{30}$."
 },
 {
  "topic": 2,
  "level": 2,
  "type": "short_answer",
  "content": "Có bao nhiêu số tự nhiên $n$ thỏa mãn $32<2^n<512$?",
  "options": [],
  "answer": "3",
  "solution": "$2^5<2^n<2^9$ nên $n\\in\\{6;7;8\\}$."
 },
 {
  "topic": 2,
  "level": 3,
  "type": "short_answer",
  "content": "Tính $S=1+2+2^2+\\dots+2^{10}$.",
  "options": [],
  "answer": "2047",
  "solution": "$2S-S=2^{11}-1=2047$."
 },
 {
  "topic": 2,
  "level": 3,
  "type": "short_answer",
  "content": "Tìm chữ số tận cùng của $S=3+3^2+3^3+\\dots+3^{100}$.",
  "options": [],
  "answer": "0",
  "solution": "Nhóm $4$ số hạng: $3+9+27+81=120$, mỗi nhóm đều chia hết cho $10$. Có $25$ nhóm nên $S$ tận cùng là $0$."
 },
 {
  "topic": 2,
  "level": 3,
  "type": "multiple_choice",
  "content": "Tổng $A=5+5^2+5^3+\\dots+5^{96}$ chia hết cho số nào sau đây?",
  "options": [
   {
    "key": "A",
    "text": "$37$"
   },
   {
    "key": "B",
    "text": "$31$"
   },
   {
    "key": "C",
    "text": "$19$"
   },
   {
    "key": "D",
    "text": "$11$"
   }
  ],
  "answer": "B",
  "solution": "Nhóm $3$ số hạng liên tiếp: $5^k+5^{k+1}+5^{k+2}=5^k\\cdot 31$. Có $96=3\\cdot32$ số hạng nên $A \\vdots 31$."
 },
 {
  "topic": 2,
  "level": 4,
  "type": "short_answer",
  "content": "Có bao nhiêu cặp số tự nhiên $(x,y)$ thỏa mãn $3^x-2^y=1$?",
  "options": [],
  "answer": "2",
  "solution": "$y=0$ vô nghiệm; $y=1$ cho $x=1$. Với $y\\ge2$ thì $3^x\\equiv1\\pmod4$ nên $x=2k$, khi đó $(3^k-1)(3^k+1)=2^y$. Hai lũy thừa của $2$ hơn kém nhau $2$ là $2$ và $4$ nên $x=2$, $y=3$."
 },
 {
  "topic": 2,
  "level": 4,
  "type": "short_answer",
  "content": "Cho các số tự nhiên $x,y$ thỏa mãn $2^x-2^y=1984$. Tính $x+y$.",
  "options": [],
  "answer": "17",
  "solution": "$2^y(2^{x-y}-1)=1984=2^6\\cdot31$. Do đó $y=6$, $x-y=5$, $x=11$."
 },
 {
  "topic": 2,
  "level": 4,
  "type": "short_answer",
  "content": "Tìm số tự nhiên $n$ để $2^8+2^{11}+2^n$ là số chính phương.",
  "options": [],
  "answer": "12",
  "solution": "$2^8+2^{11}=48^2$. Đặt $2^n=(m-48)(m+48)=2^a\\cdot 2^b$ với $2^b-2^a=96=2^5\\cdot3$, suy ra $a=5$, $b=7$, $n=12$."
 },
 {
  "topic": 3,
  "level": 1,
  "type": "short_answer",
  "content": "Tìm $x$ biết $\\dfrac{2}{3}x+\\dfrac12=\\dfrac52$.",
  "options": [],
  "answer": "3",
  "solution": "$\\dfrac23x=2$ nên $x=3$."
 },
 {
  "topic": 3,
  "level": 1,
  "type": "multiple_choice",
  "content": "Tập hợp các giá trị của $x$ thỏa mãn $|x+4|=-2$ là:",
  "options": [
   {
    "key": "A",
    "text": "$\\{-2;-6\\}$"
   },
   {
    "key": "B",
    "text": "$\\{-6\\}$"
   },
   {
    "key": "C",
    "text": "$\\varnothing$"
   },
   {
    "key": "D",
    "text": "$\\{-2\\}$"
   }
  ],
  "answer": "C",
  "solution": "Giá trị tuyệt đối luôn không âm nên không có $x$ thỏa mãn."
 },
 {
  "topic": 3,
  "level": 1,
  "type": "short_answer",
  "content": "Tính tích các giá trị của $x$ thỏa mãn $|2x+1|=7$.",
  "options": [],
  "answer": "-12",
  "solution": "$2x+1=7$ cho $x=3$; $2x+1=-7$ cho $x=-4$. Tích là $-12$."
 },
 {
  "topic": 3,
  "level": 2,
  "type": "short_answer",
  "content": "Tính tổng các giá trị của $x$ thỏa mãn $(x-2)(x+5)(2x-8)=0$.",
  "options": [],
  "answer": "1",
  "solution": "$x\\in\\{2;-5;4\\}$, tổng bằng $1$."
 },
 {
  "topic": 3,
  "level": 2,
  "type": "multiple_choice",
  "content": "Giá trị của $S=\\dfrac{1}{2\\cdot5}+\\dfrac{1}{5\\cdot8}+\\dots+\\dfrac{1}{29\\cdot32}$ là:",
  "options": [
   {
    "key": "A",
    "text": "$\\dfrac{15}{32}$"
   },
   {
    "key": "B",
    "text": "$\\dfrac{3}{32}$"
   },
   {
    "key": "C",
    "text": "$\\dfrac{5}{16}$"
   },
   {
    "key": "D",
    "text": "$\\dfrac{5}{32}$"
   }
  ],
  "answer": "D",
  "solution": "$S=\\dfrac13\\left(\\dfrac12-\\dfrac1{32}\\right)=\\dfrac{5}{32}$."
 },
 {
  "topic": 3,
  "level": 2,
  "type": "short_answer",
  "content": "Tìm số tự nhiên lẻ $x$ biết $\\dfrac{2}{1\\cdot3}+\\dfrac{2}{3\\cdot5}+\\dots+\\dfrac{2}{x(x+2)}=\\dfrac{40}{41}$.",
  "options": [],
  "answer": "39",
  "solution": "Vế trái bằng $1-\\dfrac{1}{x+2}$ nên $x+2=41$, $x=39$."
 },
 {
  "topic": 3,
  "level": 3,
  "type": "short_answer",
  "content": "Có bao nhiêu số nguyên $x$ thỏa mãn $|x+1|+|x-4|=5$?",
  "options": [],
  "answer": "6",
  "solution": "Đẳng thức xảy ra khi $-1\\le x\\le 4$, có $6$ số nguyên."
 },
 {
  "topic": 3,
  "level": 3,
  "type": "short_answer",
  "content": "Tính tổng các giá trị của $x$ thỏa mãn $|x-1|+|x-3|=6$.",
  "options": [],
  "answer": "4",
  "solution": "Với $1\\le x\\le3$ vế trái bằng $2$ (loại). Với $x>3$ được $x=5$; với $x<1$ được $x=-1$. Tổng bằng $4$."
 },
 {
  "topic": 3,
  "level": 3,
  "type": "short_answer",
  "content": "Cho $x+y-2=0$. Tính giá trị của $M=x^3+x^2y-2x^2-xy-y^2+3y+x+2023$.",
  "options": [],
  "answer": "2025",
  "solution": "$M=x^2(x+y-2)-y(x+y-2)+(x+y-2)+2025=2025$."
 },
 {
  "topic": 3,
  "level": 4,
  "type": "short_answer",
  "content": "Tìm giá trị nhỏ nhất của $|x-1|+|x-2|+|x-3|+\\dots+|x-9|$.",
  "options": [],
  "answer": "20",
  "solution": "Ghép cặp $|x-k|+|x-(10-k)|\\ge 10-2k$ với $k=1,\\dots,4$, cộng với $|x-5|\\ge0$. Giá trị nhỏ nhất là $8+6+4+2=20$ tại $x=5$."
 },
 {
  "topic": 3,
  "level": 4,
  "type": "short_answer",
  "content": "Tìm $x$ biết $\\dfrac{x+1}{2025}+\\dfrac{x+2}{2024}=\\dfrac{x+3}{2023}+\\dfrac{x+4}{2022}$.",
  "options": [],
  "answer": "-2026",
  "solution": "Cộng $1$ vào mỗi phân thức, được nhân tử chung $(x+2026)$. Hệ số còn lại khác $0$ nên $x=-2026$."
 },
 {
  "topic": 3,
  "level": 4,
  "type": "multiple_choice",
  "content": "Tất cả các giá trị của $x$ thỏa mãn $|x-1|+|x-2|+|x-3|+|x-4|=4$ là:",
  "options": [
   {
    "key": "A",
    "text": "Không có $x$ nào"
   },
   {
    "key": "B",
    "text": "$2\\le x\\le 3$"
   },
   {
    "key": "C",
    "text": "$x\\in\\{2;3\\}$"
   },
   {
    "key": "D",
    "text": "$1\\le x\\le 4$"
   }
  ],
  "answer": "B",
  "solution": "$|x-1|+|x-4|\\ge3$ và $|x-2|+|x-3|\\ge1$. Dấu bằng đồng thời xảy ra khi $2\\le x\\le3$."
 },
 {
  "topic": 4,
  "level": 1,
  "type": "multiple_choice",
  "content": "Phân tích đa thức $3x^2-6xy$ thành nhân tử ta được:",
  "options": [
   {
    "key": "A",
    "text": "$x(3x-2y)$"
   },
   {
    "key": "B",
    "text": "$3x(x-6y)$"
   },
   {
    "key": "C",
    "text": "$3(x^2-6xy)$"
   },
   {
    "key": "D",
    "text": "$3x(x-2y)$"
   }
  ],
  "answer": "D",
  "solution": "Đặt nhân tử chung $3x$."
 },
 {
  "topic": 4,
  "level": 1,
  "type": "short_answer",
  "content": "Tính nhanh $87^2-13^2$.",
  "options": [],
  "answer": "7400",
  "solution": "$(87-13)(87+13)=74\\cdot100=7400$."
 },
 {
  "topic": 4,
  "level": 1,
  "type": "multiple_choice",
  "content": "Phân tích $x^2-4x+4-9y^2$ thành nhân tử ta được:",
  "options": [
   {
    "key": "A",
    "text": "$(x-3y)(x+3y-4)$"
   },
   {
    "key": "B",
    "text": "$(x-2-9y)(x-2+9y)$"
   },
   {
    "key": "C",
    "text": "$(x-2-3y)(x-2+3y)$"
   },
   {
    "key": "D",
    "text": "$(x+2-3y)(x+2+3y)$"
   }
  ],
  "answer": "C",
  "solution": "$(x-2)^2-(3y)^2=(x-2-3y)(x-2+3y)$."
 },
 {
  "topic": 4,
  "level": 2,
  "type": "multiple_choice",
  "content": "Phân tích $x^2+x-12$ thành nhân tử ta được:",
  "options": [
   {
    "key": "A",
    "text": "$(x-4)(x+3)$"
   },
   {
    "key": "B",
    "text": "$(x+12)(x-1)$"
   },
   {
    "key": "C",
    "text": "$(x+4)(x-3)$"
   },
   {
    "key": "D",
    "text": "$(x+6)(x-2)$"
   }
  ],
  "answer": "C",
  "solution": "$x^2+4x-3x-12=(x+4)(x-3)$."
 },
 {
  "topic": 4,
  "level": 2,
  "type": "multiple_choice",
  "content": "Phân tích $x^4+4y^4$ thành nhân tử ta được:",
  "options": [
   {
    "key": "A",
    "text": "$(x^2-2y^2)(x^2+2y^2)$"
   },
   {
    "key": "B",
    "text": "$(x^2-4xy+2y^2)(x^2+4xy+2y^2)$"
   },
   {
    "key": "C",
    "text": "$(x^2+2y^2)^2$"
   },
   {
    "key": "D",
    "text": "$(x^2-2xy+2y^2)(x^2+2xy+2y^2)$"
   }
  ],
  "answer": "D",
  "solution": "$(x^2+2y^2)^2-(2xy)^2$."
 },
 {
  "topic": 4,
  "level": 2,
  "type": "short_answer",
  "content": "Tìm nghiệm lớn nhất của phương trình $3x^2-10x+3=0$.",
  "options": [],
  "answer": "3",
  "solution": "$(3x-1)(x-3)=0$ nên $x=\\dfrac13$ hoặc $x=3$."
 },
 {
  "topic": 4,
  "level": 3,
  "type": "multiple_choice",
  "content": "Phân tích $(x^2+x)^2-14(x^2+x)+24$ thành nhân tử ta được:",
  "options": [
   {
    "key": "A",
    "text": "$(x-1)(x+2)(x-3)(x+4)$"
   },
   {
    "key": "B",
    "text": "$(x+1)(x-2)(x+3)(x-4)$"
   },
   {
    "key": "C",
    "text": "$(x-1)(x-2)(x+3)(x+4)$"
   },
   {
    "key": "D",
    "text": "$(x-2)(x+3)(x-4)(x+5)$"
   }
  ],
  "answer": "A",
  "solution": "Đặt $t=x^2+x$: $(t-2)(t-12)=(x-1)(x+2)(x-3)(x+4)$."
 },
 {
  "topic": 4,
  "level": 3,
  "type": "short_answer",
  "content": "Cho $a+b+c=0$ và $ab+bc+ca=-7$. Tính $a^2+b^2+c^2$.",
  "options": [],
  "answer": "14",
  "solution": "$a^2+b^2+c^2=(a+b+c)^2-2(ab+bc+ca)=14$."
 },
 {
  "topic": 4,
  "level": 3,
  "type": "short_answer",
  "content": "Tính tổng các nghiệm của phương trình $(x+2)(x+3)(x+4)(x+5)-24=0$.",
  "options": [],
  "answer": "-7",
  "solution": "Đặt $t=x^2+7x+10$: $t(t+2)-24=(t-4)(t+6)$. $x^2+7x+16=0$ vô nghiệm, $x^2+7x+6=0$ cho $x=-1$, $x=-6$."
 },
 {
  "topic": 4,
  "level": 4,
  "type": "short_answer",
  "content": "Cho $a+b+c=0$ và $a^2+b^2+c^2=14$. Tính $a^4+b^4+c^4$.",
  "options": [],
  "answer": "98",
  "solution": "$ab+bc+ca=-7$, $\\sum a^2b^2=49-2abc(a+b+c)=49$. Do đó $\\sum a^4=14^2-2\\cdot49=98$."
 },
 {
  "topic": 4,
  "level": 4,
  "type": "short_answer",
  "content": "Cho $x+\\dfrac1x=3$. Tính $x^5+\\dfrac{1}{x^5}$.",
  "options": [],
  "answer": "123",
  "solution": "Đặt $S_n=x^n+x^{-n}$, ta có $S_{n+1}=3S_n-S_{n-1}$: $S_2=7, S_3=18, S_4=47, S_5=123$."
 },
 {
  "topic": 4,
  "level": 4,
  "type": "multiple_choice",
  "content": "Cho $x,y,z\\ne0$ thỏa mãn $\\dfrac1x+\\dfrac1y+\\dfrac1z=0$. Giá trị của $\\dfrac{yz}{x^2}+\\dfrac{zx}{y^2}+\\dfrac{xy}{z^2}$ là:",
  "options": [
   {
    "key": "A",
    "text": "$3$"
   },
   {
    "key": "B",
    "text": "$-3$"
   },
   {
    "key": "C",
    "text": "$0$"
   },
   {
    "key": "D",
    "text": "$1$"
   }
  ],
  "answer": "A",
  "solution": "Biểu thức bằng $xyz\\left(\\dfrac1{x^3}+\\dfrac1{y^3}+\\dfrac1{z^3}\\right)$. Vì tổng ba nghịch đảo bằng $0$ nên tổng lập phương của chúng bằng $\\dfrac{3}{xyz}$."
 },
 {
  "topic": 5,
  "level": 1,
  "type": "short_answer",
  "content": "Tìm $x$ biết $\\dfrac{x}{6}=\\dfrac{10}{15}$.",
  "options": [],
  "answer": "4",
  "solution": "$15x=60$ nên $x=4$."
 },
 {
  "topic": 5,
  "level": 1,
  "type": "short_answer",
  "content": "Cho $\\dfrac x5=\\dfrac y8$ và $x+y=39$. Tìm $y$.",
  "options": [],
  "answer": "24",
  "solution": "$\\dfrac x5=\\dfrac y8=\\dfrac{39}{13}=3$ nên $y=24$."
 },
 {
  "topic": 5,
  "level": 1,
  "type": "short_answer",
  "content": "Ba lớp trồng được $120$ cây, số cây tỉ lệ với $3;4;5$. Lớp trồng nhiều nhất được bao nhiêu cây?",
  "options": [],
  "answer": "50",
  "solution": "$\\dfrac a3=\\dfrac b4=\\dfrac c5=\\dfrac{120}{12}=10$ nên $c=50$."
 },
 {
  "topic": 5,
  "level": 2,
  "type": "short_answer",
  "content": "Cho $\\dfrac x3=\\dfrac y4$, $xy=48$ và $x>0$. Tính $x+y$.",
  "options": [],
  "answer": "14",
  "solution": "Đặt $x=3k, y=4k$: $12k^2=48$, $k=2$, nên $x+y=14$."
 },
 {
  "topic": 5,
  "level": 2,
  "type": "multiple_choice",
  "content": "Cho $2x=3y=4z$ và $x+y+z=26$. Giá trị của $x$ là:",
  "options": [
   {
    "key": "A",
    "text": "$18$"
   },
   {
    "key": "B",
    "text": "$12$"
   },
   {
    "key": "C",
    "text": "$8$"
   },
   {
    "key": "D",
    "text": "$6$"
   }
  ],
  "answer": "B",
  "solution": "$\\dfrac x6=\\dfrac y4=\\dfrac z3=\\dfrac{26}{13}=2$ nên $x=12$."
 },
 {
  "topic": 5,
  "level": 2,
  "type": "short_answer",
  "content": "Cho $\\dfrac x3=\\dfrac y4$, $\\dfrac y6=\\dfrac z5$ và $x-y+z=21$. Tìm $z$.",
  "options": [],
  "answer": "30",
  "solution": "$\\dfrac x9=\\dfrac y{12}=\\dfrac z{10}=\\dfrac{21}{7}=3$ nên $z=30$."
 },
 {
  "topic": 5,
  "level": 3,
  "type": "multiple_choice",
  "content": "Cho $a,b,c\\ne0$ và $\\dfrac{a+b}{c}=\\dfrac{b+c}{a}=\\dfrac{c+a}{b}$. Giá trị chung của các tỉ số là:",
  "options": [
   {
    "key": "A",
    "text": "$1$ hoặc $-2$"
   },
   {
    "key": "B",
    "text": "$2$ hoặc $-1$"
   },
   {
    "key": "C",
    "text": "Chỉ $-1$"
   },
   {
    "key": "D",
    "text": "Chỉ $2$"
   }
  ],
  "answer": "B",
  "solution": "Nếu $a+b+c=0$ thì mỗi tỉ số bằng $-1$. Nếu $a+b+c\\ne0$ thì mỗi tỉ số bằng $\\dfrac{2(a+b+c)}{a+b+c}=2$."
 },
 {
  "topic": 5,
  "level": 3,
  "type": "multiple_choice",
  "content": "Cho $\\dfrac{x}{y+z+1}=\\dfrac{y}{x+z+1}=\\dfrac{z}{x+y-2}=x+y+z$ với $x,y,z\\ne0$. Giá trị của $x+y+z$ là:",
  "options": [
   {
    "key": "A",
    "text": "$-\\dfrac12$"
   },
   {
    "key": "B",
    "text": "$1$"
   },
   {
    "key": "C",
    "text": "$2$"
   },
   {
    "key": "D",
    "text": "$\\dfrac12$"
   }
  ],
  "answer": "D",
  "solution": "Cộng tử và mẫu: mỗi tỉ số bằng $\\dfrac{x+y+z}{2(x+y+z)}=\\dfrac12$, nên $x+y+z=\\dfrac12$."
 },
 {
  "topic": 5,
  "level": 3,
  "type": "short_answer",
  "content": "Cho $\\dfrac ab=\\dfrac bc=\\dfrac ca$ với $a+b+c\\ne0$ và $a=2025$. Tính $b+c$.",
  "options": [],
  "answer": "4050",
  "solution": "Mỗi tỉ số bằng $\\dfrac{a+b+c}{b+c+a}=1$ nên $a=b=c=2025$."
 },
 {
  "topic": 5,
  "level": 4,
  "type": "short_answer",
  "content": "Cho $\\dfrac{a}{2020}=\\dfrac{b}{2022}=\\dfrac{c}{2024}\\ne0$. Tính $\\dfrac{(a-c)^2}{(a-b)(b-c)}$.",
  "options": [],
  "answer": "4",
  "solution": "Đặt các tỉ số bằng $k$: $a-c=-4k$, $a-b=b-c=-2k$. Kết quả bằng $\\dfrac{16k^2}{4k^2}=4$."
 },
 {
  "topic": 5,
  "level": 4,
  "type": "multiple_choice",
  "content": "Cho $\\dfrac{y+z+1}{x}=\\dfrac{x+z+2}{y}=\\dfrac{x+y-3}{z}=\\dfrac{1}{x+y+z}$. Giá trị của $y$ là:",
  "options": [
   {
    "key": "A",
    "text": "$\\dfrac56$"
   },
   {
    "key": "B",
    "text": "$-\\dfrac56$"
   },
   {
    "key": "C",
    "text": "$\\dfrac12$"
   },
   {
    "key": "D",
    "text": "$\\dfrac13$"
   }
  ],
  "answer": "A",
  "solution": "Cộng tử và mẫu được tỉ số bằng $2$, nên $x+y+z=\\dfrac12$. Từ $x+z+2=2y$ suy ra $\\dfrac52-y=2y$, $y=\\dfrac56$."
 },
 {
  "topic": 5,
  "level": 4,
  "type": "multiple_choice",
  "content": "Cho các số khác $0$ thỏa mãn $b^2=ac$, $c^2=bd$ và $b^3+c^3+d^3\\ne0$. Khi đó $\\dfrac{a^3+b^3+c^3}{b^3+c^3+d^3}$ bằng:",
  "options": [
   {
    "key": "A",
    "text": "$\\dfrac ab$"
   },
   {
    "key": "B",
    "text": "$\\dfrac ad$"
   },
   {
    "key": "C",
    "text": "$\\dfrac cd$"
   },
   {
    "key": "D",
    "text": "$\\dfrac bd$"
   }
  ],
  "answer": "B",
  "solution": "$\\dfrac ab=\\dfrac bc=\\dfrac cd=k$ nên tỉ số cần tính bằng $k^3=\\dfrac ab\\cdot\\dfrac bc\\cdot\\dfrac cd=\\dfrac ad$."
 },
 {
  "topic": 6,
  "level": 1,
  "type": "short_answer",
  "content": "Tìm giá trị nhỏ nhất của $|x-5|+7$.",
  "options": [],
  "answer": "7",
  "solution": "$|x-5|\\ge0$, dấu bằng khi $x=5$."
 },
 {
  "topic": 6,
  "level": 1,
  "type": "short_answer",
  "content": "Tìm giá trị lớn nhất của $10-(x+1)^2$.",
  "options": [],
  "answer": "10",
  "solution": "$(x+1)^2\\ge0$, dấu bằng khi $x=-1$."
 },
 {
  "topic": 6,
  "level": 1,
  "type": "multiple_choice",
  "content": "Biểu thức $(x-1)^2+(y+2)^2+3$ đạt giá trị nhỏ nhất tại $(x;y)$ bằng:",
  "options": [
   {
    "key": "A",
    "text": "$(-1;-2)$"
   },
   {
    "key": "B",
    "text": "$(-1;2)$"
   },
   {
    "key": "C",
    "text": "$(1;2)$"
   },
   {
    "key": "D",
    "text": "$(1;-2)$"
   }
  ],
  "answer": "D",
  "solution": "Hai bình phương cùng bằng $0$ khi $x=1$, $y=-2$."
 },
 {
  "topic": 6,
  "level": 2,
  "type": "short_answer",
  "content": "Tìm giá trị nhỏ nhất của $x^2+8x+20$.",
  "options": [],
  "answer": "4",
  "solution": "$(x+4)^2+4\\ge4$."
 },
 {
  "topic": 6,
  "level": 2,
  "type": "short_answer",
  "content": "Tìm giá trị lớn nhất của $6x-x^2+1$.",
  "options": [],
  "answer": "10",
  "solution": "$10-(x-3)^2\\le10$."
 },
 {
  "topic": 6,
  "level": 2,
  "type": "multiple_choice",
  "content": "Giá trị nhỏ nhất của $\\dfrac{-12}{x^2+3}$ là:",
  "options": [
   {
    "key": "A",
    "text": "$4$"
   },
   {
    "key": "B",
    "text": "$-4$"
   },
   {
    "key": "C",
    "text": "$0$"
   },
   {
    "key": "D",
    "text": "$-12$"
   }
  ],
  "answer": "B",
  "solution": "$\\dfrac{12}{x^2+3}\\le4$ nên $\\dfrac{-12}{x^2+3}\\ge-4$, dấu bằng khi $x=0$."
 },
 {
  "topic": 6,
  "level": 3,
  "type": "short_answer",
  "content": "Cho $x+y=10$. Tìm giá trị nhỏ nhất của $x^2+y^2$.",
  "options": [],
  "answer": "50",
  "solution": "$x^2+y^2\\ge\\dfrac{(x+y)^2}{2}=50$, dấu bằng khi $x=y=5$."
 },
 {
  "topic": 6,
  "level": 3,
  "type": "short_answer",
  "content": "Tìm giá trị nhỏ nhất của $x^2+y^2-4x+6y+20$.",
  "options": [],
  "answer": "7",
  "solution": "$(x-2)^2+(y+3)^2+7\\ge7$."
 },
 {
  "topic": 6,
  "level": 3,
  "type": "short_answer",
  "content": "Tìm số nguyên $x$ để $A=\\dfrac{2x+1}{x-3}$ đạt giá trị lớn nhất.",
  "options": [],
  "answer": "4",
  "solution": "$A=2+\\dfrac{7}{x-3}$, lớn nhất khi $x-3$ là số nguyên dương nhỏ nhất, tức $x=4$."
 },
 {
  "topic": 6,
  "level": 4,
  "type": "short_answer",
  "content": "Cho $x>1$. Tìm giá trị nhỏ nhất của $x+\\dfrac{4}{x-1}$.",
  "options": [],
  "answer": "5",
  "solution": "$x+\\dfrac4{x-1}=(x-1)+\\dfrac4{x-1}+1\\ge4+1=5$, dấu bằng khi $x=3$."
 },
 {
  "topic": 6,
  "level": 4,
  "type": "short_answer",
  "content": "Cho $x,y>0$ và $x+y=1$. Tìm giá trị nhỏ nhất của $\\left(1+\\dfrac1x\\right)\\left(1+\\dfrac1y\\right)$.",
  "options": [],
  "answer": "9",
  "solution": "Biểu thức bằng $1+\\dfrac{2}{xy}$. Vì $xy\\le\\dfrac14$ nên giá trị nhỏ nhất là $9$."
 },
 {
  "topic": 6,
  "level": 4,
  "type": "multiple_choice",
  "content": "Giá trị nhỏ nhất của $(x-1)(x+2)(x+3)(x+6)$ là:",
  "options": [
   {
    "key": "A",
    "text": "$-6$"
   },
   {
    "key": "B",
    "text": "$-36$"
   },
   {
    "key": "C",
    "text": "$0$"
   },
   {
    "key": "D",
    "text": "$36$"
   }
  ],
  "answer": "B",
  "solution": "Nhóm thành $(x^2+5x-6)(x^2+5x+6)=(x^2+5x)^2-36\\ge-36$."
 },
 {
  "topic": 7,
  "level": 1,
  "type": "short_answer",
  "content": "Giải phương trình $5x-3=2x+12$.",
  "options": [],
  "answer": "5",
  "solution": "$3x=15$ nên $x=5$."
 },
 {
  "topic": 7,
  "level": 1,
  "type": "short_answer",
  "content": "Tính tổng các nghiệm của đa thức $x^2-9x$.",
  "options": [],
  "answer": "9",
  "solution": "$x(x-9)=0$ nên $x\\in\\{0;9\\}$."
 },
 {
  "topic": 7,
  "level": 1,
  "type": "multiple_choice",
  "content": "Đa thức nào sau đây không có nghiệm?",
  "options": [
   {
    "key": "A",
    "text": "$x^2-4x$"
   },
   {
    "key": "B",
    "text": "$x-4$"
   },
   {
    "key": "C",
    "text": "$x^2-4$"
   },
   {
    "key": "D",
    "text": "$x^2+4$"
   }
  ],
  "answer": "D",
  "solution": "$x^2+4\\ge4>0$ với mọi $x$."
 },
 {
  "topic": 7,
  "level": 2,
  "type": "short_answer",
  "content": "Có bao nhiêu cặp số nguyên $(x,y)$ thỏa mãn $xy+2x+y=4$?",
  "options": [],
  "answer": "8",
  "solution": "$(x+1)(y+2)=6$. Số $6$ có $8$ ước nguyên, mỗi ước cho một cặp."
 },
 {
  "topic": 7,
  "level": 2,
  "type": "short_answer",
  "content": "Có bao nhiêu cặp số nguyên dương $(x,y)$ thỏa mãn $(2x+1)(y-3)=15$?",
  "options": [],
  "answer": "3",
  "solution": "$2x+1$ là ước lẻ của $15$ lớn hơn $1$: $3;5;15$, tương ứng $(1;8)$, $(2;6)$, $(7;4)$."
 },
 {
  "topic": 7,
  "level": 2,
  "type": "multiple_choice",
  "content": "Số cặp số nguyên $(x,y)$ thỏa mãn $xy=x+y$ là:",
  "options": [
   {
    "key": "A",
    "text": "$2$"
   },
   {
    "key": "B",
    "text": "$1$"
   },
   {
    "key": "C",
    "text": "$4$"
   },
   {
    "key": "D",
    "text": "$3$"
   }
  ],
  "answer": "A",
  "solution": "$(x-1)(y-1)=1$ nên $(x;y)=(2;2)$ hoặc $(0;0)$."
 },
 {
  "topic": 7,
  "level": 3,
  "type": "short_answer",
  "content": "Tìm $m$ để phương trình $(m-2)x=6$ vô nghiệm.",
  "options": [],
  "answer": "2",
  "solution": "Vô nghiệm khi hệ số của $x$ bằng $0$ còn vế phải khác $0$, tức $m=2$."
 },
 {
  "topic": 7,
  "level": 3,
  "type": "short_answer",
  "content": "Có bao nhiêu số nguyên $m$ để phương trình $(m+1)x=8$ có nghiệm nguyên?",
  "options": [],
  "answer": "8",
  "solution": "$m+1$ là ước của $8$, có $8$ ước nguyên."
 },
 {
  "topic": 7,
  "level": 3,
  "type": "multiple_choice",
  "content": "Đa thức $x^2+ax+b$ có hai nghiệm là $1$ và $2$. Cặp $(a;b)$ là:",
  "options": [
   {
    "key": "A",
    "text": "$(-3;2)$"
   },
   {
    "key": "B",
    "text": "$(3;2)$"
   },
   {
    "key": "C",
    "text": "$(3;-2)$"
   },
   {
    "key": "D",
    "text": "$(-3;-2)$"
   }
  ],
  "answer": "A",
  "solution": "$(x-1)(x-2)=x^2-3x+2$."
 },
 {
  "topic": 7,
  "level": 4,
  "type": "short_answer",
  "content": "Có bao nhiêu cặp số nguyên $(x,y)$ thỏa mãn $x^2+y^2=25$?",
  "options": [],
  "answer": "12",
  "solution": "Gồm $(\\pm5;0)$, $(0;\\pm5)$, $(\\pm3;\\pm4)$, $(\\pm4;\\pm3)$: tổng cộng $12$ cặp."
 },
 {
  "topic": 7,
  "level": 4,
  "type": "short_answer",
  "content": "Có bao nhiêu cặp số nguyên $(x,y)$ thỏa mãn $x^2-y^2=2026$?",
  "options": [],
  "answer": "0",
  "solution": "Hiệu hai số chính phương chia $4$ chỉ dư $0$, $1$ hoặc $3$, còn $2026$ chia $4$ dư $2$."
 },
 {
  "topic": 7,
  "level": 4,
  "type": "short_answer",
  "content": "Tìm số nguyên dương $x$ để $x^2+x+6$ là số chính phương.",
  "options": [],
  "answer": "5",
  "solution": "Đặt $x^2+x+6=k^2$ ($k>0$), được $(2k-2x-1)(2k+2x+1)=23$. Suy ra $2k-2x-1=1$ và $2k+2x+1=23$, nên $x=5$."
 },
 {
  "topic": 8,
  "level": 1,
  "type": "short_answer",
  "content": "Tam giác cân có góc ở đáy bằng $35^\\circ$. Góc ở đỉnh bằng bao nhiêu độ?",
  "options": [],
  "answer": "110",
  "solution": "$180^\\circ-2\\cdot35^\\circ=110^\\circ$."
 },
 {
  "topic": 8,
  "level": 1,
  "type": "multiple_choice",
  "content": "Cho $\\triangle ABC=\\triangle DEF$ có $\\widehat A=50^\\circ$, $\\widehat E=70^\\circ$. Số đo góc $C$ là:",
  "options": [
   {
    "key": "A",
    "text": "$70^\\circ$"
   },
   {
    "key": "B",
    "text": "$50^\\circ$"
   },
   {
    "key": "C",
    "text": "$80^\\circ$"
   },
   {
    "key": "D",
    "text": "$60^\\circ$"
   }
  ],
  "answer": "D",
  "solution": "$\\widehat B=\\widehat E=70^\\circ$ nên $\\widehat C=180^\\circ-50^\\circ-70^\\circ=60^\\circ$."
 },
 {
  "topic": 8,
  "level": 1,
  "type": "short_answer",
  "content": "Một tam giác cân có hai cạnh dài $4\\text{ cm}$ và $9\\text{ cm}$. Chu vi tam giác bằng bao nhiêu cm?",
  "options": [],
  "answer": "22",
  "solution": "Cạnh thứ ba không thể là $4$ vì $4+4<9$, nên bằng $9$. Chu vi là $22$."
 },
 {
  "topic": 8,
  "level": 2,
  "type": "short_answer",
  "content": "Cho $\\triangle ABC$ có $AB=5$, $AC=13$, trung tuyến $AM=6$. Tính số đo góc $\\widehat{BAM}$ (độ).",
  "options": [],
  "answer": "90",
  "solution": "Lấy $D$ đối xứng với $A$ qua $M$ thì $CD=AB=5$, $AD=12$. Vì $5^2+12^2=13^2$ nên $\\widehat{ADC}=90^\\circ$, do đó $\\widehat{BAM}=\\widehat{CDM}=90^\\circ$."
 },
 {
  "topic": 8,
  "level": 2,
  "type": "short_answer",
  "content": "Cho $\\triangle ABC$ vuông tại $A$, $M$ là trung điểm $BC$, $\\widehat B=55^\\circ$. Tính số đo góc $\\widehat{MAC}$ (độ).",
  "options": [],
  "answer": "35",
  "solution": "$MA=MC$ nên $\\widehat{MAC}=\\widehat C=90^\\circ-55^\\circ=35^\\circ$."
 },
 {
  "topic": 8,
  "level": 2,
  "type": "multiple_choice",
  "content": "Cho $\\triangle ABC$ có $AB=4$, $AC=10$, trung tuyến $AM$. Độ dài nào sau đây có thể là độ dài của $AM$?",
  "options": [
   {
    "key": "A",
    "text": "$2$"
   },
   {
    "key": "B",
    "text": "$5$"
   },
   {
    "key": "C",
    "text": "$3$"
   },
   {
    "key": "D",
    "text": "$8$"
   }
  ],
  "answer": "B",
  "solution": "Kéo dài gấp đôi trung tuyến được $10-4<2AM<10+4$, tức $3<AM<7$."
 },
 {
  "topic": 8,
  "level": 3,
  "type": "short_answer",
  "content": "Cho $\\triangle ABC$ vuông tại $A$, $\\widehat B=60^\\circ$, $BC=14$. Tính $AB$.",
  "options": [],
  "answer": "7",
  "solution": "$\\widehat C=30^\\circ$ nên $AB=\\dfrac{BC}{2}=7$."
 },
 {
  "topic": 8,
  "level": 3,
  "type": "short_answer",
  "content": "Cho $\\triangle ABC$ có $\\widehat B=45^\\circ$, $\\widehat C=30^\\circ$, đường cao $AH=5$. Tính $AC$.",
  "options": [],
  "answer": "10",
  "solution": "Trong $\\triangle AHC$ vuông tại $H$ có $\\widehat C=30^\\circ$ nên $AC=2AH=10$."
 },
 {
  "topic": 8,
  "level": 3,
  "type": "short_answer",
  "content": "Cho $\\triangle ABC$ cân tại $A$ có $\\widehat A=120^\\circ$, $AB=8$. Tính đường cao $AH$.",
  "options": [],
  "answer": "4",
  "solution": "$\\widehat B=30^\\circ$ nên $AH=\\dfrac{AB}{2}=4$."
 },
 {
  "topic": 8,
  "level": 4,
  "type": "short_answer",
  "content": "Điểm $M$ nằm trong tam giác đều $ABC$ sao cho $MA=3$, $MB=4$, $MC=5$. Tính số đo góc $\\widehat{AMB}$ (độ).",
  "options": [],
  "answer": "150",
  "solution": "Dựng tam giác đều $AMN$ ($N$ và $C$ khác phía so với $AM$, sao cho $\\triangle ANB=\\triangle AMC$). Khi đó $NB=5$, $NM=3$, $MB=4$ nên $\\widehat{NMB}=90^\\circ$. Vậy $\\widehat{AMB}=60^\\circ+90^\\circ=150^\\circ$."
 },
 {
  "topic": 8,
  "level": 4,
  "type": "short_answer",
  "content": "Cho $\\triangle ABC$ cân tại $A$ có $\\widehat A=100^\\circ$. Trên tia $AB$ lấy điểm $D$ sao cho $AD=BC$. Tính số đo góc $\\widehat{ADC}$ (độ).",
  "options": [],
  "answer": "30",
  "solution": "Dựng tam giác đều $ADE$ ($E$ và $C$ cùng phía đối với $AB$). Khi đó $\\widehat{CAE}=40^\\circ=\\widehat{ABC}$, nên $\\triangle CAE=\\triangle ABC$ (c.g.c), suy ra $CE=CA$. Do đó $\\triangle ADC=\\triangle EDC$ (c.c.c), nên $DC$ là phân giác góc $ADE$ và $\\widehat{ADC}=30^\\circ$."
 },
 {
  "topic": 8,
  "level": 4,
  "type": "short_answer",
  "content": "Cho $\\triangle ABC$ cân tại $A$ có $\\widehat A=80^\\circ$. Điểm $M$ trong tam giác sao cho $\\widehat{MBC}=10^\\circ$, $\\widehat{MCB}=30^\\circ$. Tính số đo góc $\\widehat{AMB}$ (độ).",
  "options": [],
  "answer": "70",
  "solution": "Dựng tam giác đều $BCE$ ($E$ cùng phía với $A$ đối với $BC$). Chứng minh được $\\widehat{BEA}=30^\\circ=\\widehat{BCM}$, $\\widehat{EBA}=10^\\circ=\\widehat{CBM}$, $BE=BC$ nên $\\triangle BAE=\\triangle BMC$ (g.c.g). Suy ra $BA=BM$, $\\triangle ABM$ cân tại $B$ có $\\widehat{ABM}=40^\\circ$, nên $\\widehat{AMB}=70^\\circ$."
 },
 {
  "topic": 9,
  "level": 1,
  "type": "short_answer",
  "content": "Cho $\\triangle ABC$ có trung tuyến $BN$, trọng tâm $G$ và $GN=4$. Tính $BN$.",
  "options": [],
  "answer": "12",
  "solution": "$GN=\\dfrac13BN$ nên $BN=12$."
 },
 {
  "topic": 9,
  "level": 1,
  "type": "multiple_choice",
  "content": "Điểm nằm trong tam giác và cách đều ba cạnh là giao điểm của:",
  "options": [
   {
    "key": "A",
    "text": "Ba đường cao"
   },
   {
    "key": "B",
    "text": "Ba đường trung tuyến"
   },
   {
    "key": "C",
    "text": "Ba đường trung trực"
   },
   {
    "key": "D",
    "text": "Ba đường phân giác"
   }
  ],
  "answer": "D",
  "solution": "Mỗi điểm trên tia phân giác cách đều hai cạnh của góc."
 },
 {
  "topic": 9,
  "level": 1,
  "type": "short_answer",
  "content": "Cho $\\triangle ABC$ có $\\widehat A=70^\\circ$, $I$ là giao điểm hai đường phân giác góc $B$ và góc $C$. Tính $\\widehat{BIC}$ (độ).",
  "options": [],
  "answer": "125",
  "solution": "$\\widehat{BIC}=90^\\circ+\\dfrac{\\widehat A}{2}=125^\\circ$."
 },
 {
  "topic": 9,
  "level": 2,
  "type": "short_answer",
  "content": "Cho $\\triangle ABC$ nhọn, hai đường cao $BD$, $CE$ cắt nhau tại $H$, $\\widehat{BHC}=130^\\circ$. Tính $\\widehat A$ (độ).",
  "options": [],
  "answer": "50",
  "solution": "$\\widehat A=180^\\circ-\\widehat{BHC}=50^\\circ$."
 },
 {
  "topic": 9,
  "level": 2,
  "type": "short_answer",
  "content": "Cho $\\triangle ABC$ cân tại $A$ có $\\widehat A=40^\\circ$, trực tâm $H$. Tính $\\widehat{HBC}$ (độ).",
  "options": [],
  "answer": "20",
  "solution": "$\\widehat C=70^\\circ$, $BH\\perp AC$ nên $\\widehat{HBC}=90^\\circ-70^\\circ=20^\\circ$."
 },
 {
  "topic": 9,
  "level": 2,
  "type": "short_answer",
  "content": "Cho $\\triangle ABC$ có $\\widehat B=70^\\circ$, $\\widehat C=50^\\circ$, đường cao $AH$, phân giác $AD$. Tính $\\widehat{HAD}$ (độ).",
  "options": [],
  "answer": "10",
  "solution": "$\\widehat{BAD}=30^\\circ$, $\\widehat{BAH}=20^\\circ$ nên $\\widehat{HAD}=10^\\circ$."
 },
 {
  "topic": 9,
  "level": 3,
  "type": "multiple_choice",
  "content": "Cho $\\triangle ABC$ cân tại $A$ (không đều). Gọi $G$ là trọng tâm, $H$ là trực tâm, $I$ là giao điểm ba phân giác, $O$ là giao điểm ba trung trực. Khẳng định đúng là:",
  "options": [
   {
    "key": "A",
    "text": "$A, G, H, I, O$ cùng thuộc một đường thẳng"
   },
   {
    "key": "B",
    "text": "Chỉ $A, I, O$ thẳng hàng"
   },
   {
    "key": "C",
    "text": "Chỉ $A, G, H$ thẳng hàng"
   },
   {
    "key": "D",
    "text": "Không có ba điểm nào thẳng hàng"
   }
  ],
  "answer": "A",
  "solution": "Đường trung tuyến từ $A$ đồng thời là đường cao, phân giác và trung trực của $BC$, nên cả bốn điểm đặc biệt đều nằm trên đó."
 },
 {
  "topic": 9,
  "level": 3,
  "type": "short_answer",
  "content": "Điểm $O$ thuộc đường thẳng $AB$. Hai tia $OM$, $ON$ nằm ở hai nửa mặt phẳng khác nhau bờ $AB$, $\\widehat{AOM}=40^\\circ$. Để $M, O, N$ thẳng hàng thì $\\widehat{BON}$ bằng bao nhiêu độ?",
  "options": [],
  "answer": "40",
  "solution": "$OM$, $ON$ đối nhau khi $\\widehat{BON}$ và $\\widehat{AOM}$ là hai góc đối đỉnh, tức bằng $40^\\circ$."
 },
 {
  "topic": 9,
  "level": 3,
  "type": "short_answer",
  "content": "Cho $\\triangle ABC$ có $M, N$ lần lượt là trung điểm $AC, AB$. Trên tia đối của $MB$ lấy $D$ sao cho $MD=MB$, trên tia đối của $NC$ lấy $E$ sao cho $NE=NC$. Biết $BC=6$, tính $DE$.",
  "options": [],
  "answer": "12",
  "solution": "Chứng minh được $AD=BC$, $AD\\parallel BC$ và $AE=BC$, $AE\\parallel BC$. Theo tiên đề Euclid, $E, A, D$ thẳng hàng và $DE=2BC=12$."
 },
 {
  "topic": 9,
  "level": 4,
  "type": "short_answer",
  "content": "Hai điểm $A, B$ cùng phía đối với đường thẳng $d$. Khoảng cách từ $A$, $B$ đến $d$ lần lượt là $3$ và $5$, khoảng cách giữa hai chân đường vuông góc là $6$. Tìm giá trị nhỏ nhất của $MA+MB$ với $M \\in d$.",
  "options": [],
  "answer": "10",
  "solution": "Lấy $A^\\prime$ đối xứng với $A$ qua $d$ thì $MA+MB=MA^\\prime+MB\\ge A^\\prime B=\\sqrt{6^2+8^2}=10$."
 },
 {
  "topic": 9,
  "level": 4,
  "type": "multiple_choice",
  "content": "Cho $\\triangle ABC$ có $AB<AC$, phân giác $AD$, điểm $M$ thuộc đoạn $AD$ ($M\\ne A$). Khẳng định đúng là:",
  "options": [
   {
    "key": "A",
    "text": "Không so sánh được"
   },
   {
    "key": "B",
    "text": "$MC-MB>AC-AB$"
   },
   {
    "key": "C",
    "text": "$MC-MB<AC-AB$"
   },
   {
    "key": "D",
    "text": "$MC-MB=AC-AB$"
   }
  ],
  "answer": "C",
  "solution": "Lấy $E$ trên $AC$ sao cho $AE=AB$ thì $ME=MB$ (c.g.c). Trong $\\triangle MEC$: $MC-ME<EC=AC-AB$."
 },
 {
  "topic": 9,
  "level": 4,
  "type": "short_answer",
  "content": "Cho tứ giác lồi $ABCD$ có $AC=8$, $BD=10$. Tìm giá trị nhỏ nhất của $MA+MB+MC+MD$ với $M$ tùy ý.",
  "options": [],
  "answer": "18",
  "solution": "$MA+MC\\ge AC$ và $MB+MD\\ge BD$. Dấu bằng khi $M$ là giao điểm hai đường chéo."
 },
 {
  "topic": 10,
  "level": 1,
  "type": "short_answer",
  "content": "Từ các chữ số $0;1;2;3;4;5$ lập được bao nhiêu số có $3$ chữ số khác nhau và chia hết cho $5$?",
  "options": [],
  "answer": "36",
  "solution": "Tận cùng là $0$: $5\\cdot4=20$ số. Tận cùng là $5$: $4\\cdot4=16$ số. Tổng $36$."
 },
 {
  "topic": 10,
  "level": 1,
  "type": "short_answer",
  "content": "Cho $8$ điểm, không có $3$ điểm nào thẳng hàng. Có bao nhiêu đoạn thẳng nối $2$ trong các điểm đó?",
  "options": [],
  "answer": "28",
  "solution": "$\\dfrac{8\\cdot7}{2}=28$."
 },
 {
  "topic": 10,
  "level": 1,
  "type": "short_answer",
  "content": "Có bao nhiêu số tự nhiên có $3$ chữ số mà cả ba chữ số đều lẻ?",
  "options": [],
  "answer": "125",
  "solution": "Mỗi hàng có $5$ cách chọn: $5^3=125$."
 },
 {
  "topic": 10,
  "level": 2,
  "type": "short_answer",
  "content": "Cần ít nhất bao nhiêu học sinh để chắc chắn có $2$ bạn sinh cùng tháng?",
  "options": [],
  "answer": "13",
  "solution": "$12$ bạn có thể sinh ở $12$ tháng khác nhau; bạn thứ $13$ phải trùng tháng."
 },
 {
  "topic": 10,
  "level": 2,
  "type": "short_answer",
  "content": "Một lớp có $40$ học sinh. Chắc chắn có một tháng có ít nhất $k$ bạn cùng sinh. Giá trị lớn nhất của $k$ đúng với mọi trường hợp là bao nhiêu?",
  "options": [],
  "answer": "4",
  "solution": "$40=12\\cdot3+4$ nên có tháng có ít nhất $4$ bạn. Có thể chia $4$ tháng có $4$ bạn, $8$ tháng có $3$ bạn."
 },
 {
  "topic": 10,
  "level": 2,
  "type": "short_answer",
  "content": "Hộp có $10$ bi đỏ, $8$ bi xanh, $6$ bi vàng. Cần lấy ít nhất bao nhiêu viên để chắc chắn có $3$ viên đỏ?",
  "options": [],
  "answer": "17",
  "solution": "Xấu nhất lấy hết $8$ xanh, $6$ vàng và $2$ đỏ ($16$ viên). Viên thứ $17$ là đỏ."
 },
 {
  "topic": 10,
  "level": 3,
  "type": "multiple_choice",
  "content": "Một trong ba bạn An, Bình, Cường làm vỡ kính. An nói: “Bình làm”. Bình nói: “Không phải tôi”. Cường nói: “Không phải tôi”. Biết chỉ có đúng một người nói thật, ai làm vỡ kính?",
  "options": [
   {
    "key": "A",
    "text": "An"
   },
   {
    "key": "B",
    "text": "Không xác định được"
   },
   {
    "key": "C",
    "text": "Cường"
   },
   {
    "key": "D",
    "text": "Bình"
   }
  ],
  "answer": "C",
  "solution": "Câu của An và Bình trái ngược nhau nên đúng một trong hai câu là thật. Vậy Cường nói dối, tức Cường làm vỡ kính."
 },
 {
  "topic": 10,
  "level": 3,
  "type": "short_answer",
  "content": "Năm số nguyên dương khác nhau có tổng bằng $20$. Số lớn nhất trong đó có thể bằng nhiều nhất là bao nhiêu?",
  "options": [],
  "answer": "10",
  "solution": "Bốn số còn lại có tổng nhỏ nhất là $1+2+3+4=10$, nên số lớn nhất không quá $10$."
 },
 {
  "topic": 10,
  "level": 3,
  "type": "short_answer",
  "content": "$6$ đội bóng đá vòng tròn một lượt, thắng được $3$ điểm, hòa mỗi đội $1$ điểm, thua $0$ điểm. Tổng điểm các đội là $40$. Có bao nhiêu trận hòa?",
  "options": [],
  "answer": "5",
  "solution": "Có $15$ trận. Nếu không hòa thì tổng là $45$ điểm; mỗi trận hòa làm giảm $1$ điểm. Vậy có $5$ trận hòa."
 },
 {
  "topic": 10,
  "level": 4,
  "type": "multiple_choice",
  "content": "Có $7$ chiếc cốc đang để ngửa. Mỗi lần được lật đúng $4$ cốc. Cần ít nhất bao nhiêu lần lật để cả $7$ cốc đều úp?",
  "options": [
   {
    "key": "A",
    "text": "$2$ lần"
   },
   {
    "key": "B",
    "text": "$3$ lần"
   },
   {
    "key": "C",
    "text": "Không thể thực hiện được"
   },
   {
    "key": "D",
    "text": "$4$ lần"
   }
  ],
  "answer": "C",
  "solution": "Mỗi lần lật $4$ cốc, tính chẵn lẻ của số cốc úp không đổi. Ban đầu có $0$ cốc úp (chẵn), còn $7$ là số lẻ."
 },
 {
  "topic": 10,
  "level": 4,
  "type": "short_answer",
  "content": "Trên bảng có các số $1;2;\\dots;10$. Mỗi lần xóa hai số $a,b$ và viết số $a+b-1$. Số cuối cùng là bao nhiêu?",
  "options": [],
  "answer": "46",
  "solution": "Sau mỗi lần, tổng giảm đúng $1$. Có $9$ lần nên số cuối là $55-9=46$."
 },
 {
  "topic": 10,
  "level": 4,
  "type": "multiple_choice",
  "content": "Trên bảng có các số $1;2;\\dots;20$. Mỗi lần xóa hai số $a,b$ và viết số $ab+a+b$. Số cuối cùng bằng:",
  "options": [
   {
    "key": "A",
    "text": "$20!$"
   },
   {
    "key": "B",
    "text": "$20!+20$"
   },
   {
    "key": "C",
    "text": "$21!-1$"
   },
   {
    "key": "D",
    "text": "$21!$"
   }
  ],
  "answer": "C",
  "solution": "Vì $ab+a+b+1=(a+1)(b+1)$ nên tích các số $(x+1)$ trên bảng không đổi. Ban đầu tích là $2\\cdot3\\cdots21=21!$, nên số cuối là $21!-1$."
 }
]$bank$::jsonb)
  AS v(topic int, level int, type text, content text, options jsonb, answer text, solution text)
JOIN public.grades g ON g.level = 7
JOIN public.topics t ON t.grade_id = g.id AND t.order_index = v.topic
JOIN public.lessons l ON l.topic_id = t.id AND l.level = v.level AND l.order_index = 1
WHERE NOT EXISTS (SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.content_latex = v.content);
