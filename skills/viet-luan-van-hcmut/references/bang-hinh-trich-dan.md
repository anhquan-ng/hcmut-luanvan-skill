# Bảng, hình, công thức, trích dẫn

## Bảng
- `\bangso{lrrr}` ... `\hetbangso` tạo bảng rộng đúng khổ chữ; `\ghichubang{...}` là ghi chú dưới bảng. Dùng `booktabs`, không kẻ dọc.
- Chú thích nằm trên bảng. Đơn vị ghi ở tiêu đề cột. Số thập phân dùng dấu phẩy và cùng số chữ số trong một cột.
- In đậm giá trị tốt nhất, gạch chân giá trị tốt thứ hai. Giá trị bằng nhau thì đánh dấu như nhau.
- Bỏ cột mà lời văn không dùng tới. Khi bỏ, sửa cả câu nhắc tới cột đó.

## Hình
- Biểu đồ và sơ đồ xuất PDF vector; ảnh và bản đồ dùng JPG hoặc PNG đủ nét khi in.
- Chữ trong hình bằng tiếng Việt, cỡ gần bằng chú thích, cùng thuật ngữ với lời văn.
- Sơ đồ: ít màu, màu nhạt, chia khối rõ, mũi tên có ý nghĩa. Tránh bóng đổ, biểu tượng trang trí và chữ quá nhiều.
- Biểu đồ phải vẽ bằng script từ tệp kết quả, lưu script để vẽ lại được.
- Ảnh nền hoặc hình lấy từ nơi khác phải ghi nguồn trong chú thích.

## Công thức
- Giải thích mọi ký hiệu ngay sau lần xuất hiện đầu tiên. Một ký hiệu chỉ mang một nghĩa.
- Chứng minh dài đưa xuống phụ lục và dẫn bằng `\ref`.

## Trích dẫn
- Kiểu `ieeetr` không in trường `doi`, nên ghi `note = {\doi{10.xxxx/...}}`. Không có DOI thì ghi `note = {\url{...}}`.
- Tra lại tác giả, tên, nơi đăng, năm và trang trên Crossref hoặc trang nhà xuất bản. Không ghi tài liệu chưa kiểm tra được.
- Trích dẫn đặt ngay tại nhận định mà nó chứng minh.
