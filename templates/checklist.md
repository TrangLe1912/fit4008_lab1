# Checklist Lab01 — Cá nhân

## Nhận diện và nhận bài

- [ ] Đã điền họ tên, MSSV, lớp, GitHub username và link repo cá nhân trong hồ sơ
- [ ] Đã dùng Git clone repo được cấp cho chính mình; `git remote -v` trỏ đúng repo trong Organization
- [ ] `GroupCode` đúng mã nhóm thảo luận; không dùng nó thay MSSV hoặc tên thư mục bài nộp
- [ ] Thư mục bài nộp là `MSSV_lab01/` ở gốc repo, đã thay `MSSV` bằng mã sinh viên của mình

## Thực hành của tôi

- [ ] Dùng đúng máy Windows x64 đã ENVIRONMENT READY ở Lab00
- [ ] `00_create_database.sql` → `EventPassDB_Core`, `FULL`, `ONLINE`
- [ ] `01` → `02` chạy không lỗi; `SessionSeats` = 5960
- [ ] `99_verify.sql` → **22/22 mục PASS**, ghi kết quả tự chạy vào nhật ký
- [ ] Tự chạy `s01_1_setup_sandbox.sql` trên máy mình với đúng mã nhóm
- [ ] Phiếu sự cố: tự ghi dự đoán và lý do trước thảo luận, sau đó ghi kết luận nhóm; hoàn tất trước khi chạy `s01_1`
- [ ] A: tự dự đoán → thảo luận nhóm → tự chạy `s01_2` → đối chiếu; giữ dự đoán ban đầu và tự giải thích ba bảng kết quả
- [ ] B: tự chạy 8 truy vấn, ghi kết quả và kết luận
- [ ] C: tự hoàn thiện/chạy DML, lưu số dòng và lý do COMMIT/ROLLBACK
- [ ] Self-check trên máy tôi: K1 = PASS, K2 = SAFE_COMMIT_OK hoặc BASELINE có lý do, K3 = PASS
- [ ] D: tự tra metadata, hoàn thành bảng 4 loại ràng buộc và kết luận
- [ ] E: safety card đủ 6 mục; ghi phần đóng góp và diễn giải cá nhân
- [ ] Nhật ký và minh chứng từ lần chạy của tôi; nếu chưa chạy thì ghi `UNVERIFIED`
- [ ] Ghi người kiểm tra chéo và nhận xét nếu có; chưa đối chiếu thì ghi rõ
- [ ] `SELECT @@TRANCOUNT;` = 0 trên mọi cửa sổ trước khi đóng VS Code

## Nộp bằng Git

- [ ] `MSSV_lab01/` đủ 6 file chính và minh chứng liên quan, không có dữ liệu nghiệp vụ thật hay thông tin kết nối riêng
- [ ] Đã `git add`, `git commit` và `git push origin main` thành công
- [ ] Đã mở repo **cá nhân** trên GitHub, chọn `main`, kiểm tra nội dung, ảnh và liên kết
- [ ] Commit mới nhất trên GitHub khớp `git log -1 --oneline` của bản đã nộp

Trạng thái: **HOÀN THÀNH** / **CẦN HỖ TRỢ** (ghi rõ bước và thông báo lỗi).
