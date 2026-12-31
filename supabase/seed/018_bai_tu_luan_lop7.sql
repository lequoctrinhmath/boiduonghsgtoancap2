-- ============================================================================
-- Seed 018: Thêm 80 bài tự luận (2 bài / bài học) vào phần ví dụ của lớp 7
-- Chạy nhiều lần không thêm trùng
-- ============================================================================
WITH v AS (
  SELECT * FROM jsonb_to_recordset($tl$[
 {
  "topic": 1,
  "level": 1,
  "ex": {
   "id": "tl-1-1-1",
   "question": "Tự luận (dạng: đặt thừa số chung để chứng minh chia hết). Chứng minh rằng $7^6+7^5-7^4$ chia hết cho $55$.",
   "steps": [
    "Đặt $7^4$ làm thừa số chung: $7^6+7^5-7^4=7^4(7^2+7-1)$.",
    "Ta có $7^2+7-1=55$ nên tổng bằng $7^4\\cdot55 \\vdots 55$."
   ]
  }
 },
 {
  "topic": 1,
  "level": 1,
  "ex": {
   "id": "tl-1-1-2",
   "question": "Tự luận (dạng: tìm số tự nhiên để có phép chia hết). Tìm số tự nhiên $n$ để $3n+10$ chia hết cho $n+2$.",
   "steps": [
    "Viết $3n+10=3(n+2)+4$.",
    "Vì $3(n+2)\\vdots(n+2)$ nên cần $4\\vdots(n+2)$.",
    "Do $n+2\\ge2$ nên $n+2\\in\\{2;4\\}$, suy ra $n\\in\\{0;2\\}$."
   ]
  }
 },
 {
  "topic": 1,
  "level": 2,
  "ex": {
   "id": "tl-1-2-1",
   "question": "Tự luận (dạng: tách thành tích các số liên tiếp). Chứng minh rằng $n(n+1)(2n+1)$ chia hết cho $6$ với mọi số nguyên $n$.",
   "steps": [
    "Vì $2n+1=(n-1)+(n+2)$ nên $n(n+1)(2n+1)=(n-1)n(n+1)+n(n+1)(n+2)$.",
    "Mỗi số hạng là tích ba số nguyên liên tiếp nên chia hết cho $6$. Vậy tổng chia hết cho $6$."
   ]
  }
 },
 {
  "topic": 1,
  "level": 2,
  "ex": {
   "id": "tl-1-2-2",
   "question": "Tự luận (dạng: xét số dư của số nguyên tố). Chứng minh rằng nếu $p$ là số nguyên tố lớn hơn $3$ thì $p^2-1$ chia hết cho $24$.",
   "steps": [
    "$p$ lẻ nên $p-1$ và $p+1$ là hai số chẵn liên tiếp, tích của chúng chia hết cho $8$.",
    "$p$ không chia hết cho $3$ nên một trong hai số $p-1$, $p+1$ chia hết cho $3$.",
    "Vì $(3,8)=1$ nên $p^2-1=(p-1)(p+1)\\vdots24$."
   ]
  }
 },
 {
  "topic": 1,
  "level": 3,
  "ex": {
   "id": "tl-1-3-1",
   "question": "Tự luận (dạng: chứng minh chia hết bằng đồng dư). Chứng minh rằng $3^{2n+1}+2^{n+2}$ chia hết cho $7$ với mọi số tự nhiên $n$.",
   "steps": [
    "Ta có $3^{2n+1}=3\\cdot9^n$ và $9\\equiv2\\pmod7$ nên $3^{2n+1}\\equiv3\\cdot2^n\\pmod7$.",
    "Lại có $2^{n+2}=4\\cdot2^n$.",
    "Suy ra tổng đồng dư với $7\\cdot2^n\\equiv0\\pmod7$."
   ]
  }
 },
 {
  "topic": 1,
  "level": 3,
  "ex": {
   "id": "tl-1-3-2",
   "question": "Tự luận (dạng: chữ số tận cùng của tổng lũy thừa). Tìm chữ số tận cùng của $A=2^{2026}+3^{2026}$.",
   "steps": [
    "Chữ số tận cùng của $2^n$ và $3^n$ lặp theo chu kì $4$, và $2026=4\\cdot506+2$.",
    "$2^{2026}$ tận cùng là $4$, $3^{2026}$ tận cùng là $9$.",
    "Vì $4+9=13$ nên $A$ tận cùng là $3$."
   ]
  }
 },
 {
  "topic": 1,
  "level": 4,
  "ex": {
   "id": "tl-1-4-1",
   "question": "Tự luận (dạng: chứng minh phương trình vô nghiệm nguyên). Chứng minh rằng phương trình $x^2+y^2=2027$ không có nghiệm nguyên.",
   "steps": [
    "Số chính phương chia cho $4$ chỉ dư $0$ hoặc $1$.",
    "Do đó $x^2+y^2$ chia $4$ chỉ dư $0$, $1$ hoặc $2$.",
    "Mà $2027$ chia $4$ dư $3$ nên phương trình vô nghiệm."
   ]
  }
 },
 {
  "topic": 1,
  "level": 4,
  "ex": {
   "id": "tl-1-4-2",
   "question": "Tự luận (dạng: tìm số nguyên để biểu thức là số chính phương). Tìm các số nguyên $n$ để $n^2+2n+12$ là số chính phương.",
   "steps": [
    "Đặt $n^2+2n+12=k^2$ với $k\\in\\mathbb{N}$, ta được $(k-n-1)(k+n+1)=11$.",
    "Tổng hai thừa số bằng $2k\\ge0$ nên hai thừa số là $1$ và $11$, suy ra $k=6$.",
    "Khi đó $n+1=5$ hoặc $n+1=-5$, tức $n=4$ hoặc $n=-6$."
   ]
  }
 },
 {
  "topic": 2,
  "level": 1,
  "ex": {
   "id": "tl-2-1-1",
   "question": "Tự luận (dạng: rút gọn phân thức lũy thừa). Rút gọn $B=\\dfrac{2^{12}\\cdot3^5-4^6\\cdot9^2}{2^{12}\\cdot3^6+8^4\\cdot3^5}$.",
   "steps": [
    "Tử bằng $2^{12}\\cdot3^5-2^{12}\\cdot3^4=2^{12}\\cdot3^4\\cdot2=2^{13}\\cdot3^4$.",
    "Mẫu bằng $2^{12}\\cdot3^6+2^{12}\\cdot3^5=2^{12}\\cdot3^5\\cdot4=2^{14}\\cdot3^5$.",
    "Vậy $B=\\dfrac16$."
   ]
  }
 },
 {
  "topic": 2,
  "level": 1,
  "ex": {
   "id": "tl-2-1-2",
   "question": "Tự luận (dạng: tìm x trong lũy thừa bậc chẵn). Tìm $x$ biết $(2x-1)^4=81$.",
   "steps": [
    "Vì $81=3^4=(-3)^4$ nên $2x-1=3$ hoặc $2x-1=-3$.",
    "Suy ra $x=2$ hoặc $x=-1$."
   ]
  }
 },
 {
  "topic": 2,
  "level": 2,
  "ex": {
   "id": "tl-2-2-1",
   "question": "Tự luận (dạng: so sánh qua lũy thừa trung gian). So sánh $31^{11}$ và $17^{14}$.",
   "steps": [
    "$31^{11}<32^{11}=2^{55}$.",
    "$17^{14}>16^{14}=2^{56}$.",
    "Vì $2^{55}<2^{56}$ nên $31^{11}<17^{14}$."
   ]
  }
 },
 {
  "topic": 2,
  "level": 2,
  "ex": {
   "id": "tl-2-2-2",
   "question": "Tự luận (dạng: so sánh hai phân số chứa lũy thừa). So sánh $A=\\dfrac{10^{2025}+1}{10^{2026}+1}$ và $B=\\dfrac{10^{2026}+1}{10^{2027}+1}$.",
   "steps": [
    "Ta có $10A=1+\\dfrac{9}{10^{2026}+1}$ và $10B=1+\\dfrac{9}{10^{2027}+1}$.",
    "Vì $10^{2026}+1<10^{2027}+1$ nên $10A>10B$, do đó $A>B$."
   ]
  }
 },
 {
  "topic": 2,
  "level": 3,
  "ex": {
   "id": "tl-2-3-1",
   "question": "Tự luận (dạng: tính tổng lũy thừa cách bậc). Tính $S=1+3^2+3^4+\\dots+3^{100}$.",
   "steps": [
    "Nhân hai vế với $9$: $9S=3^2+3^4+\\dots+3^{102}$.",
    "Trừ đi $S$ được $8S=3^{102}-1$.",
    "Vậy $S=\\dfrac{3^{102}-1}{8}$."
   ]
  }
 },
 {
  "topic": 2,
  "level": 3,
  "ex": {
   "id": "tl-2-3-2",
   "question": "Tự luận (dạng: nhóm số hạng để chứng minh chia hết). Chứng minh rằng $A=1+4+4^2+\\dots+4^{59}$ chia hết cho $105$.",
   "steps": [
    "Tổng có $60$ số hạng. Nhóm từng cặp: mỗi nhóm bằng $4^k(1+4)$ nên $A\\vdots5$.",
    "Nhóm từng ba số: mỗi nhóm bằng $4^k(1+4+16)=21\\cdot4^k$ nên $A\\vdots21$.",
    "Vì $(5,21)=1$ nên $A\\vdots105$."
   ]
  }
 },
 {
  "topic": 2,
  "level": 4,
  "ex": {
   "id": "tl-2-4-1",
   "question": "Tự luận (dạng: phương trình mũ đưa về dạng tích). Tìm các số tự nhiên $x,y$ thỏa mãn $2^x+2^y=2^{x+y}$.",
   "steps": [
    "Chuyển vế: $2^{x+y}-2^x-2^y+1=1$, tức $(2^x-1)(2^y-1)=1$.",
    "Hai thừa số là số tự nhiên nên đều bằng $1$.",
    "Vậy $x=y=1$."
   ]
  }
 },
 {
  "topic": 2,
  "level": 4,
  "ex": {
   "id": "tl-2-4-2",
   "question": "Tự luận (dạng: xét chẵn lẻ của số mũ). Tìm số tự nhiên $n$ để $3^n+19$ là số chính phương.",
   "steps": [
    "Nếu $n$ lẻ thì $3^n\\equiv3\\pmod4$ nên $3^n+19\\equiv2\\pmod4$, không là số chính phương.",
    "Nếu $n=2m$, đặt $3^{2m}+19=k^2$ thì $(k-3^m)(k+3^m)=19$.",
    "Suy ra $k-3^m=1$, $k+3^m=19$, nên $3^m=9$. Vậy $n=4$."
   ]
  }
 },
 {
  "topic": 3,
  "level": 1,
  "ex": {
   "id": "tl-3-1-1",
   "question": "Tự luận (dạng: giá trị tuyệt đối bằng biểu thức chứa x). Tìm $x$ biết $|x-3|=2x$.",
   "steps": [
    "Điều kiện $2x\\ge0$, tức $x\\ge0$.",
    "Trường hợp $x-3=2x$ cho $x=-3$ (loại).",
    "Trường hợp $x-3=-2x$ cho $x=1$ (thỏa mãn). Vậy $x=1$."
   ]
  }
 },
 {
  "topic": 3,
  "level": 1,
  "ex": {
   "id": "tl-3-1-2",
   "question": "Tự luận (dạng: tổng các số không âm nhỏ hơn hoặc bằng 0). Tìm $x,y$ biết $\\left|x-\\dfrac12\\right|+\\left|y+\\dfrac23\\right|\\le0$.",
   "steps": [
    "Mỗi giá trị tuyệt đối đều không âm nên tổng không âm.",
    "Bất đẳng thức chỉ đúng khi cả hai bằng $0$.",
    "Vậy $x=\\dfrac12$, $y=-\\dfrac23$."
   ]
  }
 },
 {
  "topic": 3,
  "level": 2,
  "ex": {
   "id": "tl-3-2-1",
   "question": "Tự luận (dạng: sai phân ba thừa số). Tính $S=\\dfrac{1}{1\\cdot2\\cdot3}+\\dfrac{1}{2\\cdot3\\cdot4}+\\dots+\\dfrac{1}{8\\cdot9\\cdot10}$.",
   "steps": [
    "Ta có $\\dfrac{2}{n(n+1)(n+2)}=\\dfrac{1}{n(n+1)}-\\dfrac{1}{(n+1)(n+2)}$.",
    "Cộng lại: $2S=\\dfrac{1}{1\\cdot2}-\\dfrac{1}{9\\cdot10}=\\dfrac{22}{45}$.",
    "Vậy $S=\\dfrac{11}{45}$."
   ]
  }
 },
 {
  "topic": 3,
  "level": 2,
  "ex": {
   "id": "tl-3-2-2",
   "question": "Tự luận (dạng: đặt lũy thừa làm thừa số chung). Tìm số tự nhiên $x$ biết $(x-7)^{x+1}-(x-7)^{x+11}=0$.",
   "steps": [
    "Đặt thừa số chung: $(x-7)^{x+1}\\left[1-(x-7)^{10}\\right]=0$.",
    "Hoặc $x-7=0$, hoặc $(x-7)^{10}=1$.",
    "Vậy $x\\in\\{6;7;8\\}$."
   ]
  }
 },
 {
  "topic": 3,
  "level": 3,
  "ex": {
   "id": "tl-3-3-1",
   "question": "Tự luận (dạng: lập bảng xét dấu). Tìm $x$ biết $|x+1|+|x-2|=2x+1$.",
   "steps": [
    "Với $x<-1$: $1-2x=2x+1$ cho $x=0$ (loại).",
    "Với $-1\\le x\\le2$: $3=2x+1$ cho $x=1$ (nhận).",
    "Với $x>2$: $2x-1=2x+1$ vô nghiệm. Vậy $x=1$."
   ]
  }
 },
 {
  "topic": 3,
  "level": 3,
  "ex": {
   "id": "tl-3-3-2",
   "question": "Tự luận (dạng: tính giá trị biểu thức với điều kiện trị tuyệt đối). Cho $|x|=\\dfrac12$. Tính $A=4x^2-2x+1$.",
   "steps": [
    "Ta có $x=\\dfrac12$ hoặc $x=-\\dfrac12$, và $4x^2=1$.",
    "Với $x=\\dfrac12$ thì $A=1$; với $x=-\\dfrac12$ thì $A=3$."
   ]
  }
 },
 {
  "topic": 3,
  "level": 4,
  "ex": {
   "id": "tl-3-4-1",
   "question": "Tự luận (dạng: cực trị tổng nhiều giá trị tuyệt đối). Tìm giá trị nhỏ nhất của $P=|x-1|+|x-2024|+|x-2026|$.",
   "steps": [
    "$|x-1|+|x-2026|=|x-1|+|2026-x|\\ge2025$.",
    "$|x-2024|\\ge0$ nên $P\\ge2025$.",
    "Dấu bằng xảy ra khi $x=2024$. Vậy $\\min P=2025$."
   ]
  }
 },
 {
  "topic": 3,
  "level": 4,
  "ex": {
   "id": "tl-3-4-2",
   "question": "Tự luận (dạng: trừ số thích hợp để có nhân tử chung). Giải phương trình $\\dfrac{x-90}{10}+\\dfrac{x-76}{12}+\\dfrac{x-58}{14}+\\dfrac{x-36}{16}+\\dfrac{x-15}{17}=15$.",
   "steps": [
    "Vì $15=1+2+3+4+5$, lần lượt trừ $1,2,3,4,5$ vào năm phân thức.",
    "Ta được $(x-100)\\left(\\dfrac1{10}+\\dfrac1{12}+\\dfrac1{14}+\\dfrac1{16}+\\dfrac1{17}\\right)=0$.",
    "Tổng trong ngoặc dương nên $x=100$."
   ]
  }
 },
 {
  "topic": 4,
  "level": 1,
  "ex": {
   "id": "tl-4-1-1",
   "question": "Tự luận (dạng: phân tích để chứng minh chia hết). Chứng minh rằng $(2n+3)^2-9$ chia hết cho $8$ với mọi số nguyên $n$.",
   "steps": [
    "$(2n+3)^2-9=2n(2n+6)=4n(n+3)$.",
    "$n$ và $n+3$ khác tính chẵn lẻ nên $n(n+3)$ chẵn.",
    "Vậy biểu thức chia hết cho $8$."
   ]
  }
 },
 {
  "topic": 4,
  "level": 1,
  "ex": {
   "id": "tl-4-1-2",
   "question": "Tự luận (dạng: tìm x bằng cách phân tích thành nhân tử). Tìm $x$ biết $x^3-4x=0$.",
   "steps": [
    "$x^3-4x=x(x-2)(x+2)$.",
    "Vậy $x\\in\\{-2;0;2\\}$."
   ]
  }
 },
 {
  "topic": 4,
  "level": 2,
  "ex": {
   "id": "tl-4-2-1",
   "question": "Tự luận (dạng: tách hạng tử khi hệ số bậc hai khác 1). Phân tích $2x^2+7x-15$ thành nhân tử.",
   "steps": [
    "Tìm hai số có tích $2\\cdot(-15)=-30$ và tổng $7$: đó là $10$ và $-3$.",
    "$2x^2+10x-3x-15=2x(x+5)-3(x+5)$.",
    "Kết quả: $(x+5)(2x-3)$."
   ]
  }
 },
 {
  "topic": 4,
  "level": 2,
  "ex": {
   "id": "tl-4-2-2",
   "question": "Tự luận (dạng: nhẩm nghiệm đa thức bậc ba). Phân tích $x^3-7x+6$ thành nhân tử.",
   "steps": [
    "Đa thức bằng $0$ tại $x=1$ nên có nhân tử $x-1$.",
    "$x^3-7x+6=(x-1)(x^2+x-6)$.",
    "Kết quả: $(x-1)(x-2)(x+3)$."
   ]
  }
 },
 {
  "topic": 4,
  "level": 3,
  "ex": {
   "id": "tl-4-3-1",
   "question": "Tự luận (dạng: đặt ẩn phụ hai biến). Phân tích $(x^2+4x+8)^2+3x(x^2+4x+8)+2x^2$ thành nhân tử.",
   "steps": [
    "Đặt $t=x^2+4x+8$, biểu thức là $t^2+3xt+2x^2=(t+x)(t+2x)$.",
    "Thay lại: $(x^2+5x+8)(x^2+6x+8)$.",
    "Kết quả: $(x+2)(x+4)(x^2+5x+8)$."
   ]
  }
 },
 {
  "topic": 4,
  "level": 3,
  "ex": {
   "id": "tl-4-3-2",
   "question": "Tự luận (dạng: chứng minh các biến bằng nhau). Cho $a^2+b^2+c^2=ab+bc+ca$. Chứng minh $a=b=c$.",
   "steps": [
    "Nhân hai vế với $2$ rồi chuyển vế.",
    "Ta được $(a-b)^2+(b-c)^2+(c-a)^2=0$.",
    "Mỗi bình phương không âm nên đều bằng $0$, suy ra $a=b=c$."
   ]
  }
 },
 {
  "topic": 4,
  "level": 4,
  "ex": {
   "id": "tl-4-4-1",
   "question": "Tự luận (dạng: đa thức hoán vị vòng quanh). Phân tích $P=ab(a-b)+bc(b-c)+ca(c-a)$ thành nhân tử.",
   "steps": [
    "Viết $c-a=-(a-b)-(b-c)$.",
    "$P=(a-b)(ab-ca)+(b-c)(bc-ca)=a(a-b)(b-c)-c(b-c)(a-b)$.",
    "Vậy $P=(a-b)(b-c)(a-c)$."
   ]
  }
 },
 {
  "topic": 4,
  "level": 4,
  "ex": {
   "id": "tl-4-4-2",
   "question": "Tự luận (dạng: tích năm số nguyên liên tiếp). Chứng minh rằng $n^5-5n^3+4n$ chia hết cho $120$ với mọi số nguyên $n$.",
   "steps": [
    "$n^5-5n^3+4n=n(n^2-1)(n^2-4)$.",
    "Biểu thức bằng $(n-2)(n-1)n(n+1)(n+2)$, tích năm số nguyên liên tiếp.",
    "Tích này chia hết cho $5!=120$."
   ]
  }
 },
 {
  "topic": 5,
  "level": 1,
  "ex": {
   "id": "tl-5-1-1",
   "question": "Tự luận (dạng: chứng minh tỉ lệ thức). Cho $\\dfrac ab=\\dfrac cd$ với $b,d\\ne0$. Chứng minh $\\dfrac{a+b}{b}=\\dfrac{c+d}{d}$.",
   "steps": [
    "Cộng $1$ vào hai vế của $\\dfrac ab=\\dfrac cd$.",
    "Ta được $\\dfrac ab+1=\\dfrac cd+1$, tức $\\dfrac{a+b}{b}=\\dfrac{c+d}{d}$."
   ]
  }
 },
 {
  "topic": 5,
  "level": 1,
  "ex": {
   "id": "tl-5-1-2",
   "question": "Tự luận (dạng: bài toán hình học dùng tỉ số). Một hình chữ nhật có chu vi $56\\text{ m}$, tỉ số giữa chiều rộng và chiều dài là $\\dfrac34$. Tính diện tích.",
   "steps": [
    "Nửa chu vi là $28\\text{ m}$. Gọi chiều rộng $a$, chiều dài $b$ thì $\\dfrac a3=\\dfrac b4=\\dfrac{28}{7}=4$.",
    "Suy ra $a=12$, $b=16$.",
    "Diện tích là $12\\cdot16=192\\text{ m}^2$."
   ]
  }
 },
 {
  "topic": 5,
  "level": 2,
  "ex": {
   "id": "tl-5-2-1",
   "question": "Tự luận (dạng: đặt k để chứng minh đẳng thức). Cho $\\dfrac ab=\\dfrac cd$. Chứng minh $\\dfrac{2a+3c}{2b+3d}=\\dfrac{2a-3c}{2b-3d}$ (các mẫu khác $0$).",
   "steps": [
    "Đặt $\\dfrac ab=\\dfrac cd=k$ thì $a=bk$, $c=dk$.",
    "Vế trái bằng $\\dfrac{k(2b+3d)}{2b+3d}=k$, vế phải bằng $\\dfrac{k(2b-3d)}{2b-3d}=k$.",
    "Vậy hai vế bằng nhau."
   ]
  }
 },
 {
  "topic": 5,
  "level": 2,
  "ex": {
   "id": "tl-5-2-2",
   "question": "Tự luận (dạng: điều kiện dạng tích ba biến). Tìm $x,y,z$ biết $\\dfrac x2=\\dfrac y3=\\dfrac z5$ và $xyz=810$.",
   "steps": [
    "Đặt tỉ số chung là $k$: $x=2k$, $y=3k$, $z=5k$.",
    "$30k^3=810$ nên $k^3=27$, $k=3$.",
    "Vậy $x=6$, $y=9$, $z=15$."
   ]
  }
 },
 {
  "topic": 5,
  "level": 3,
  "ex": {
   "id": "tl-5-3-1",
   "question": "Tự luận (dạng: xét tổng bằng 0 và khác 0). Cho $\\dfrac{a}{b+c}=\\dfrac{b}{c+a}=\\dfrac{c}{a+b}$ với $a,b,c\\ne0$ và các mẫu khác $0$. Tính $Q=\\dfrac{b+c}{a}+\\dfrac{c+a}{b}+\\dfrac{a+b}{c}$.",
   "steps": [
    "Nếu $a+b+c=0$ thì $b+c=-a$, $c+a=-b$, $a+b=-c$ nên $Q=-3$.",
    "Nếu $a+b+c\\ne0$ thì mỗi tỉ số bằng $\\dfrac12$ nên $Q=2+2+2=6$."
   ]
  }
 },
 {
  "topic": 5,
  "level": 3,
  "ex": {
   "id": "tl-5-3-2",
   "question": "Tự luận (dạng: ẩn nằm ở mẫu). Tìm $x,y$ biết $\\dfrac{1+2y}{18}=\\dfrac{1+4y}{24}=\\dfrac{1+6y}{6x}$.",
   "steps": [
    "Từ hai tỉ số đầu: $24(1+2y)=18(1+4y)$, suy ra $y=\\dfrac14$.",
    "Khi đó mỗi tỉ số bằng $\\dfrac1{12}$.",
    "Từ $\\dfrac{5}{2\\cdot6x}=\\dfrac1{12}$ được $x=5$."
   ]
  }
 },
 {
  "topic": 5,
  "level": 4,
  "ex": {
   "id": "tl-5-4-1",
   "question": "Tự luận (dạng: lũy thừa của dãy tỉ số). Cho $\\dfrac ab=\\dfrac bc=\\dfrac cd$ với $b+c+d\\ne0$. Chứng minh $\\left(\\dfrac{a+b+c}{b+c+d}\\right)^3=\\dfrac ad$.",
   "steps": [
    "Theo tính chất dãy tỉ số: $\\dfrac ab=\\dfrac bc=\\dfrac cd=\\dfrac{a+b+c}{b+c+d}=k$.",
    "Do đó $k^3=\\dfrac ab\\cdot\\dfrac bc\\cdot\\dfrac cd=\\dfrac ad$."
   ]
  }
 },
 {
  "topic": 5,
  "level": 4,
  "ex": {
   "id": "tl-5-4-2",
   "question": "Tự luận (dạng: biến đổi dãy tỉ số với hệ số thích hợp). Cho $\\dfrac{x}{a+2b+c}=\\dfrac{y}{2a+b-c}=\\dfrac{z}{4a-4b+c}$. Chứng minh $\\dfrac{a}{x+2y+z}=\\dfrac{b}{2x+y-z}=\\dfrac{c}{4x-4y+z}$ (giả thiết các mẫu và tỉ số khác $0$).",
   "steps": [
    "Đặt tỉ số chung là $k$: $x=k(a+2b+c)$, $y=k(2a+b-c)$, $z=k(4a-4b+c)$.",
    "Tính được $x+2y+z=9ak$, $2x+y-z=9bk$, $4x-4y+z=9ck$.",
    "Vậy cả ba tỉ số cần chứng minh đều bằng $\\dfrac{1}{9k}$."
   ]
  }
 },
 {
  "topic": 6,
  "level": 1,
  "ex": {
   "id": "tl-6-1-1",
   "question": "Tự luận (dạng: giá trị lớn nhất với hai biến). Tìm giá trị lớn nhất của $C=5-|2x-6|-(y+1)^2$.",
   "steps": [
    "Vì $|2x-6|\\ge0$ và $(y+1)^2\\ge0$ nên $C\\le5$.",
    "Dấu bằng xảy ra khi $x=3$ và $y=-1$. Vậy $\\max C=5$."
   ]
  }
 },
 {
  "topic": 6,
  "level": 1,
  "ex": {
   "id": "tl-6-1-2",
   "question": "Tự luận (dạng: dùng tính không âm để tìm x, y). Tìm $x,y$ biết $(x-3)^{2026}+|2y+4|\\le0$.",
   "steps": [
    "Hai số hạng đều không âm.",
    "Tổng không dương chỉ khi cả hai bằng $0$.",
    "Vậy $x=3$, $y=-2$."
   ]
  }
 },
 {
  "topic": 6,
  "level": 2,
  "ex": {
   "id": "tl-6-2-1",
   "question": "Tự luận (dạng: tách bình phương với hệ số phân số). Tìm giá trị nhỏ nhất của $A=x^2-5x+7$.",
   "steps": [
    "$A=\\left(x-\\dfrac52\\right)^2+\\dfrac34$.",
    "Vậy $\\min A=\\dfrac34$ khi $x=\\dfrac52$."
   ]
  }
 },
 {
  "topic": 6,
  "level": 2,
  "ex": {
   "id": "tl-6-2-2",
   "question": "Tự luận (dạng: tách phần nguyên của phân thức). Tìm giá trị lớn nhất của $B=\\dfrac{2x^2+7}{x^2+2}$.",
   "steps": [
    "$B=2+\\dfrac{3}{x^2+2}$.",
    "Vì $x^2+2\\ge2$ nên $B\\le2+\\dfrac32=\\dfrac72$.",
    "Dấu bằng khi $x=0$."
   ]
  }
 },
 {
  "topic": 6,
  "level": 3,
  "ex": {
   "id": "tl-6-3-1",
   "question": "Tự luận (dạng: chứng minh bất đẳng thức bằng tổng bình phương). Chứng minh $a^2+b^2+1\\ge ab+a+b$ với mọi $a,b$.",
   "steps": [
    "Nhân hai vế với $2$ rồi chuyển vế.",
    "Ta được $(a-b)^2+(a-1)^2+(b-1)^2\\ge0$, luôn đúng.",
    "Dấu bằng khi $a=b=1$."
   ]
  }
 },
 {
  "topic": 6,
  "level": 3,
  "ex": {
   "id": "tl-6-3-2",
   "question": "Tự luận (dạng: bất đẳng thức giữa bình phương của tổng và tổng bình phương). Chứng minh $(a+b+c)^2\\le3(a^2+b^2+c^2)$.",
   "steps": [
    "Xét hiệu $3(a^2+b^2+c^2)-(a+b+c)^2$.",
    "Hiệu bằng $(a-b)^2+(b-c)^2+(c-a)^2\\ge0$.",
    "Dấu bằng khi $a=b=c$."
   ]
  }
 },
 {
  "topic": 6,
  "level": 4,
  "ex": {
   "id": "tl-6-4-1",
   "question": "Tự luận (dạng: cực trị có điều kiện tổng). Cho $x,y>0$ và $x+y=10$. Tìm giá trị nhỏ nhất của $\\dfrac1x+\\dfrac1y$.",
   "steps": [
    "$\\dfrac1x+\\dfrac1y=\\dfrac{10}{xy}$.",
    "Vì $(x+y)^2\\ge4xy$ nên $xy\\le25$.",
    "Vậy giá trị nhỏ nhất là $\\dfrac25$ khi $x=y=5$."
   ]
  }
 },
 {
  "topic": 6,
  "level": 4,
  "ex": {
   "id": "tl-6-4-2",
   "question": "Tự luận (dạng: đổi biến để đưa về tam thức bậc hai). Cho $x\\ne0$. Tìm giá trị nhỏ nhất của $A=\\dfrac{x^2-2x+2026}{x^2}$.",
   "steps": [
    "Đặt $t=\\dfrac1x$ thì $A=2026t^2-2t+1$.",
    "$A=2026\\left(t-\\dfrac1{2026}\\right)^2+\\dfrac{2025}{2026}$.",
    "Vậy $\\min A=\\dfrac{2025}{2026}$ khi $x=2026$."
   ]
  }
 },
 {
  "topic": 7,
  "level": 1,
  "ex": {
   "id": "tl-7-1-1",
   "question": "Tự luận (dạng: phương trình có mẫu số). Giải phương trình $\\dfrac{x+1}{2}-\\dfrac{x-2}{3}=2$.",
   "steps": [
    "Nhân hai vế với $6$: $3(x+1)-2(x-2)=12$.",
    "Thu gọn: $x+7=12$, nên $x=5$."
   ]
  }
 },
 {
  "topic": 7,
  "level": 1,
  "ex": {
   "id": "tl-7-1-2",
   "question": "Tự luận (dạng: chứng minh đa thức không có nghiệm). Chứng minh đa thức $Q(x)=x^4+3x^2+2$ không có nghiệm.",
   "steps": [
    "Với mọi $x$: $x^4\\ge0$ và $x^2\\ge0$.",
    "Do đó $Q(x)\\ge2>0$, nên không có $x$ nào để $Q(x)=0$."
   ]
  }
 },
 {
  "topic": 7,
  "level": 2,
  "ex": {
   "id": "tl-7-2-1",
   "question": "Tự luận (dạng: nhóm hạng tử đưa về dạng tích). Tìm các số nguyên $x,y$ thỏa mãn $xy-3x+2y=11$.",
   "steps": [
    "Trừ $6$ ở hai vế: $(x+2)(y-3)=5$.",
    "$x+2$ và $y-3$ là các ước tương ứng của $5$.",
    "Nghiệm: $(-1;8)$, $(3;4)$, $(-3;-2)$, $(-7;2)$."
   ]
  }
 },
 {
  "topic": 7,
  "level": 2,
  "ex": {
   "id": "tl-7-2-2",
   "question": "Tự luận (dạng: phương trình phân số nghiệm nguyên). Tìm các số nguyên $x,y$ ($y\\ne0$) thỏa mãn $\\dfrac x3-\\dfrac4y=\\dfrac15$.",
   "steps": [
    "Quy đồng khử mẫu: $5xy-60=3y$, tức $y(5x-3)=60$.",
    "$5x-3$ là ước của $60$ và chia $5$ dư $2$, nên $5x-3\\in\\{-3;2;12\\}$.",
    "Nghiệm: $(0;-20)$, $(1;30)$, $(3;5)$."
   ]
  }
 },
 {
  "topic": 7,
  "level": 3,
  "ex": {
   "id": "tl-7-3-1",
   "question": "Tự luận (dạng: biện luận theo tham số). Giải và biện luận phương trình $(m-3)x=m^2-9$.",
   "steps": [
    "Vế phải bằng $(m-3)(m+3)$.",
    "Nếu $m\\ne3$ thì phương trình có nghiệm duy nhất $x=m+3$.",
    "Nếu $m=3$ thì phương trình là $0x=0$, có vô số nghiệm."
   ]
  }
 },
 {
  "topic": 7,
  "level": 3,
  "ex": {
   "id": "tl-7-3-2",
   "question": "Tự luận (dạng: hai phương trình tương đương). Tìm $m$ để hai phương trình $3x-6=0$ và $(m+1)x=8$ tương đương.",
   "steps": [
    "Phương trình thứ nhất có tập nghiệm $\\{2\\}$.",
    "Thay $x=2$ vào phương trình thứ hai: $2(m+1)=8$, nên $m=3$.",
    "Với $m=3$ phương trình $4x=8$ chỉ có nghiệm $x=2$. Vậy $m=3$."
   ]
  }
 },
 {
  "topic": 7,
  "level": 4,
  "ex": {
   "id": "tl-7-4-1",
   "question": "Tự luận (dạng: đưa về tổng bình phương). Tìm $x,y$ thỏa mãn $x^2+y^2-4x+6y+13=0$.",
   "steps": [
    "Biến đổi: $(x-2)^2+(y+3)^2=0$.",
    "Hai bình phương không âm nên đều bằng $0$.",
    "Vậy $x=2$, $y=-3$."
   ]
  }
 },
 {
  "topic": 7,
  "level": 4,
  "ex": {
   "id": "tl-7-4-2",
   "question": "Tự luận (dạng: kẹp giữa hai số chính phương liên tiếp). Tìm các số nguyên $x,y$ thỏa mãn $y^2=x^2+x+1$.",
   "steps": [
    "Nếu $x>0$ thì $x^2<y^2<(x+1)^2$, vô lí.",
    "Nếu $x<-1$ thì $(x+1)^2<y^2<x^2$, vô lí.",
    "Vậy $x\\in\\{0;-1\\}$, khi đó $y=\\pm1$."
   ]
  }
 },
 {
  "topic": 8,
  "level": 1,
  "ex": {
   "id": "tl-8-1-1",
   "question": "Tự luận (dạng: trung tuyến của tam giác cân). Cho $\\triangle ABC$ cân tại $A$, $M$ là trung điểm $BC$. Chứng minh $AM\\perp BC$.",
   "steps": [
    "$\\triangle ABM=\\triangle ACM$ (c.c.c).",
    "Suy ra $\\widehat{AMB}=\\widehat{AMC}$.",
    "Hai góc này kề bù nên mỗi góc bằng $90^\\circ$. Vậy $AM\\perp BC$."
   ]
  }
 },
 {
  "topic": 8,
  "level": 1,
  "ex": {
   "id": "tl-8-1-2",
   "question": "Tự luận (dạng: hai đường phân giác trong tam giác cân). Cho $\\triangle ABC$ cân tại $A$, các đường phân giác $BD$, $CE$ ($D\\in AC$, $E\\in AB$). Chứng minh $BD=CE$.",
   "steps": [
    "Vì $\\widehat B=\\widehat C$ nên $\\widehat{ABD}=\\widehat{ACE}$.",
    "Xét $\\triangle ABD$ và $\\triangle ACE$ có $AB=AC$, $\\widehat A$ chung, $\\widehat{ABD}=\\widehat{ACE}$.",
    "Hai tam giác bằng nhau (g.c.g), suy ra $BD=CE$."
   ]
  }
 },
 {
  "topic": 8,
  "level": 2,
  "ex": {
   "id": "tl-8-2-1",
   "question": "Tự luận (dạng: nhân đôi trung tuyến để có song song). Cho $\\triangle ABC$, $M$ là trung điểm $BC$. Trên tia đối của $MA$ lấy $D$ sao cho $MD=MA$. Chứng minh $AB\\parallel CD$ và $AC\\parallel BD$.",
   "steps": [
    "$\\triangle ABM=\\triangle DCM$ (c.g.c) nên $\\widehat{ABM}=\\widehat{DCM}$, hai góc so le trong, suy ra $AB\\parallel CD$.",
    "$\\triangle ACM=\\triangle DBM$ (c.g.c) nên $\\widehat{ACM}=\\widehat{DBM}$, suy ra $AC\\parallel BD$."
   ]
  }
 },
 {
  "topic": 8,
  "level": 2,
  "ex": {
   "id": "tl-8-2-2",
   "question": "Tự luận (dạng: trung tuyến ứng với cạnh huyền). Cho $\\triangle ABC$ vuông tại $A$, $M$ là trung điểm $BC$. Chứng minh $AM=\\dfrac12BC$.",
   "steps": [
    "Lấy $D$ trên tia đối của $MA$ với $MD=MA$. Khi đó $\\triangle ABM=\\triangle DCM$ nên $CD=AB$ và $CD\\parallel AB$.",
    "Vì $AB\\perp AC$ nên $CD\\perp AC$.",
    "$\\triangle BAC=\\triangle DCA$ (c.g.c) nên $BC=AD=2AM$."
   ]
  }
 },
 {
  "topic": 8,
  "level": 3,
  "ex": {
   "id": "tl-8-3-1",
   "question": "Tự luận (dạng: phân giác trong tam giác có góc 30 độ). Cho $\\triangle ABC$ vuông tại $A$, $\\widehat B=60^\\circ$, phân giác $BD$. Chứng minh $AD=\\dfrac12DC$.",
   "steps": [
    "$\\widehat{ABD}=\\widehat{DBC}=30^\\circ=\\widehat C$.",
    "$\\triangle ABD$ vuông tại $A$ có góc $30^\\circ$ nên $AD=\\dfrac12BD$.",
    "$\\triangle DBC$ cân tại $D$ nên $BD=DC$. Vậy $AD=\\dfrac12DC$."
   ]
  }
 },
 {
  "topic": 8,
  "level": 3,
  "ex": {
   "id": "tl-8-3-2",
   "question": "Tự luận (dạng: chứng minh tam giác đều). Cho $\\triangle ABC$ đều. Trên $AB$, $BC$, $CA$ lấy $D$, $E$, $F$ sao cho $AD=BE=CF$. Chứng minh $\\triangle DEF$ đều.",
   "steps": [
    "Vì $AB=BC=CA$ nên $BD=CE=AF$.",
    "$\\triangle ADF=\\triangle BED=\\triangle CFE$ (c.g.c).",
    "Suy ra $DF=DE=EF$. Vậy $\\triangle DEF$ đều."
   ]
  }
 },
 {
  "topic": 8,
  "level": 4,
  "ex": {
   "id": "tl-8-4-1",
   "question": "Tự luận (dạng: dựng hai tam giác đều ra ngoài). Cho $\\triangle ABC$ có $\\widehat A<120^\\circ$. Dựng ra ngoài các tam giác đều $ABD$, $ACE$. Gọi $O$ là giao điểm của $DC$ và $BE$. Chứng minh $DC=BE$ và $\\widehat{BOD}=60^\\circ$.",
   "steps": [
    "$\\widehat{DAC}=\\widehat{BAC}+60^\\circ=\\widehat{BAE}$.",
    "$\\triangle ADC=\\triangle ABE$ (c.g.c) nên $DC=BE$ và $\\widehat{ADC}=\\widehat{ABE}$.",
    "Hai tam giác tạo bởi $AB$ và $DO$ có hai cặp góc bằng nhau (một cặp đối đỉnh), nên $\\widehat{BOD}=\\widehat{BAD}=60^\\circ$."
   ]
  }
 },
 {
  "topic": 8,
  "level": 4,
  "ex": {
   "id": "tl-8-4-2",
   "question": "Tự luận (dạng: dựng hai tam giác vuông cân ra ngoài). Cho $\\triangle ABC$ nhọn. Dựng ra ngoài các tam giác vuông cân tại $A$ là $ABD$ và $ACE$. Chứng minh $DC=BE$ và $DC\\perp BE$.",
   "steps": [
    "$\\widehat{DAC}=\\widehat{BAC}+90^\\circ=\\widehat{BAE}$.",
    "$\\triangle ADC=\\triangle ABE$ (c.g.c) nên $DC=BE$ và $\\widehat{ADC}=\\widehat{ABE}$.",
    "Gọi $O$ là giao điểm của $DC$ và $BE$, suy ra $\\widehat{BOD}=\\widehat{BAD}=90^\\circ$. Vậy $DC\\perp BE$."
   ]
  }
 },
 {
  "topic": 9,
  "level": 1,
  "ex": {
   "id": "tl-9-1-1",
   "question": "Tự luận (dạng: trọng tâm trong tam giác cân). Cho $\\triangle ABC$ cân tại $A$, trung tuyến $BM$, $CN$ cắt nhau tại $G$. Chứng minh $BM=CN$ và $AG$ là phân giác góc $A$.",
   "steps": [
    "$\\triangle ABM=\\triangle ACN$ (c.g.c) nên $BM=CN$.",
    "$G$ là trọng tâm nên $AG$ nằm trên trung tuyến kẻ từ $A$.",
    "Trong tam giác cân tại $A$, trung tuyến từ $A$ cũng là phân giác."
   ]
  }
 },
 {
  "topic": 9,
  "level": 1,
  "ex": {
   "id": "tl-9-1-2",
   "question": "Tự luận (dạng: đường trung trực và trung điểm cạnh huyền). Cho $\\triangle ABC$ vuông tại $A$. Đường trung trực của $AB$ cắt $BC$ tại $M$. Chứng minh $M$ là trung điểm $BC$.",
   "steps": [
    "$M$ thuộc trung trực của $AB$ nên $MA=MB$, do đó $\\widehat{MAB}=\\widehat B$.",
    "$\\widehat{MAC}=90^\\circ-\\widehat B=\\widehat C$ nên $MA=MC$.",
    "Vậy $MB=MC$."
   ]
  }
 },
 {
  "topic": 9,
  "level": 2,
  "ex": {
   "id": "tl-9-2-1",
   "question": "Tự luận (dạng: chứng minh vuông góc bằng trực tâm). Cho $\\triangle ABC$ vuông tại $A$, $D$ thuộc cạnh $AC$ ($D$ khác $A$, $C$). Kẻ $DE\\perp BC$ tại $E$, đường thẳng $ED$ cắt đường thẳng $AB$ tại $F$. Chứng minh $BD\\perp CF$.",
   "steps": [
    "Trong $\\triangle BFC$ có $FE\\perp BC$ và $CA\\perp BF$.",
    "$FE$ và $CA$ cắt nhau tại $D$ nên $D$ là trực tâm của $\\triangle BFC$.",
    "Suy ra $BD$ là đường cao thứ ba, tức $BD\\perp CF$."
   ]
  }
 },
 {
  "topic": 9,
  "level": 2,
  "ex": {
   "id": "tl-9-2-2",
   "question": "Tự luận (dạng: chứng minh song song trong tam giác cân). Cho $\\triangle ABC$ nhọn, cân tại $A$, đường cao $BH$, $CK$. Chứng minh $HK\\parallel BC$.",
   "steps": [
    "$\\triangle ABH=\\triangle ACK$ (cạnh huyền, góc nhọn) nên $AH=AK$.",
    "$\\triangle AHK$ cân tại $A$ nên $\\widehat{AKH}=\\dfrac{180^\\circ-\\widehat A}{2}=\\widehat{ABC}$.",
    "Hai góc đồng vị bằng nhau nên $HK\\parallel BC$."
   ]
  }
 },
 {
  "topic": 9,
  "level": 3,
  "ex": {
   "id": "tl-9-3-1",
   "question": "Tự luận (dạng: chứng minh thẳng hàng bằng góc bẹt). Cho $M$ là trung điểm $AB$. Trên hai nửa mặt phẳng đối nhau bờ $AB$ kẻ $Ax\\parallel By$, lấy $C\\in Ax$, $D\\in By$ sao cho $AC=BD$. Chứng minh $C$, $M$, $D$ thẳng hàng.",
   "steps": [
    "$\\triangle AMC=\\triangle BMD$ (c.g.c) nên $\\widehat{AMC}=\\widehat{BMD}$.",
    "$\\widehat{AMD}+\\widehat{BMD}=180^\\circ$ nên $\\widehat{AMD}+\\widehat{AMC}=180^\\circ$.",
    "Vậy $C$, $M$, $D$ thẳng hàng."
   ]
  }
 },
 {
  "topic": 9,
  "level": 3,
  "ex": {
   "id": "tl-9-3-2",
   "question": "Tự luận (dạng: đồng quy của phân giác trong và ngoài). Cho $\\triangle ABC$. Hai đường phân giác góc ngoài tại $B$ và $C$ cắt nhau tại $K$. Chứng minh $AK$ là phân giác góc $A$.",
   "steps": [
    "$K$ thuộc phân giác ngoài tại $B$ nên cách đều hai đường thẳng $AB$, $BC$.",
    "$K$ thuộc phân giác ngoài tại $C$ nên cách đều hai đường thẳng $BC$, $AC$.",
    "Do đó $K$ cách đều $AB$, $AC$ và nằm trong góc $A$, nên $K$ thuộc phân giác góc $A$."
   ]
  }
 },
 {
  "topic": 9,
  "level": 4,
  "ex": {
   "id": "tl-9-4-1",
   "question": "Tự luận (dạng: đánh giá dưới cho trung tuyến). Cho $\\triangle ABC$, trung tuyến $AM$. Chứng minh $AM>\\dfrac{AB+AC-BC}{2}$.",
   "steps": [
    "Trong $\\triangle ABM$: $AM>AB-BM$.",
    "Trong $\\triangle ACM$: $AM>AC-CM$.",
    "Cộng lại: $2AM>AB+AC-BC$."
   ]
  }
 },
 {
  "topic": 9,
  "level": 4,
  "ex": {
   "id": "tl-9-4-2",
   "question": "Tự luận (dạng: tổng ba đường trung tuyến). Chứng minh tổng ba đường trung tuyến của tam giác nhỏ hơn chu vi và lớn hơn $\\dfrac34$ chu vi.",
   "steps": [
    "Mỗi trung tuyến nhỏ hơn nửa tổng hai cạnh cùng xuất phát từ đỉnh đó, cộng lại được tổng nhỏ hơn chu vi.",
    "Với trọng tâm $G$: $BG+CG>BC$, tức $\\dfrac23(m_b+m_c)>a$.",
    "Cộng ba bất đẳng thức tương tự: $\\dfrac43(m_a+m_b+m_c)>a+b+c$, suy ra điều phải chứng minh."
   ]
  }
 },
 {
  "topic": 10,
  "level": 1,
  "ex": {
   "id": "tl-10-1-1",
   "question": "Tự luận (dạng: đếm phần bù). Có bao nhiêu số tự nhiên có $3$ chữ số trong đó có ít nhất một chữ số $5$?",
   "steps": [
    "Có $900$ số có $3$ chữ số.",
    "Số các số không chứa chữ số $5$ là $8\\cdot9\\cdot9=648$.",
    "Kết quả: $900-648=252$ số."
   ]
  }
 },
 {
  "topic": 10,
  "level": 1,
  "ex": {
   "id": "tl-10-1-2",
   "question": "Tự luận (dạng: tìm số điểm khi biết số đoạn thẳng). Cho $n$ điểm, nối từng cặp điểm được $105$ đoạn thẳng. Tìm $n$.",
   "steps": [
    "Số đoạn thẳng là $\\dfrac{n(n-1)}2=105$.",
    "Suy ra $n(n-1)=210=15\\cdot14$, nên $n=15$."
   ]
  }
 },
 {
  "topic": 10,
  "level": 2,
  "ex": {
   "id": "tl-10-2-1",
   "question": "Tự luận (dạng: Dirichlet với chữ số tận cùng). Chứng minh trong $11$ số tự nhiên bất kì luôn có hai số có hiệu chia hết cho $10$.",
   "steps": [
    "Có $10$ chữ số tận cùng từ $0$ đến $9$.",
    "Có $11$ số nên theo nguyên lí Dirichlet có hai số cùng chữ số tận cùng.",
    "Hiệu của hai số đó chia hết cho $10$."
   ]
  }
 },
 {
  "topic": 10,
  "level": 2,
  "ex": {
   "id": "tl-10-2-2",
   "question": "Tự luận (dạng: ghép cặp số dư để lập chuồng). Chứng minh trong $7$ số nguyên bất kì luôn có hai số có tổng hoặc hiệu chia hết cho $10$.",
   "steps": [
    "Chia các số dư khi chia cho $10$ thành $6$ nhóm: $\\{0\\}$, $\\{5\\}$, $\\{1;9\\}$, $\\{2;8\\}$, $\\{3;7\\}$, $\\{4;6\\}$.",
    "Có $7$ số nên hai số cùng thuộc một nhóm.",
    "Nếu cùng số dư thì hiệu chia hết cho $10$, nếu số dư bù nhau thì tổng chia hết cho $10$."
   ]
  }
 },
 {
  "topic": 10,
  "level": 3,
  "ex": {
   "id": "tl-10-3-1",
   "question": "Tự luận (dạng: nguyên lí cực hạn). Trên đường tròn viết một số số thực sao cho mỗi số bằng trung bình cộng hai số kề nó. Chứng minh tất cả các số bằng nhau.",
   "steps": [
    "Gọi $M$ là số lớn nhất. Hai số kề $M$ đều không vượt quá $M$.",
    "Trung bình cộng của chúng bằng $M$ nên cả hai bằng $M$.",
    "Lặp lại lập luận dọc đường tròn, mọi số đều bằng $M$."
   ]
  }
 },
 {
  "topic": 10,
  "level": 3,
  "ex": {
   "id": "tl-10-3-2",
   "question": "Tự luận (dạng: bài toán quen biết). Chứng minh trong $6$ người bất kì luôn có $3$ người đôi một quen nhau hoặc $3$ người đôi một không quen nhau.",
   "steps": [
    "Chọn người $A$. Trong $5$ người còn lại, có $3$ người cùng quen $A$ hoặc cùng không quen $A$.",
    "Giả sử $B$, $C$, $D$ cùng quen $A$. Nếu có hai người trong đó quen nhau thì cùng $A$ tạo thành bộ ba quen nhau.",
    "Nếu không, $B$, $C$, $D$ đôi một không quen. Trường hợp cùng không quen $A$ chứng minh tương tự."
   ]
  }
 },
 {
  "topic": 10,
  "level": 4,
  "ex": {
   "id": "tl-10-4-1",
   "question": "Tự luận (dạng: bất biến chẵn lẻ của tổng). Trên bảng có các số $1;2;\\dots;2026$. Mỗi lần chọn hai số và cộng thêm $1$ vào mỗi số. Có thể làm cho tất cả các số bằng nhau không?",
   "steps": [
    "Tổng ban đầu là $1013\\cdot2027$, một số lẻ.",
    "Mỗi lần tổng tăng $2$ nên luôn lẻ.",
    "Nếu tất cả bằng $k$ thì tổng là $2026k$, một số chẵn. Vậy không thể."
   ]
  }
 },
 {
  "topic": 10,
  "level": 4,
  "ex": {
   "id": "tl-10-4-2",
   "question": "Tự luận (dạng: tô màu bàn cờ). Bàn cờ $8\\times8$ bị bỏ đi hai ô ở hai góc đối diện. Có lát kín được phần còn lại bằng $31$ quân đô-mi-nô $1\\times2$ không?",
   "steps": [
    "Tô màu đen trắng xen kẽ. Hai ô góc đối diện cùng màu nên còn $32$ ô một màu và $30$ ô màu kia.",
    "Mỗi quân đô-mi-nô luôn phủ đúng một ô đen và một ô trắng.",
    "$31$ quân phủ $31$ ô mỗi màu, mâu thuẫn. Vậy không lát được."
   ]
  }
 }
]$tl$::jsonb) AS x(topic int, level int, ex jsonb)
), n AS (
  SELECT l.id, jsonb_agg(v.ex ORDER BY v.ex->>'id') AS items
  FROM v
  JOIN public.grades g ON g.level = 7
  JOIN public.topics t ON t.grade_id = g.id AND t.order_index = v.topic
  JOIN public.lessons l ON l.topic_id = t.id AND l.level = v.level AND l.order_index = 1
  WHERE NOT EXISTS (
    SELECT 1 FROM jsonb_array_elements(COALESCE(l.examples, '[]'::jsonb)) e
    WHERE e->>'id' = v.ex->>'id')
  GROUP BY l.id
)
UPDATE public.lessons l
SET examples = COALESCE(l.examples, '[]'::jsonb) || n.items
FROM n WHERE l.id = n.id;
