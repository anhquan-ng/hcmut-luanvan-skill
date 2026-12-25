# Trình bày và nộp

Các giá trị dưới đây lấy từ khung đi kèm, làm theo mẫu năm 2026. **Luôn đối chiếu biểu mẫu mới nhất của Phòng Đào tạo và thông báo của Khoa.**

## Định dạng trong khung
- A4, lề trái 4 cm, phải 2,5 cm, trên 3 cm, dưới 2,5 cm; chữ 12pt, giãn dòng 1,5.
- Đầu trang: tên đề tài. Chân trang: "Luận văn Thạc sĩ" và số trang.
- Phần đầu đánh số La Mã, nội dung đánh số Ả Rập từ Chương 1.
- Mục lục đến cấp 2 (x.y.z). Ý nhỏ hơn dùng `\paragraph`.

## Thứ tự trang
Bìa → trang 1 (lặp lại bìa) → trang cán bộ hướng dẫn và hội đồng (Biểu mẫu 4) → nhiệm vụ luận văn (Biểu mẫu 5) → lời cảm ơn → tóm tắt → Abstract → lời cam đoan → mục lục → danh sách hình → danh sách bảng → từ viết tắt → các chương → danh mục công trình khoa học → tài liệu tham khảo → phụ lục → lý lịch trích ngang.

Có bản scan đã ký thì đặt vào `bieumau/congtrinh.pdf` và `bieumau/nhiemvu.pdf`; khung tự thay trang tương ứng.

## Có bài báo kèm theo
- Thông báo của Khoa có thể yêu cầu đính kèm bìa, mục lục và nội dung bài báo.
- Bài đã đăng: tải bìa kỷ yếu, trang mục lục có tên bài và bản chính thức từ trang nhà xuất bản, đặt vào `papers/`, rồi bỏ chú thích các dòng `\includepdf` trong `PL_B_baibao.tex`.
- Bài mới được chấp nhận: kèm thư chấp nhận và bản thảo cuối, ghi rõ "đã được chấp nhận đăng".
- Kiểm tra DOI, số trang và ISBN bằng Crossref hoặc trang nhà xuất bản.

## Trước khi nộp
- [ ] Không còn `<...>`: `grep -rnE '<[^>]+>' main.tex chapters/`
- [ ] Tên đề tài giống nhau ở bìa, tờ nhiệm vụ, lời cam đoan và đầu trang; bìa có cả tiếng Việt và tiếng Anh
- [ ] Họ tên, MSHV, ngành, mã ngành, các ngày đều đúng
- [ ] `kiem_tra.sh` đạt; đã xem toàn bộ PDF một lượt
- [ ] Số trong lời văn khớp với bảng; tóm tắt và kết luận khớp với Chương 4
- [ ] Mọi hình và bảng đều được nhắc tới trong lời văn
- [ ] Tài liệu tham khảo có thật, đủ thông tin, có DOI hoặc link
- [ ] Đủ số quyển, tệp mềm và hạn nộp theo thông báo của Khoa
