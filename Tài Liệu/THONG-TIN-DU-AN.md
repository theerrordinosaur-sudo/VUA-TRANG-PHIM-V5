# VUA-TRANG-PHIM-V5 — Blender cloud render

## Mục tiêu
Giảm tải máy chính của MINH: đẩy render Cycles và dựng cảnh Blender lên cloud **miễn phí**, chạy song song nhiều máy, giữ **bí mật** file dự án.

## Công nghệ
- GitHub Actions (repo PUBLIC → phút chạy không giới hạn), runner `ubuntu-latest` (4 CPU, 16GB RAM).
- Blender Linux x64 (mặc định 4.2.5 LTS), chạy nền `blender -b`, Cycles CPU.
- Mã hoá AES-256-CBC + PBKDF2 (200.000 vòng) bằng `openssl`, mật khẩu ở secret `RENDER_KEY`.

## Cấu trúc
- `.github/workflows/render-cycles.yml` — workflow: chia việc → chạy song song (≤20 máy) → gom kết quả.
- `cong-cu/cai-dat-cycles.py` — ép Cycles CPU, ghi đè samples.
- `cong-cu/ma-hoa.sh`, `cong-cu/giai-ma-ket-qua.sh`, `cong-cu/gui-render.sh` — công cụ trên máy MINH.
- `canh/` — chỉ chứa file `.enc` đã mã hoá.
- `.claude/skills/blender-cloud-render/SKILL.md` — skill để các phiên Claude khác dùng.

## Tài khoản / dịch vụ
- GitHub: `theerrordinosaur-sudo/vua-trang-phim-v5`. Secret cần đặt: `RENDER_KEY`.

## Liên quan
- Phiên đang làm việc: "Video: Tạo Nhóm PORTER, Wi-Fi Aware, Lùng Cúng" (chạy trên máy MINH) — có thể dùng skill này để render cảnh.
