# database/

Chạy theo thứ tự, mỗi file chạy cả file: `00_create_database.sql` → `01_schema_constraints.sql` → `02_seed_core.sql` → `99_verify.sql`. Hướng dẫn: [Phần 0](../docs/02-build-eventpass.md).

| File | Việc |
| --- | --- |
| `00_create_database.sql` | Tạo `EventPassDB_Core` (collation `Vietnamese_100_CI_AS`, RECOVERY FULL) |
| `01_schema_constraints.sql` | Xóa và tạo lại 14 bảng cùng ràng buộc — **mất dữ liệu cũ** |
| `02_seed_core.sql` | Nạp dữ liệu giả, tất định (SessionSeats 5960 dòng) |
| `99_verify.sql` | Kiểm tra 22 mục, chỉ đọc. Đạt: 22/22 PASS |

`01`, `02`, `99` giữ nguyên nội dung EventPassDB Teaching Edition, chỉ thêm dòng `USE EventPassDB_Core;` ở đầu file.
