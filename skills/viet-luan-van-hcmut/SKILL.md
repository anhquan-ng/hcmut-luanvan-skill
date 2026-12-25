---
name: viet-luan-van-hcmut
description: Viết, biên tập và kiểm tra luận văn thạc sĩ bằng LaTeX tiếng Việt theo mẫu Trường Đại học Bách Khoa, ĐHQG TP.HCM. Dùng khi người dùng muốn dựng khung luận văn, viết hoặc sửa chương, bảng, hình, tài liệu tham khảo, phụ lục, trang bìa, biểu mẫu, đính kèm bài báo, hoặc đóng gói lên Overleaf để nộp.
---

# Viết luận văn thạc sĩ HCMUT

## Bắt đầu
1. Tìm `main.tex` của luận văn. Nếu chưa có, chép thư mục `template/` (nằm cạnh tệp này sau khi cài) ra nơi người dùng chọn.
2. Điền khối "Thông tin luận văn" ở đầu `main.tex`. Hỏi người dùng những gì còn thiếu (MSHV, ngành, mã ngành, cán bộ hướng dẫn, ngày). Không tự đoán.
3. Xác nhận khung dựng được trước khi viết: `scripts/kiem_tra.sh <thư mục luận văn>`.

## Đọc thêm khi cần
- Viết hoặc sửa câu chữ, chọn thuật ngữ: `references/van-phong.md`
- Bố cục, lề, thứ tự trang, việc cần làm trước khi nộp: `references/trinh-bay-va-nop.md`
- Bảng, hình, công thức, trích dẫn: `references/bang-hinh-trich-dan.md`

## Quy trình cho mỗi lần sửa
1. Đọc đoạn cần sửa và các chỗ liên quan (nhãn, bảng, hình, câu dẫn, tóm tắt, kết luận).
2. Sao lưu tệp sắp sửa vào `backups/<ngày>_<mô tả>/`, hoặc commit git.
3. Sửa đúng phạm vi được yêu cầu. Khi bỏ một cột, một chuỗi dữ liệu hay một thuật ngữ, tìm trong toàn bộ luận văn để bỏ hoặc sửa mọi chỗ nhắc tới.
4. Chạy `scripts/kiem_tra.sh`. Yêu cầu: 0 lỗi, 0 Overfull, 0 tham chiếu thiếu.
5. Xuất các trang vừa sửa ra ảnh (`pdftoppm -r 80 -png -f N -l N main.pdf trang`) và xem bằng mắt. Log sạch không có nghĩa là trang đẹp.
6. Nếu dùng Overleaf, chạy `scripts/dong_goi_overleaf.sh` để đóng gói và dựng thử từ zip.
7. Báo lại ngắn gọn: đã sửa gì, ở mục nào, số trang, còn gì cần người dùng quyết định.

## Nguyên tắc
- **Không bịa.** Số liệu lấy từ tệp kết quả, trích dẫn phải có thật, tên hội nghị và DOI phải tra được. Thiếu thì hỏi hoặc để `<...>`.
- **Trung thực với kết quả.** Nêu cả trường hợp phương pháp không tốt hơn. Chênh lệch nhỏ hơn độ chính xác của phép đo tham chiếu thì gọi là "tương đương" và nêu độ chính xác đó. Áp dụng cùng một cách chấm điểm cho mọi phương pháp.
- **Không chèn ghi chú thừa.** Không viết vào luận văn câu giải thích quy ước trình bày hay lý do chỉnh sửa. Điều cần lưu ý thì nói với người dùng.
- **Người viết quyết định.** Nếu yêu cầu có thể gây bất lợi khi phản biện, nói một lần, rõ ràng, rồi làm theo lựa chọn của người dùng, trừ khi điều đó làm sai lệch kết quả.
- **Riêng tư.** Không đưa bản thảo, dữ liệu hay thông tin cá nhân lên dịch vụ ngoài khi chưa được đồng ý.
- **Quy định về AI.** Nhắc học viên xem quy định của Trường và cán bộ hướng dẫn về việc dùng công cụ AI. Học viên chịu trách nhiệm về nội dung và phải hiểu mọi điều mình nộp.
