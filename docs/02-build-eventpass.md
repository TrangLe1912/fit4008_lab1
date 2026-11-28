[← Trang bắt đầu](../README.md)

# Phần II. Phần 0 – Dựng EventPassDB

Thời gian: khoảng 15 phút. Mỗi thành viên làm trên máy mình.

## 6. Chuẩn bị

1. Khởi động máy Windows x64 đã hoàn thành Lab00. Kiểm tra dịch vụ SQL Server đang chạy (Lab00, mục kiểm tra Services).
2. Dùng Git clone **repo Lab01 được cấp cho nhóm trong Organization của lớp** ([cách nhận và clone](../README.md#tải-repo)), rồi mở thư mục repo trong VS Code.
3. Kết nối **HQTCSDL-Local**. Khi mở một file `.sql`, chọn kết nối này nếu VS Code hỏi.

Mỗi script bên dưới đã có sẵn dòng `USE` để chạy đúng database. Bạn **không cần** đổi database thủ công trong VS Code.

## 7. Chạy bốn script theo thứ tự

Mở từng file trong thư mục `database/`, **bỏ bôi đen**, chọn **Run Query** để chạy cả file. Chờ file trước chạy xong mới chạy file sau.

| Bước | File | Việc | Kết quả mong đợi |
| --- | --- | --- | --- |
| 1 | `00_create_database.sql` | Tạo CSDL `EventPassDB_Core` | Một dòng: `EventPassDB_Core`, `Vietnamese_100_CI_AS`, `FULL`, `ONLINE` |
| 2 | `01_schema_constraints.sql` | Tạo 14 bảng và ràng buộc | Không có lỗi trong tab **Messages** |
| 3 | `02_seed_core.sql` | Nạp dữ liệu (vài giây) | Bảng số dòng, trong đó `SessionSeats` = **5960**; Messages có dòng "Mốc thời gian đã dời … ngày" |
| 4 | `99_verify.sql` | Kiểm tra cấu trúc, dữ liệu, mốc thời gian | Dòng cuối: **`EventPassDB verify (CORE): 22/22 mục PASS.`** |

`99_verify.sql` in hai bảng: bảng 22 mục kiểm tra (cột `Result`) và bảng tổng quan 11 suất diễn. Dòng tổng kết nằm ở tab **Messages**.

> Ngày giờ trong dữ liệu được tự dời theo ngày bạn nạp, nên suất 4–9 luôn đang mở bán. Ngày của bạn có thể khác ngày của bạn cùng lớp nạp vào hôm khác; giá, số ghế và trạng thái thì giống nhau.

## 8. Xác nhận hoàn thành Phần 0

Đạt khi `99_verify.sql` báo **22/22 mục PASS**. Ghi vào [nhật ký lab](../templates/lab_log.md): thời điểm chạy, `ProductVersion` (16.x) và dòng tổng kết.

Nếu có mục FAIL hoặc script báo lỗi, xem [xử lý lỗi](10-troubleshooting.md#27-lỗi-khi-dựng-eventpassdb).

## 9. Làm mới dữ liệu khi cần

Chạy lại `01_schema_constraints.sql` rồi `02_seed_core.sql`, sau đó `99_verify.sql`. Bước 01 **xóa toàn bộ bảng và dữ liệu** của `EventPassDB_Core` (kể cả sandbox của Lab01). Chỉ làm khi giảng viên hướng dẫn hoặc khi `99_verify.sql` báo mục `T1` FAIL vì đã nạp từ nhiều tuần trước.

Không chạy lại `02_seed_core.sql` một mình: script sẽ dừng với thông báo "CSDL đã có dữ liệu".

[Tiếp: Nghi thức DML 4 bước](03-safety-ritual.md)

[← Trang bắt đầu](../README.md)
