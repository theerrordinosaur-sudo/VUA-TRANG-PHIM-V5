#!/usr/bin/env bash
# Gửi lệnh render lên GitHub Actions bằng gh CLI.
# Dùng: ./cong-cu/gui-render.sh canh/nhom.blend.enc FRAME_DAU FRAME_CUOI SO_MAY [samples] [script_enc]
# Vd:   ./cong-cu/gui-render.sh canh/nhom.blend.enc 1 240 20 128
set -euo pipefail
gh workflow run render-cycles.yml -R theerrordinosaur-sudo/vua-trang-phim-v5 \
  -f file_enc="$1" -f frame_start="${2:-1}" -f frame_end="${3:-1}" -f so_may="${4:-10}" \
  -f samples="${5:-}" -f script_enc="${6:-}" -f che_do=render
echo "Da gui. Xem: https://github.com/theerrordinosaur-sudo/vua-trang-phim-v5/actions"
