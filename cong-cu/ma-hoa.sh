#!/usr/bin/env bash
# Mã hoá file trước khi đưa lên repo public. Chạy trong Git Bash (Windows) hoặc terminal.
# Dùng: RENDER_KEY='mat-khau' ./cong-cu/ma-hoa.sh duong/dan/canh.blend canh/canh.blend.enc
# Trong Blender nhớ: File > External Data > Pack Resources rồi lưu (gói texture vào .blend).
set -euo pipefail
: "${RENDER_KEY:?Dat bien RENDER_KEY truoc}"
openssl enc -aes-256-cbc -pbkdf2 -iter 200000 -salt -pass env:RENDER_KEY -in "$1" -out "$2"
echo "Da ma hoa: $2 ($(du -h "$2" | cut -f1)). File > 95MB: dung git lfs hoac chia nho canh."
