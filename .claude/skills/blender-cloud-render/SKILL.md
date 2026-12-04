---
name: blender-cloud-render
description: Đẩy việc Blender nặng (render Cycles, dựng cảnh bằng script Python) lên GitHub Actions miễn phí, chạy song song tới 20 máy, file vào/ra đều mã hoá. Dùng khi MINH muốn "render trên cloud", "giảm tải máy chính", "mở nhiều Blender cùng lúc", "render song song".
---

# Blender cloud render (GitHub Actions, miễn phí, mã hoá)

Repo: `theerrordinosaur-sudo/vua-trang-phim-v5` (PUBLIC → mọi file phải mã hoá).
Workflow: `.github/workflows/render-cycles.yml`. Mật khẩu: secret `RENDER_KEY` (chỉ MINH giữ).

## Quy trình (chạy trên máy MINH, Git Bash)
1. Trong Blender: `File > External Data > Pack Resources`, lưu file. Chỉnh sẵn độ phân giải, camera, khung hình.
2. Mã hoá: `RENDER_KEY='...' ./cong-cu/ma-hoa.sh "G:/.../canh.blend" canh/canh.blend.enc`
   - Script dựng cảnh (tuỳ chọn) cũng mã hoá: `... ma-hoa.sh dung.py canh/dung.py.enc`
3. `git add canh/*.enc && git commit && git push` lên `main`.
   - KHÔNG BAO GIỜ commit `.blend`/`.py` chưa mã hoá (đã chặn trong `.gitignore`, nhưng vẫn kiểm `git status`).
4. Gửi việc: `./cong-cu/gui-render.sh canh/canh.blend.enc 1 240 20 128`
   (hoặc tab Actions → "Blender cloud" → Run workflow).
5. Tải artifact `KET-QUA-ma-hoa` (zip), giải nén, rồi:
   `RENDER_KEY='...' ./cong-cu/giai-ma-ket-qua.sh thu-muc-zip ra/`

## Chế độ
- `render`: chia [frame_start..frame_end] thành `so_may` phần, mỗi máy render một đoạn PNG.
- `dung-canh`: chạy `script_enc` trên file rồi lưu `canh-moi.blend` (dùng cho việc dựng cảnh nặng).
- `file_enc=TEST`: render khối lập phương mặc định để kiểm tra hệ thống.

## Giới hạn cần nhớ
- Chỉ CPU (4 nhân, 16GB RAM/máy), không GPU → giảm samples, bật denoise.
- Mỗi máy tối đa ~6 giờ; tối đa 20 máy song song.
- File .enc > 100MB: phải dùng Git LFS (free 1GB) hoặc tách cảnh.
- Tên file và log là công khai: đừng đặt tên file lộ nội dung bí mật.
- Artifact giữ 3–7 ngày rồi tự xoá.
