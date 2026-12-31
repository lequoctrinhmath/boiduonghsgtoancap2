-- ============================================================================
-- Seed 019: Viết đầy đủ "Kiến thức trọng tâm" cho 40 bài học lớp 7
-- Nội dung cũ được lưu vào bảng lessons_core_backup
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.lessons_core_backup AS
  SELECT id, core_knowledge FROM public.lessons;
ALTER TABLE public.lessons_core_backup ENABLE ROW LEVEL SECURITY;

UPDATE public.lessons l
SET core_knowledge = v.core
FROM jsonb_to_recordset($kt$[
 {
  "topic": 1,
  "level": 1,
  "core": "1) Định nghĩa: với $a,b\\in\\mathbb{Z}$, $b\\ne0$, ta có $a\\vdots b$ khi có số nguyên $q$ sao cho $a=bq$.\n2) Tính chất:\n• Nếu $a\\vdots m$ và $b\\vdots m$ thì $(a\\pm b)\\vdots m$; nếu $a\\vdots m$ thì $ka\\vdots m$.\n• Nếu $a\\vdots m$ và $m\\vdots n$ thì $a\\vdots n$.\n• Nếu $a\\vdots m$, $a\\vdots n$ và $(m,n)=1$ thì $a\\vdots mn$.\n• Nếu $a\\vdots m$ và $b\\vdots n$ thì $ab\\vdots mn$.\n3) Dấu hiệu chia hết: cho $2,5$ (chữ số tận cùng); cho $4,25$ (hai chữ số tận cùng); cho $8,125$ (ba chữ số tận cùng); cho $3,9$ (tổng các chữ số); cho $11$ (hiệu giữa tổng các chữ số ở hàng lẻ và hàng chẵn).\n4) Số nguyên liên tiếp: tích $2$ số chia hết cho $2$, tích $3$ số chia hết cho $6$, tích $4$ số chia hết cho $24$, tích $n$ số chia hết cho $n!$.\n5) $a^n-b^n$ chia hết cho $a-b$; $a^n+b^n$ chia hết cho $a+b$ khi $n$ lẻ (các số chia khác $0$).\nLưu ý: $(a+b)\\vdots m$ chưa suy ra được $a\\vdots m$ và $b\\vdots m$."
 },
 {
  "topic": 1,
  "level": 2,
  "core": "1) Phép chia có dư: $a=bq+r$ với $0\\le r<|b|$.\n2) Xét số dư: mọi số nguyên $n$ viết được dạng $n=kq+r$ với $r\\in\\{0;1;\\dots;k-1\\}$; thay vào biểu thức rồi xét từng trường hợp.\n3) Số chính phương:\n• Chia cho $3$ hoặc $4$ chỉ dư $0$ hoặc $1$.\n• Chia cho $5$ chỉ dư $0$, $1$ hoặc $4$.\n• Số lẻ bình phương chia $8$ dư $1$.\n4) Số nguyên tố lớn hơn $3$ có dạng $6k\\pm1$.\n5) Để $\\dfrac{A(n)}{B(n)}$ nguyên: tách $A(n)=q(n)\\cdot B(n)+r$ với $r$ là số nguyên, khi đó $B(n)\\in$ Ư$(r)$.\nLưu ý: kể cả ước âm; nếu đã nhân thêm hệ số để khử biến thì phải thử lại."
 },
 {
  "topic": 1,
  "level": 3,
  "core": "1) Định nghĩa: $a\\equiv b\\pmod m$ khi $(a-b)\\vdots m$, tức $a$ và $b$ có cùng số dư khi chia cho $m$.\n2) Tính chất: nếu $a\\equiv b$ và $c\\equiv d\\pmod m$ thì\n$$a\\pm c\\equiv b\\pm d,\\quad ac\\equiv bd,\\quad a^n\\equiv b^n\\pmod m.$$\n3) Chỉ được chia hai vế cho $c$ khi $(c,m)=1$.\n4) Chữ số tận cùng của lũy thừa $a^n$ ($n\\ge1$):\n• $a$ tận cùng $0,1,5,6$: giữ nguyên chữ số tận cùng.\n• $a$ tận cùng $4,9$: lặp theo chu kì $2$.\n• $a$ tận cùng $2,3,7,8$: lặp theo chu kì $4$.\n5) Hai chữ số tận cùng: tìm số dư khi chia cho $100$.\n6) Định lí Fermat nhỏ (mở rộng): nếu $p$ nguyên tố và $(a,p)=1$ thì $a^{p-1}\\equiv1\\pmod p$."
 },
 {
  "topic": 1,
  "level": 4,
  "core": "1) Đưa về dạng tích: $A(x,y)\\cdot B(x,y)=k$ rồi xét các ước của $k$.\n2) Xét số dư hai vế (theo $3,4,5,8,\\dots$) để chỉ ra phương trình vô nghiệm hoặc thu hẹp trường hợp.\n3) Kẹp: nếu $m^2<X<(m+1)^2$ với $m\\in\\mathbb{Z}$ thì $X$ không là số chính phương.\n4) Ước chung: nếu $d$ là ước của $a$ và $b$ thì $d$ là ước của $ma+nb$.\n5) Số chính phương:\n• Chỉ tận cùng bằng $0,1,4,5,6,9$.\n• Chia hết cho số nguyên tố $p$ thì chia hết cho $p^2$.\n• Nếu $ab$ là số chính phương với $a,b\\in\\mathbb{N}$ và $(a,b)=1$ thì $a$, $b$ đều là số chính phương."
 },
 {
  "topic": 2,
  "level": 1,
  "core": "1) Định nghĩa: $x^n$ là tích của $n$ thừa số $x$; $x^1=x$; $x^0=1$ ($x\\ne0$).\n2) Công thức:\n$$x^m\\cdot x^n=x^{m+n};\\quad x^m:x^n=x^{m-n}\\ (x\\ne0,\\ m\\ge n);\\quad (x^m)^n=x^{mn}$$\n$$(xy)^n=x^ny^n;\\qquad \\left(\\dfrac xy\\right)^n=\\dfrac{x^n}{y^n}\\ (y\\ne0)$$\n3) Dấu: $x^{2k}\\ge0$; $(-x)^{2k}=x^{2k}$; $(-x)^{2k+1}=-x^{2k+1}$.\n4) Nếu $x^n=y^n$ ($n\\ge1$): $n$ lẻ thì $x=y$; $n$ chẵn thì $x=\\pm y$.\n5) Nếu $a^m=a^n$ với $a\\ne0,\\ a\\ne\\pm1$ thì $m=n$."
 },
 {
  "topic": 2,
  "level": 2,
  "core": "1) Cùng cơ số: với $a>1$, số mũ lớn hơn thì lũy thừa lớn hơn; với $0<a<1$ thì ngược lại.\n2) Cùng số mũ $n>0$: nếu $a>b>0$ thì $a^n>b^n$.\n3) Đưa về cùng số mũ: $a^{mn}=(a^m)^n$.\n4) Dùng số trung gian (bắc cầu): $A<C$ và $C<B$ thì $A<B$.\n5) Với số âm: xét dấu trước; với hai số âm, số có giá trị tuyệt đối lớn hơn thì nhỏ hơn.\n6) So sánh phân số chứa lũy thừa: nhân thêm cơ số rồi tách phần nguyên, hoặc so sánh phần bù với $1$."
 },
 {
  "topic": 2,
  "level": 3,
  "core": "1) Tổng $S=1+a+a^2+\\dots+a^n$ ($a\\ne1$): tính $aS-S$, được\n$$S=\\dfrac{a^{n+1}-1}{a-1}.$$\n2) Tổng cách bậc $1+a^2+a^4+\\dots$: nhân $S$ với $a^2$ rồi trừ.\n3) Tổng đan dấu $1-a+a^2-\\dots$: tính $aS+S$.\n4) Tổng phân số: $\\dfrac12+\\dfrac1{2^2}+\\dots+\\dfrac1{2^n}=1-\\dfrac1{2^n}$.\n5) Chứng minh chia hết: nhóm $k$ số hạng liên tiếp sao cho mỗi nhóm chứa thừa số cần tìm; kiểm tra số số hạng $n$ có chia hết cho $k$ không.\n6) Chữ số tận cùng của tổng: nhóm theo chu kì."
 },
 {
  "topic": 2,
  "level": 4,
  "core": "1) Xét trường hợp số mũ nhỏ (thường là $0,1,2$) trước.\n2) Xét tính chẵn lẻ của hai vế.\n3) Đồng dư thường dùng:\n• $2^n$ chia $3$ dư $1$ nếu $n$ chẵn, dư $2$ nếu $n$ lẻ.\n• $3^n$ chia $4$ dư $1$ nếu $n$ chẵn, dư $3$ nếu $n$ lẻ.\n• $3^n$ chia $8$ dư $1$ nếu $n$ chẵn, dư $3$ nếu $n$ lẻ.\n4) Đưa về dạng tích, ví dụ $(2^x-1)(2^y-1)=1$ hoặc $(k-a)(k+a)=m$.\n5) Ước dương của $p^n$ ($p$ nguyên tố) chỉ là $1,p,p^2,\\dots,p^n$."
 },
 {
  "topic": 3,
  "level": 1,
  "core": "1) Quy tắc chuyển vế: chuyển một số hạng sang vế kia thì đổi dấu số hạng đó.\n2) Giá trị tuyệt đối: $|A|=A$ nếu $A\\ge0$; $|A|=-A$ nếu $A<0$.\n3) Tính chất: $|A|\\ge0$; $|-A|=|A|$; $|A|\\ge A$.\n4) Các dạng cơ bản:\n• $|A|=m$ ($m\\ge0$) thì $A=\\pm m$; nếu $m<0$ thì vô nghiệm.\n• $|A|=|B|$ thì $A=B$ hoặc $A=-B$.\n• $|A|=B$: cần $B\\ge0$, khi đó $A=\\pm B$.\n• $|A|+|B|=0$ thì $A=B=0$.\n• Với $m>0$: $|A|<m$ khi $-m<A<m$; $|A|>m$ khi $A>m$ hoặc $A<-m$."
 },
 {
  "topic": 3,
  "level": 2,
  "core": "1) Dạng tích: $A\\cdot B=0$ khi $A=0$ hoặc $B=0$.\n2) Đặt thừa số chung khi hai vế có lũy thừa cùng cơ số, không chia cho biểu thức có thể bằng $0$.\n3) Công thức sai phân (các mẫu khác $0$):\n$$\\dfrac{k}{n(n+k)}=\\dfrac1n-\\dfrac1{n+k}$$\n$$\\dfrac{2k}{n(n+k)(n+2k)}=\\dfrac1{n(n+k)}-\\dfrac1{(n+k)(n+2k)}$$\n4) Nếu tử khác $k$: $\\dfrac{m}{n(n+k)}=\\dfrac mk\\left(\\dfrac1n-\\dfrac1{n+k}\\right)$.\n5) Tổng thường gặp: $1+2+\\dots+n=\\dfrac{n(n+1)}2$."
 },
 {
  "topic": 3,
  "level": 3,
  "core": "1) Bất đẳng thức: $|A|+|B|\\ge|A+B|$, dấu bằng khi $AB\\ge0$.\n2) $|A|-|B|\\le|A-B|$, dấu bằng khi $B(A-B)\\ge0$.\n3) Phá nhiều dấu giá trị tuyệt đối:\n• Tìm nghiệm của từng biểu thức trong dấu giá trị tuyệt đối.\n• Chia trục số thành các khoảng, lập bảng xét dấu.\n• Giải trên từng khoảng và đối chiếu điều kiện.\n4) Tính giá trị biểu thức có điều kiện: nhóm để xuất hiện biểu thức đã cho (ví dụ $x+y-2=0$), hoặc rút một biến theo biến kia."
 },
 {
  "topic": 3,
  "level": 4,
  "core": "1) Phương trình phân thức có quy luật: cộng hoặc trừ số thích hợp vào từng phân thức để các tử giống nhau, rồi đặt thừa số chung. Phải chỉ ra thừa số còn lại khác $0$.\n2) $|x-a|+|x-b|\\ge|a-b|$, dấu bằng khi $x$ nằm giữa $a$ và $b$ (kể cả hai đầu).\n3) Tổng $|x-a_1|+|x-a_2|+\\dots+|x-a_n|$ với $a_1<a_2<\\dots<a_n$:\n• $n$ lẻ: nhỏ nhất khi $x$ bằng số đứng giữa.\n• $n$ chẵn: nhỏ nhất khi $x$ nằm giữa hai số đứng giữa.\n4) Khi chứng minh, ghép số đầu với số cuối, số thứ hai với số áp chót, và cứ thế tiếp tục."
 },
 {
  "topic": 4,
  "level": 1,
  "core": "1) Phân tích thành nhân tử là viết đa thức thành tích của các đa thức.\n2) Bảy hằng đẳng thức đáng nhớ:\n$$(a+b)^2=a^2+2ab+b^2;\\quad (a-b)^2=a^2-2ab+b^2$$\n$$a^2-b^2=(a-b)(a+b)$$\n$$(a+b)^3=a^3+3a^2b+3ab^2+b^3;\\quad (a-b)^3=a^3-3a^2b+3ab^2-b^3$$\n$$a^3+b^3=(a+b)(a^2-ab+b^2);\\quad a^3-b^3=(a-b)(a^2+ab+b^2)$$\n3) Mở rộng: $(a+b+c)^2=a^2+b^2+c^2+2(ab+bc+ca)$.\n4) Phương pháp: đặt nhân tử chung, dùng hằng đẳng thức, nhóm hạng tử, hoặc phối hợp."
 },
 {
  "topic": 4,
  "level": 2,
  "core": "1) Tách hạng tử của $ax^2+bx+c$: tìm $p,q$ sao cho $p+q=b$, $pq=ac$ rồi tách $bx=px+qx$.\n2) Nhẩm nghiệm: nếu $P(x_0)=0$ thì $P(x)$ có nhân tử $x-x_0$.\n• Nghiệm nguyên (nếu có) của đa thức hệ số nguyên là ước của hệ số tự do.\n• Tổng các hệ số bằng $0$ thì có nghiệm $x=1$.\n• Tổng hệ số bậc chẵn bằng tổng hệ số bậc lẻ thì có nghiệm $x=-1$.\n3) Thêm bớt để tạo hiệu hai bình phương:\n$$x^4+4a^4=(x^2-2ax+2a^2)(x^2+2ax+2a^2)$$\n4) Đa thức dạng $x^5+x+1$, $x^8+x^4+1$ thường có nhân tử $x^2+x+1$."
 },
 {
  "topic": 4,
  "level": 3,
  "core": "1) Đặt ẩn phụ khi một biểu thức lặp lại, phân tích theo ẩn mới rồi thay lại.\n2) Dạng $(x+a)(x+b)(x+c)(x+d)+m$ với $a+d=b+c$: nhóm $(x+a)(x+d)$ và $(x+b)(x+c)$.\n3) Hằng đẳng thức:\n$$a^3+b^3+c^3-3abc=(a+b+c)(a^2+b^2+c^2-ab-bc-ca)$$\n$$a^2+b^2+c^2-ab-bc-ca=\\dfrac12\\left[(a-b)^2+(b-c)^2+(c-a)^2\\right]$$\n4) Khi $a+b+c=0$: $a^3+b^3+c^3=3abc$ và $a^2+b^2+c^2=-2(ab+bc+ca)$."
 },
 {
  "topic": 4,
  "level": 4,
  "core": "1) Đa thức hoán vị vòng quanh: thay $a\\to b\\to c\\to a$ thì đa thức không đổi. Nếu thay $a=b$ được $0$ thì có nhân tử $(a-b)(b-c)(c-a)$.\n2) Kết quả thường dùng:\n$$a^2(b-c)+b^2(c-a)+c^2(a-b)=-(a-b)(b-c)(c-a)$$\n$$ab(a-b)+bc(b-c)+ca(c-a)=-(a-b)(b-c)(c-a)$$\n$$a(b^2-c^2)+b(c^2-a^2)+c(a^2-b^2)=(a-b)(b-c)(c-a)$$\n$$(a+b+c)^3-a^3-b^3-c^3=3(a+b)(b+c)(c+a)$$\n$$(a+b+c)(ab+bc+ca)-abc=(a+b)(b+c)(c+a)$$\n3) Với $S_n=x^n+\\dfrac1{x^n}$ và $x+\\dfrac1x=s$: $S_{n+1}=sS_n-S_{n-1}$."
 },
 {
  "topic": 5,
  "level": 1,
  "core": "1) Tỉ lệ thức là đẳng thức của hai tỉ số $\\dfrac ab=\\dfrac cd$ (các mẫu khác $0$).\n2) Tính chất: $\\dfrac ab=\\dfrac cd$ thì $ad=bc$.\n3) Từ $ad=bc$ ($a,b,c,d\\ne0$) lập được:\n$$\\dfrac ab=\\dfrac cd,\\quad\\dfrac ac=\\dfrac bd,\\quad\\dfrac db=\\dfrac ca,\\quad\\dfrac dc=\\dfrac ba.$$\n4) Dãy tỉ số bằng nhau:\n$$\\dfrac ab=\\dfrac cd=\\dfrac ef=\\dfrac{a+c+e}{b+d+f}=\\dfrac{a-c+e}{b-d+f}$$ (các mẫu khác $0$).\n5) $x,y,z$ tỉ lệ với $a,b,c$ nghĩa là $\\dfrac xa=\\dfrac yb=\\dfrac zc$."
 },
 {
  "topic": 5,
  "level": 2,
  "core": "1) Đặt $k$: $\\dfrac xa=\\dfrac yb=\\dfrac zc=k$ thì $x=ak$, $y=bk$, $z=ck$. Dùng khi điều kiện chứa tích hoặc bình phương.\n2) Nối tỉ lệ: từ $x:y$ và $y:z$, đưa hai giá trị của $y$ về cùng một số (BCNN).\n3) Từ $mx=ny=pz$: chia cho BCNN$(m,n,p)$ để được dãy tỉ số.\n4) Nếu $\\dfrac ab=\\dfrac cd$ thì (các mẫu khác $0$):\n$$\\dfrac{a\\pm b}{b}=\\dfrac{c\\pm d}{d},\\qquad\\dfrac{a^2}{b^2}=\\dfrac{c^2}{d^2}=\\dfrac{ac}{bd}.$$\nLưu ý: khi $k^2=m>0$ phải lấy cả $k$ dương và $k$ âm (nếu đề không hạn chế)."
 },
 {
  "topic": 5,
  "level": 3,
  "core": "1) Khi cộng các tử và mẫu, luôn xét hai trường hợp: tổng bằng $0$ và tổng khác $0$.\n2) Ví dụ $\\dfrac a{b+c}=\\dfrac b{c+a}=\\dfrac c{a+b}$:\n• Nếu $a+b+c=0$ thì mỗi tỉ số bằng $-1$.\n• Nếu $a+b+c\\ne0$ thì mỗi tỉ số bằng $\\dfrac12$.\n3) Cộng cùng một số (ví dụ $1$ hoặc $2$) vào mỗi tỉ số để các tử bằng nhau.\n4) Ẩn ở mẫu: chọn hai tỉ số ít ẩn nhất để giải trước, sau đó thay vào tỉ số còn lại.\n5) Nhớ đặt điều kiện các mẫu khác $0$ và đối chiếu lại."
 },
 {
  "topic": 5,
  "level": 4,
  "core": "1) Nhân hệ số trước khi cộng trừ:\n$$\\dfrac ab=\\dfrac cd=\\dfrac{ma+nc}{mb+nd}\\quad(mb+nd\\ne0).$$\n2) Chọn hệ số sao cho tổng các tử (hoặc mẫu) triệt tiêu hoặc ra đúng biểu thức cần tìm.\n3) Dạng $\\dfrac{bz-cy}a=\\dfrac{cx-az}b=\\dfrac{ay-bx}c$: nhân lần lượt tử và mẫu với $a,b,c$.\n4) Chuỗi $\\dfrac ab=\\dfrac bc=\\dfrac cd=k$ thì $\\dfrac ad=k^3$.\n5) Điều kiện $b^2=ac$ chính là $\\dfrac ab=\\dfrac bc$ (các mẫu khác $0$)."
 },
 {
  "topic": 6,
  "level": 1,
  "core": "1) $A^2\\ge0$, $|A|\\ge0$ với mọi $A$; dấu bằng khi $A=0$.\n2) Giá trị nhỏ nhất $m$ của $P$: cần chứng minh $P\\ge m$ và chỉ ra giá trị của biến để $P=m$.\n3) Giá trị lớn nhất $M$: cần $P\\le M$ và có giá trị để $P=M$.\n4) Dạng thường gặp:\n• $A^2+m\\ge m$; $\\quad m-A^2\\le m$.\n• $|A|+m\\ge m$; $\\quad m-|A|\\le m$.\n• Tổng nhiều số hạng không âm đạt $0$ khi tất cả cùng bằng $0$.\nLưu ý: phải kiểm tra các dấu bằng xảy ra được đồng thời."
 },
 {
  "topic": 6,
  "level": 2,
  "core": "1) Tách bình phương:\n$$x^2+bx+c=\\left(x+\\dfrac b2\\right)^2+c-\\dfrac{b^2}4$$\n$$ax^2+bx+c=a\\left(x+\\dfrac b{2a}\\right)^2+c-\\dfrac{b^2}{4a}\\quad(a\\ne0)$$\nNếu $a>0$ có giá trị nhỏ nhất; nếu $a<0$ có giá trị lớn nhất.\n2) Phân thức $\\dfrac MA$ với $M>0$:\n• Nếu $A\\ge m>0$ thì $\\dfrac MA\\le\\dfrac Mm$.\n• Nếu $0<A\\le n$ thì $\\dfrac MA\\ge\\dfrac Mn$.\n3) Nếu tử âm thì chiều bất đẳng thức đảo lại.\n4) Tử chứa biến: tách phần nguyên, ví dụ $\\dfrac{2x^2+7}{x^2+2}=2+\\dfrac3{x^2+2}$."
 },
 {
  "topic": 6,
  "level": 3,
  "core": "1) Các bất đẳng thức cơ bản:\n$$a^2+b^2\\ge2ab;\\quad(a+b)^2\\ge4ab;\\quad a^2+b^2\\ge\\dfrac{(a+b)^2}2$$\n$$a^2+b^2+c^2\\ge ab+bc+ca;\\quad(a+b+c)^2\\le3(a^2+b^2+c^2)$$\n2) $|a|+|b|\\ge|a+b|$, dấu bằng khi $ab\\ge0$.\n3) Xét hiệu: để chứng minh $X\\ge Y$, biến đổi $X-Y$ thành tổng các bình phương.\n4) Biến đổi tương đương: mỗi bước phải tương đương; khi nhân hai vế cần biết dấu của thừa số.\n5) Luôn chỉ rõ khi nào xảy ra dấu bằng."
 },
 {
  "topic": 6,
  "level": 4,
  "core": "1) Với $a,b\\ge0$: $a+b\\ge2\\sqrt{ab}$, dấu bằng khi $a=b$.\n2) Với $a,b>0$:\n$$\\dfrac ab+\\dfrac ba\\ge2;\\qquad\\dfrac1a+\\dfrac1b\\ge\\dfrac4{a+b}.$$\n3) Chọn điểm rơi: dự đoán giá trị của biến tại dấu bằng, rồi tách hoặc ghép để các số hạng bằng nhau tại đó.\n4) Có điều kiện tổng $x+y=s$ thì $xy\\le\\dfrac{s^2}4$.\n5) Biến nguyên: $A=c+\\dfrac m{x-n}$ ($m>0$) lớn nhất khi $x-n$ là số nguyên dương nhỏ nhất."
 },
 {
  "topic": 7,
  "level": 1,
  "core": "1) Phương trình $ax+b=0$:\n• $a\\ne0$: nghiệm duy nhất $x=-\\dfrac ba$.\n• $a=0,\\ b\\ne0$: vô nghiệm.\n• $a=0,\\ b=0$: nghiệm đúng với mọi $x$.\n2) $x_0$ là nghiệm của đa thức $P(x)$ khi $P(x_0)=0$.\n3) Đa thức khác đa thức không, bậc $n$, có không quá $n$ nghiệm.\n4) Với $P(x)=ax^2+bx+c$: nếu $a+b+c=0$ thì $x=1$ là nghiệm; nếu $a-b+c=0$ thì $x=-1$ là nghiệm.\n5) Đa thức luôn dương (hoặc luôn âm) thì không có nghiệm."
 },
 {
  "topic": 7,
  "level": 2,
  "core": "1) Đưa về dạng $A\\cdot B=k$ với $A,B$ nguyên, rồi xét mọi cặp ước của $k$, kể cả ước âm.\n2) Dạng $xy+ax+by=c$: biến đổi thành $(x+b)(y+a)=c+ab$.\n3) Dạng $axy+bx+cy=d$ ($a\\ne0$): nhân hai vế với $a$, được $(ax+c)(ay+b)=ad+bc$.\n4) Dạng $\\dfrac1x+\\dfrac1y=\\dfrac1n$: biến đổi thành $(x-n)(y-n)=n^2$ (với $x,y\\ne0$).\n5) Thu hẹp trường hợp bằng tính chẵn lẻ, số dư hoặc điều kiện dương."
 },
 {
  "topic": 7,
  "level": 3,
  "core": "1) Giải và biện luận $A(m)\\cdot x=B(m)$:\n• $A(m)\\ne0$: $x=\\dfrac{B(m)}{A(m)}$.\n• $A(m)=0,\\ B(m)\\ne0$: vô nghiệm.\n• $A(m)=0,\\ B(m)=0$: vô số nghiệm.\n2) Biết $x_0$ là nghiệm: thay $x=x_0$ vào phương trình để tìm $m$.\n3) Hai phương trình tương đương khi có cùng tập nghiệm.\n4) Nghiệm nguyên: rút $x$ theo $m$, tách phần nguyên rồi xét ước.\n5) Nghiệm dương: xét dấu của tử và mẫu."
 },
 {
  "topic": 7,
  "level": 4,
  "core": "1) Tổng bình phương: $A^2+B^2=0$ thì $A=B=0$.\n2) Phương pháp kẹp: nếu $m^2<y^2<(m+1)^2$ ($m\\in\\mathbb{Z}$) thì không có số nguyên $y$.\n3) Phương trình đối xứng: giả sử $x\\le y\\le z$ để chặn biến nhỏ nhất; cuối cùng lấy các hoán vị.\n4) Xét số dư: $x^2+y^2$ chia $4$ không thể dư $3$; $x^2-y^2$ chia $4$ không thể dư $2$.\n5) Đưa về hiệu hai bình phương: $(u-v)(u+v)=k$, chú ý $u-v$ và $u+v$ cùng tính chẵn lẻ."
 },
 {
  "topic": 8,
  "level": 1,
  "core": "1) Góc và cạnh trong tam giác:\n• Tổng ba góc bằng $180^\\circ$; góc ngoài bằng tổng hai góc trong không kề với nó.\n• Mỗi cạnh lớn hơn hiệu và nhỏ hơn tổng hai cạnh còn lại.\n2) Ba trường hợp bằng nhau của tam giác: c.c.c; c.g.c (góc xen giữa); g.c.g (cạnh và hai góc kề).\n3) Tam giác vuông bằng nhau khi có: hai cạnh góc vuông; cạnh góc vuông và góc nhọn kề; cạnh huyền và góc nhọn; cạnh huyền và cạnh góc vuông.\n4) Tam giác cân tại $A$: $AB=AC$, $\\widehat B=\\widehat C=\\dfrac{180^\\circ-\\widehat A}2$.\n• Dấu hiệu: có hai cạnh bằng nhau hoặc hai góc bằng nhau.\n• Đường trung tuyến, đường cao, phân giác, trung trực ứng với đáy trùng nhau.\n5) Tam giác đều: ba cạnh bằng nhau, ba góc bằng $60^\\circ$.\n• Dấu hiệu: ba cạnh bằng nhau; ba góc bằng nhau; hoặc tam giác cân có một góc $60^\\circ$.\n6) Tam giác vuông cân: hai góc nhọn bằng $45^\\circ$."
 },
 {
  "topic": 8,
  "level": 2,
  "core": "1) Gấp đôi trung tuyến: với $M$ là trung điểm $BC$, lấy $D$ trên tia đối của $MA$ sao cho $MD=MA$. Khi đó $\\triangle ABM=\\triangle DCM$, $CD=AB$, $CD\\parallel AB$.\n2) Hệ quả: $AM<\\dfrac{AB+AC}2$.\n3) Tam giác vuông: trung tuyến ứng với cạnh huyền bằng nửa cạnh huyền. Ngược lại, trung tuyến bằng nửa cạnh tương ứng thì tam giác vuông.\n4) Đường trung trực: điểm thuộc trung trực của đoạn thẳng cách đều hai đầu đoạn thẳng, và ngược lại.\n5) Đường phụ tạo tam giác cân: trên cạnh dài lấy đoạn bằng cạnh ngắn; hoặc kéo dài một cạnh thêm đoạn bằng cạnh kia.\n6) Đối diện với góc lớn hơn là cạnh lớn hơn và ngược lại."
 },
 {
  "topic": 8,
  "level": 3,
  "core": "1) Tam giác vuông có góc $30^\\circ$: cạnh đối diện góc $30^\\circ$ bằng nửa cạnh huyền. Ngược lại, cạnh góc vuông bằng nửa cạnh huyền thì góc đối diện bằng $30^\\circ$.\n2) Tam giác nửa đều có ba góc $30^\\circ,60^\\circ,90^\\circ$.\n3) Tam giác vuông cân: hai cạnh góc vuông bằng nhau, hai góc nhọn $45^\\circ$.\n4) Định lí Pythagore (mở rộng): tam giác vuông tại $A$ có $BC^2=AB^2+AC^2$. Suy ra:\n• Vuông cân cạnh $a$: cạnh huyền $a\\sqrt2$.\n• Đều cạnh $a$: đường cao $\\dfrac{a\\sqrt3}2$.\n5) Gặp góc $30^\\circ,45^\\circ,60^\\circ$: kẻ đường cao để tạo tam giác vuông đặc biệt, hoặc dựng tam giác đều."
 },
 {
  "topic": 8,
  "level": 4,
  "core": "1) Dựng tam giác đều phụ khi có góc $20^\\circ,40^\\circ,80^\\circ,100^\\circ$ hoặc $60^\\circ$ cùng các đoạn thẳng bằng nhau.\n2) Hai tam giác đều $ABD$, $ACE$ dựng ra ngoài $\\triangle ABC$ (góc $A<120^\\circ$): $DC=BE$ và góc giữa $DC$, $BE$ bằng $60^\\circ$.\n3) Hai tam giác vuông cân tại $A$ dựng ra ngoài: $DC=BE$ và $DC\\perp BE$.\n4) Phép quay (nhìn bằng hình): quay quanh $A$ một góc $60^\\circ$ biến đoạn $AB$ thành đoạn bằng nó, giúp tìm cặp tam giác bằng nhau theo c.g.c.\n5) Lấy điểm đối xứng qua tia phân giác hoặc đường trung trực để chuyển các đoạn thẳng về cùng một tam giác."
 },
 {
  "topic": 9,
  "level": 1,
  "core": "1) Ba đường trung tuyến đồng quy tại trọng tâm $G$: $AG=\\dfrac23AM$, $GM=\\dfrac13AM$.\n2) Ba đường phân giác đồng quy tại điểm $I$ cách đều ba cạnh.\n3) Ba đường trung trực đồng quy tại điểm $O$ cách đều ba đỉnh. Tam giác vuông có $O$ là trung điểm cạnh huyền.\n4) Ba đường cao đồng quy tại trực tâm $H$: tam giác nhọn có $H$ nằm trong; tam giác vuông có $H$ là đỉnh góc vuông; tam giác tù có $H$ nằm ngoài.\n5) Tam giác cân: $G,H,I,O$ cùng nằm trên trung tuyến ứng với đáy. Tam giác đều: bốn điểm trùng nhau."
 },
 {
  "topic": 9,
  "level": 2,
  "core": "1) Chứng minh song song:\n• Cặp góc so le trong hoặc đồng vị bằng nhau, hay trong cùng phía bù nhau.\n• Cùng vuông góc hoặc cùng song song với một đường thẳng.\n2) Chứng minh vuông góc:\n• Tạo góc $90^\\circ$, hoặc hai góc kề bù bằng nhau.\n• Đường thẳng vuông góc với một trong hai đường song song thì vuông góc với đường kia.\n• Chỉ ra đường cao thứ ba qua trực tâm.\n3) Công thức góc:\n• Tam giác nhọn, trực tâm $H$: $\\widehat{BHC}=180^\\circ-\\widehat A$.\n• Giao điểm $I$ hai phân giác: $\\widehat{BIC}=90^\\circ+\\dfrac{\\widehat A}2$.\n• Góc giữa đường cao và phân giác cùng kẻ từ $A$: $\\dfrac{|\\widehat B-\\widehat C|}2$."
 },
 {
  "topic": 9,
  "level": 3,
  "core": "1) Chứng minh $A,B,C$ thẳng hàng:\n• $\\widehat{ABC}=180^\\circ$.\n• $AB$ và $BC$ cùng song song với một đường thẳng (tiên đề Euclid).\n• $AB$ và $BC$ cùng vuông góc với một đường thẳng.\n• Hai tia $BA$, $BC$ là hai tia đối nhau; hoặc $A,B,C$ cùng thuộc một đường trung trực hay một tia phân giác.\n2) Chứng minh ba đường đồng quy:\n• Gọi giao điểm của hai đường, chứng minh đường thứ ba đi qua điểm đó.\n• Nhận ra chúng là ba trung tuyến, phân giác, trung trực hoặc đường cao của một tam giác.\n• Chứng minh cùng đi qua một điểm đặc biệt (ví dụ trung điểm chung)."
 },
 {
  "topic": 9,
  "level": 4,
  "core": "1) Quan hệ cạnh và góc: đối diện góc lớn hơn là cạnh lớn hơn.\n2) Đường vuông góc ngắn hơn mọi đường xiên kẻ từ cùng một điểm.\n3) Bất đẳng thức tam giác: $|AB-AC|\\le BC\\le AB+AC$ (dấu bằng khi ba điểm thẳng hàng).\n4) Điểm $O$ nằm trong $\\triangle ABC$: $OB+OC<AB+AC$ và\n$$\\dfrac{AB+BC+CA}2<OA+OB+OC<AB+BC+CA.$$\n5) Trung tuyến: $AM<\\dfrac{AB+AC}2$.\n6) Đường đi ngắn nhất: với $A,B$ cùng phía đường thẳng $d$, lấy $A'$ đối xứng $A$ qua $d$, khi đó $MA+MB\\ge A'B$ ($M\\in d$)."
 },
 {
  "topic": 10,
  "level": 1,
  "core": "1) Quy tắc cộng: công việc chia thành các trường hợp không trùng nhau thì cộng số cách.\n2) Quy tắc nhân: công việc gồm nhiều bước liên tiếp thì nhân số cách.\n3) Đếm dãy số cách đều: số số hạng $=$ (số cuối $-$ số đầu) $:$ khoảng cách $+1$.\n4) Số cách chọn $2$ từ $n$ phần tử: $\\dfrac{n(n-1)}2$ (số đoạn thẳng, số cái bắt tay).\n5) Số cách xếp thứ tự $n$ phần tử khác nhau: $n!=1\\cdot2\\cdots n$.\n6) Đếm phần bù: số cần tìm $=$ tổng số $-$ số trường hợp không thỏa mãn.\n7) Xác suất khi các kết quả đồng khả năng: số kết quả thuận lợi chia cho tổng số kết quả."
 },
 {
  "topic": 10,
  "level": 2,
  "core": "1) Nguyên lí Dirichlet: xếp $n+1$ vật vào $n$ hộp thì có hộp chứa ít nhất $2$ vật.\n2) Tổng quát: xếp $N$ vật vào $k$ hộp thì có hộp chứa ít nhất $\\left\\lceil\\dfrac Nk\\right\\rceil$ vật (số nguyên nhỏ nhất không bé hơn $\\dfrac Nk$).\n3) Cách chọn \"hộp\": số dư khi chia; các cặp số có tổng hoặc hiệu đặc biệt; các phần nhỏ của một hình.\n4) Bài \"cần ít nhất bao nhiêu\": xét trường hợp xấu nhất chưa thỏa mãn rồi cộng thêm $1$, đồng thời chỉ ra ví dụ cho thấy không thể ít hơn."
 },
 {
  "topic": 10,
  "level": 3,
  "core": "1) Suy luận đúng sai: giả sử một câu đúng (hoặc sai), suy ra các câu còn lại, loại trường hợp mâu thuẫn.\n2) Lập bảng để loại trừ khi có nhiều người và nhiều tính chất.\n3) Phản chứng: giả sử kết luận sai rồi dẫn đến điều vô lí.\n4) Nguyên lí cực hạn: xét phần tử lớn nhất, nhỏ nhất hoặc \"cực đoan\" nhất.\n5) Bổ đề bắt tay: số người bắt tay một số lẻ lần luôn là số chẵn."
 },
 {
  "topic": 10,
  "level": 4,
  "core": "1) Bất biến là đại lượng không đổi sau mỗi thao tác; đơn biến là đại lượng chỉ tăng hoặc chỉ giảm.\n2) $a+b$ và $a-b$ luôn cùng tính chẵn lẻ.\n3) Bất biến thường gặp: tính chẵn lẻ của tổng; số dư của tổng khi chia cho $m$; tích $\\prod(x+1)$ khi thay $a,b$ bằng $ab+a+b$.\n4) Cách làm: tính đại lượng ở trạng thái đầu và cuối; nếu khác nhau thì không thể thực hiện được.\n5) Tô màu: tô bàn cờ xen kẽ (hoặc theo cột, theo nhiều màu), đếm số ô mỗi màu mà một quân phủ được."
 }
]$kt$::jsonb)
       AS v(topic int, level int, core text),
     public.topics t, public.grades g
WHERE g.level = 7 AND t.grade_id = g.id AND t.order_index = v.topic
  AND l.topic_id = t.id AND l.level = v.level AND l.order_index = 1;
