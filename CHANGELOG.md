# Changelog

## Cập nhật 01/12/2026 – Làm mới sandbox và mã hóa tiếng Việt

- Sửa hướng dẫn làm mới dữ liệu: bước 01 chỉ xóa/tạo lại 14 bảng nguồn, giữ lại hai bảng `s01_*`; chạy lại `s01_1_setup_sandbox.sql` nếu đã có sandbox.
- Bổ sung cách chạy file UTF-8 bằng `sqlcmd -f 65001`, cấu hình code page console và tên named instance trên Windows.

## 1.1 – Mỗi sinh viên một repo (28/11/2026)

- Nhận repo cá nhân trong Organization, bắt buộc clone bằng Git và nộp bằng commit/push lên `main`.
- Đổi thư mục bài nộp thành `MSSV_lab01/`; mỗi người tự thực hiện Phần 0 và A–E, ghi nhận diện và minh chứng tự chạy.
- Giữ nhóm 3 người để thảo luận/kiểm tra chéo; `GroupCode` chỉ là nhãn sandbox cục bộ, không phải mã người nộp.
- Đồng bộ README, hướng dẫn, nhật ký, các mẫu bài làm, checklist và tiêu chí chấm cá nhân; giữ tổng điểm 10.
- Giữ nguyên logic SQL và dữ liệu EventPassDB đã kiểm thử.

## 1.0 – Lab01 trên GitHub

- Lab01 nối tiếp Lab00: dựng `EventPassDB_Core` trên SQL Server 2022 của máy thực hành (localhost), không dùng server nhóm.
- Bộ script `database/` 00 → 01 → 02 → 99 lấy từ EventPassDB Teaching Edition; thêm dòng `USE EventPassDB_Core` để chạy đúng CSDL trong VS Code. Script 00 chỉ tạo CSDL Core (Benchmark để dành Buổi 4).
- Tách sự cố thành ba script: tạo sandbox (Nhịp 2), tái hiện sự cố (Nhiệm vụ A), tự kiểm tra an toàn. Mã nhóm chỉ sửa một lần.
- Mẫu bài nộp cho Nhiệm vụ A–E, nhật ký lab, checklist và tiêu chí đánh giá.
