#!/usr/bin/env bash
# Giải mã kết quả tải từ GitHub Actions (artifact KET-QUA-ma-hoa, đã giải nén zip).
# Dùng: RENDER_KEY='mat-khau' ./cong-cu/giai-ma-ket-qua.sh thu-muc-chua-tar-enc thu-muc-ra
set -euo pipefail
: "${RENDER_KEY:?Dat bien RENDER_KEY truoc}"
mkdir -p "$2"
for f in "$1"/*.tar.enc; do
  openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass env:RENDER_KEY -in "$f" | tar -xf - -C "$2"
  echo "OK: $f"
done
ls "$2" | head
