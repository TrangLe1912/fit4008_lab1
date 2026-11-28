# Checklist Lab01

## Mỗi thành viên

- [ ] Đã dùng Git clone repo Lab01 được cấp cho nhóm; `git remote -v` trỏ đúng repo trong Organization của lớp
- [ ] Dùng đúng máy Windows x64 đã ENVIRONMENT READY ở Lab00
- [ ] `00_create_database.sql` → `EventPassDB_Core`, `FULL`, `ONLINE`
- [ ] `01` → `02` chạy không lỗi; `SessionSeats` = 5960
- [ ] `99_verify.sql` → **22/22 mục PASS**
- [ ] `s01_1_setup_sandbox.sql` chạy với đúng mã nhóm

## Cả nhóm

- [ ] Phiếu sự cố: chốt dự đoán **trước** khi chạy `s01_1`
- [ ] Nhiệm vụ A: ghi dự đoán trước khi chạy `s01_2`, trả lời đủ câu hỏi của ba bảng kết quả
- [ ] Nhiệm vụ B: 8 câu có truy vấn và kết luận
- [ ] Nhiệm vụ C: Operator và Verifier ra cùng kết quả; `s01_3_self_check.sql`: K1 = PASS, K2 = SAFE_COMMIT_OK hoặc BASELINE, K3 = PASS
- [ ] Nhiệm vụ D: bảng 4 loại ràng buộc + kết luận
- [ ] Nhiệm vụ E: safety card đủ 6 mục
- [ ] `SELECT @@TRANCOUNT;` = 0 trên mọi cửa sổ trước khi đóng VS Code
- [ ] Thư mục `Gxx_lab01/` ở gốc repo đủ 6 file chính và minh chứng liên quan, không có dữ liệu thật hay thông tin kết nối riêng
- [ ] Đã `git add`, `git commit` và `git push origin main` thành công
- [ ] Đã mở repo của nhóm trên GitHub, chọn `main` và kiểm tra đủ nội dung bài nộp, ảnh và liên kết
- [ ] Commit mới nhất trên GitHub khớp `git log -1 --oneline` của bản đã nộp

Trạng thái: **HOÀN THÀNH** / **CẦN HỖ TRỢ** (ghi rõ bước và thông báo lỗi).
