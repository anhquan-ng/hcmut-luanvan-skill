#!/usr/bin/env bash
# Đóng gói mã nguồn lên Overleaf và dựng thử từ zip.
# Cách dùng: dong_goi_overleaf.sh [thư mục luận văn] [tên zip]
set -e
cd "${1:-.}"; ten="${2:-LuanVan_overleaf.zip}"
[ -f main.tex ] || { echo "Không thấy main.tex"; exit 1; }
[ -f main.pdf ] || { echo "Chưa có main.pdf, chạy kiem_tra.sh trước"; exit 1; }
goc=$PWD; tam=$(mktemp -d); trap 'rm -rf "$tam"' EXIT
ds=(main.tex refs.bib chapters figures)
for f in latexmkrc bieumau papers; do [ -e "$f" ] && ds+=("$f"); done
zip -qr "$tam/moi.zip" "${ds[@]}"
mkdir "$tam/thu"; unzip -q "$tam/moi.zip" -d "$tam/thu"
(cd "$tam/thu" && latexmk -pdf -interaction=nonstopmode main.tex >/dev/null 2>&1) || { echo "Bản trong zip KHÔNG dựng được"; exit 1; }
pdftotext "$tam/thu/main.pdf" "$tam/a.txt"; pdftotext "$goc/main.pdf" "$tam/b.txt"
if cmp -s "$tam/a.txt" "$tam/b.txt"; then echo "Trùng nội dung với main.pdf"; else echo "KHÁC nội dung main.pdf, hãy dựng lại main.pdf"; exit 1; fi
mv "$tam/moi.zip" "$goc/$ten"
kt=$(stat -c %s "$goc/$ten"); echo "$ten: $((kt/1000000)) MB"
[ "$kt" -lt 50000000 ] || echo "Cảnh báo: zip từ 50 MB trở lên, Overleaf có thể từ chối; hãy nén bớt hình"
