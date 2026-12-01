[← Trang bắt đầu](../README.md)

# Phần X. Xử lý lỗi thường gặp

Lỗi kết nối, dịch vụ SQL Server, chứng chỉ, đăng nhập: xem [xử lý lỗi của Lab00](https://github.com/TrangLe1912/fit4008_lab0_set_up/blob/main/docs/10-troubleshooting.md). Bảng dưới chỉ gồm lỗi riêng của Lab01.

## 27. Lỗi khi dựng EventPassDB

| Hiện tượng | Nguyên nhân có thể | Cách xử lý |
| --- | --- | --- |
| `CREATE DATABASE permission denied` (262) | Tài khoản Windows chưa là quản trị SQL Server | Lab00, bước **Add Current User** khi cài. Báo CẦN HỖ TRỢ; không tự cài lại |
| `Hãy chọn CSDL đích…` | Chạy 01/02 khi chưa có `EventPassDB_Core` | Chạy `00_create_database.sql` trước |
| `Cannot open database "EventPassDB_Core"` (911/4060) | Chưa chạy 00, hoặc gõ sai tên | Chạy lại `00_create_database.sql` |
| `CSDL đã có dữ liệu. Chạy lại 01…` | Chạy 02 lần thứ hai | Chạy `01` rồi `02` |
| `Chưa có bảng. Hãy chạy 01…` | Bỏ qua bước 01 | Chạy `01` rồi `02` |
| `99_verify` báo `T1` FAIL | Dữ liệu nạp đã lâu, mốc thời gian quá hạn | Chạy `01` → `02` → `99` |
| `99_verify` báo mục khác FAIL ngay sau khi nạp | Script bị sửa, hoặc chạy một phần file | Tải lại repo, chạy lại `01` → `02` → `99`. Còn FAIL: báo CẦN HỖ TRỢ, gửi bảng kết quả |
| Chữ tiếng Việt trong kết quả bị sai dấu | File lưu sai mã hóa, hoặc `sqlcmd`/terminal dùng code page không phù hợp | Giữ file `.sql` ở UTF-8. Nếu dùng `sqlcmd`, xem hướng dẫn ngay bên dưới; không lưu đè file gốc chỉ vì terminal hiển thị sai dấu. |

Sau khi chạy lại `01` → `02` → `99` để làm mới dữ liệu nguồn, nếu đã tạo sandbox, cần chạy lại `scripts/s01_1_setup_sandbox.sql` với đúng `@GroupCode` trước khi làm tiếp. Xem [quy trình làm mới dữ liệu](02-build-eventpass.md#9-làm-mới-dữ-liệu-khi-cần).


### Chạy bằng sqlcmd trên Windows (tùy chọn)

Luồng chính của lab là mở file và chọn **Run Query** trong VS Code. Nếu tự dùng `sqlcmd` trên terminal, giữ file nguồn ở **UTF-8** và chỉ định `-f 65001` để đọc đúng mã hóa. Hiển thị tiếng Việt trên console còn phụ thuộc code page và font của terminal.

Ví dụ kiểm tra CSDL **đã dựng xong**, chạy từ thư mục gốc repo Lab01 bằng Windows Authentication:

```powershell
chcp 65001
sqlcmd -S "localhost" -E -f 65001 -b -i ".\database\99_verify.sql"
```

- Thay `localhost` bằng đúng server đã kết nối thành công ở Lab00; với named instance, ví dụ `-S "localhost\SQLEXPRESS"` hoặc `-S "localhost\SQL2022"`.
- `-E` dùng tài khoản Windows hiện tại; `-b` trả mã lỗi khi SQL báo lỗi có mức độ nghiêm trọng lớn hơn 10.
- Nếu kết nối báo lỗi chứng chỉ tự ký trên SQL Server cá nhân, có thể thêm `-C` cho kết nối local thử nghiệm, tương tự lựa chọn **Trust Server Certificate** trong Lab00.
- Nếu chỉ terminal hiển thị sai dấu, kiểm tra code page và font trước. Nếu dữ liệu cũng sai dấu khi xem trong VS Code, báo giảng viên để kiểm tra cách nạp dữ liệu; làm mới dữ liệu theo mục 9 chỉ khi đã xác định cần thiết.

## 28. Lỗi khi làm sandbox và nhiệm vụ

| Hiện tượng | Nguyên nhân có thể | Cách xử lý |
| --- | --- | --- |
| Lỗi 51000 `Hãy sửa @GroupCode…` | Chưa sửa `N'Gxx'` hoặc sai dạng (phải là G + 2 chữ số) | Sửa thành mã nhóm, ví dụ `N'G07'` |
| Lỗi 51001 `Chưa có bảng EventPassDB` | Chưa làm Phần 0 | Làm [Phần 0](02-build-eventpass.md) |
| Lỗi 51100/51101/51200/51300 `Chưa có sandbox` | Chạy s01_2, s01_3 hoặc bài C trước s01_1 | Chạy `s01_1_setup_sandbox.sql` trước |
| Lỗi 51102 `Sandbox đang có giá đã bị đổi` | Đã COMMIT thay đổi trong sandbox trước đó | Chạy lại `s01_1_setup_sandbox.sql` |
| `Invalid object name` (208) | Đang ở sai database, hoặc gõ sai tên bảng | `SELECT DB_NAME();` phải là `EventPassDB_Core`. Xem [sơ đồ bảng](11-eventpass-schema.md) |
| Số liệu khác bạn cùng nhóm | Khác mã nhóm, sandbox của một người đã bị COMMIT, hoặc chạy một phần file | Cả hai chạy lại `s01_1` cùng mã nhóm rồi chạy lại từ đầu |
| Câu lệnh treo, không trả kết quả | Một cửa sổ khác còn transaction chưa kết thúc | Ở cửa sổ đó chạy `SELECT @@TRANCOUNT;` rồi `ROLLBACK TRANSACTION;` nếu > 0 |
| Chỉ thấy một bảng kết quả | VS Code chỉ hiện bảng đầu | Cuộn trong khung Results, hoặc mở tab **Messages** để xem thông báo |
| Chạy xong không thấy gì thay đổi | Đang bôi đen một đoạn nên chỉ đoạn đó chạy | Bỏ bôi đen, chạy lại cả file |

Nếu vẫn lỗi, gửi giảng viên: tên file đang chạy, số lỗi và thông báo đầy đủ, kết quả `SELECT DB_NAME(), @@VERSION;`. Che tên máy và tên tài khoản trong ảnh.


## 29. Lỗi khi nhận và nộp repo cá nhân

| Hiện tượng | Cách xử lý |
| --- | --- |
| Không mở/clone được repo được cấp | Đăng nhập đúng tài khoản GitHub, kiểm tra đã nhận bài và quyền truy cập; gửi link repo cùng thông báo lỗi cho giảng viên |
| `origin` trỏ về repo nguồn hoặc repo của bạn | Dừng push, kiểm tra link repo cá nhân được cấp; làm theo [hướng dẫn nhận repo](../README.md#tải-repo) hoặc báo giảng viên |
| Đã commit nhưng GitHub chưa có bài | Kiểm tra đúng nhánh `main`, chạy `git push origin main`, rồi mở repo cá nhân trên GitHub để xác nhận |
| `nothing to commit` | Kiểm tra đã lưu file và đúng `MSSV_lab01/`; nếu bài đã commit, kiểm tra nó đã được push chưa |
| `non-fast-forward`, xung đột khi pull/rebase | Dừng, giữ nguyên bài và ghi thông báo; không force push; nhờ giảng viên hỗ trợ nếu chưa biết xử lý |
| Đã push nhưng thiếu ảnh hoặc file | Kiểm tra file có trong thư mục bài nộp, dùng đường dẫn tương đối; add, commit, push phần còn thiếu và kiểm tra lại trên GitHub |


[← Trang bắt đầu](../README.md)
