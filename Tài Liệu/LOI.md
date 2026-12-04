# LỖI

## 2026-12-04
- **Lỗi:** container Claude không tải được Blender (proxy chặn download.blender.org).
  **Bước:** kiểm tra URL tải Blender. **Đã thử:** curl HEAD. **Trạng thái:** bỏ qua — chạy thử trực tiếp trên GitHub Actions thay vì container.
- **Lỗi:** container Claude không tải được artifact (proxy chặn blob.core.windows.net). **Trạng thái:** MINH kiểm giải mã trên máy mình.
- **Lỗi:** một lệnh bash gộp nhiều heredoc bị chặn bởi kiểm tra an toàn (không có lệnh xoá). **Đã thử:** viết lại từng file bằng Write. **Trạng thái:** đã xử lý.
