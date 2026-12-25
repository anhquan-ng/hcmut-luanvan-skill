#!/usr/bin/env bash
# Dựng luận văn và kiểm tra log. Cách dùng: kiem_tra.sh [thư mục luận văn]
cd "${1:-.}" || exit 1
[ -f main.tex ] || { echo "Không thấy main.tex trong $PWD"; exit 1; }
latexmk -pdf -interaction=nonstopmode main.tex >/dev/null 2>&1; rc=$?
echo "Mã thoát latexmk: $rc"
loi=$(grep -nE '^!|Overfull|undefined|multiply defined' main.log)
if [ -n "$loi" ]; then echo "$loi"; else echo "Log sạch"; fi
pdfinfo main.pdf 2>/dev/null | grep Pages
cho=$(grep -rnE '<[^<>$]+>' main.tex chapters/*.tex | grep -vE '^[^:]+:[0-9]+:[[:space:]]*%' | wc -l)
echo "Số dòng còn chỗ trống <...>: $cho"
[ "$rc" -eq 0 ] && [ -z "$loi" ]
