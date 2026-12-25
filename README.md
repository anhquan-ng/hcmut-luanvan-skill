# Skill viết luận văn thạc sĩ HCMUT

Bộ hướng dẫn cho Claude Code và khung LaTeX tiếng Việt để viết luận văn thạc sĩ theo mẫu Trường Đại học Bách Khoa, ĐHQG TP.HCM. Đây là tài liệu cá nhân, không phải mẫu chính thức của Trường. Hãy đối chiếu biểu mẫu mới nhất của Phòng Đào tạo.

## Có gì trong kho
- `skills/viet-luan-van-hcmut/`: skill gồm quy trình, văn phong, bảng hình, việc cần làm trước khi nộp
- `template/`: khung LaTeX đủ bìa, biểu mẫu, 5 chương, phụ lục, lý lịch
- `scripts/kiem_tra.sh`: dựng PDF và kiểm tra lỗi
- `scripts/dong_goi_overleaf.sh`: đóng gói zip và dựng thử từ zip

## Cài đặt
Cần Claude Code, TeX Live (có `latexmk`, `vntex`), `poppler-utils` và `zip`. Trên Ubuntu:

```bash
sudo apt install texlive-full latexmk poppler-utils zip unzip
```

Tải kho về, rồi chép skill, khung và script vào Claude Code:

```bash
cd hcmut-luanvan-skill
mkdir -p ~/.claude/skills
cp -r skills/viet-luan-van-hcmut ~/.claude/skills/
cp -r template scripts ~/.claude/skills/viet-luan-van-hcmut/
```

## Sử dụng
1. Chép khung ra thư mục mới: `cp -r template ~/luanvan`
2. Mở `~/luanvan/main.tex`, sửa khối "Thông tin luận văn" ở đầu tệp.
3. Mở Claude Code trong `~/luanvan` và gõ `/viet-luan-van-hcmut`, hoặc yêu cầu trực tiếp, ví dụ:
   - "Viết mục công trình liên quan từ các bài trong refs.bib"
   - "Bỏ cột ngày ghi ở Bảng 4.2 và sửa các câu liên quan"
   - "Kiểm tra luận văn trước khi nộp"

Không dùng Claude Code vẫn dùng được `template/` trên Overleaf (trình biên dịch pdfLaTeX).

Chỗ cần điền trong khung có dạng `<...>`.
