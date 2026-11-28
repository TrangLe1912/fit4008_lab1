[← Trang bắt đầu](../README.md)

# Phần I. Tổng quan

## 1. Mục tiêu

Sau Lab01, bạn có thể:

1. Dựng một CSDL hoàn chỉnh từ script và kiểm chứng nó bằng kết quả PASS/FAIL, không chỉ bằng "chạy không lỗi".
2. Thực hiện **nghi thức DML 4 bước**: `SELECT` trước → đếm số dòng kỳ vọng → `BEGIN TRAN` và DML → kiểm `@@ROWCOUNT`, rồi `COMMIT` hoặc `ROLLBACK` có lý do.
3. Giải thích vì sao số dòng bị ảnh hưởng của một câu lệnh có thể khác xa số dòng dự kiến.
4. Nhận diện vai trò của `PRIMARY KEY`, `FOREIGN KEY`, `CHECK`, `UNIQUE` bằng truy vấn metadata.
5. Áp dụng cùng nghi thức cho một bảng trong CSDL đồ án của nhóm.

## 2. Mô hình thực hành

Giống Lab00: **SQL Server 2022 và VS Code chạy trên cùng một máy Windows x64**, kết nối qua `localhost` (profile **HQTCSDL-Local**). Học phần không có server dùng chung.

Mỗi thành viên dựng `EventPassDB_Core` trên máy mình. Dữ liệu được sinh **tất định**, nên ba máy trong nhóm cho **cùng một kết quả**. Đây là công cụ kiểm chứng của nhóm: nếu số của hai người khác nhau, có ít nhất một người đang chạy sai database, sai script hoặc sai điều kiện.

```text
VS Code (MSSQL) ──localhost──► SQL Server 2022 ──► EventPassDB_Core
                                                     ├─ 14 bảng nguồn (không sửa trong Lab01)
                                                     └─ dbo.s01_SessionSeats_Sandbox (nơi thực hành)
```

## 3. Vai trò trong nhóm

| Vai | Làm gì | Không làm gì |
| --- | --- | --- |
| **Operator** | Chạy script và câu lệnh của nhóm | Không tự `COMMIT` khi Verifier chưa xác nhận |
| **Verifier** | Chạy lại độc lập trên máy mình, đối chiếu số dòng và kết quả trước khi nhóm quyết định | Không tin con số chỉ vì Operator đọc to |
| **Scribe** | Ghi [nhật ký lab](../templates/lab_log.md): câu lệnh, thời điểm, số dòng, quyết định | Không điền số khi chưa có truy vấn tạo ra số đó |

Đổi vai giữa các nhiệm vụ nếu giảng viên yêu cầu. Cả ba người đều phải dựng được EventPassDB ở Phần 0.

## 4. Lộ trình trong Buổi 1

| Thời điểm | Việc | Tài liệu |
| --- | --- | --- |
| Trước buổi học | Phần 0: dựng `EventPassDB_Core`, đạt 22/22 PASS | [Phần II](02-build-eventpass.md) |
| Nhịp 1 | Xem video sự cố, nhận vai | — |
| Nhịp 2 | Phiếu sự cố: quan sát, **chốt dự đoán**, rồi mới chạy `s01_1_setup_sandbox.sql` | [Phần IV §13](04-sandbox-and-incident.md#13-preflight-và-tạo-sandbox-nhịp-2) |
| Lý thuyết | Kiến trúc DBMS, nghi thức DML 4 bước | [Phần III](03-safety-ritual.md) |
| Nhịp 4 | Nhiệm vụ A → B → C → D | Phần IV–VII |
| Nhịp 6 | Nhiệm vụ E: chuyển giao sang CSDL nhóm | [Phần VIII](08-transfer.md) |

## 5. Quy tắc lớp (áp dụng từ Buổi 1)

1. **Không chạy DML trực tiếp trên bảng nguồn** (`dbo.SessionSeats` và 13 bảng còn lại) trong Lab01. Mọi thay đổi chỉ làm trên sandbox.
2. **Luôn có đường lui**: thay đổi dữ liệu nằm trong `BEGIN TRAN`, quyết định `COMMIT`/`ROLLBACK` sau khi kiểm.
3. **Luôn ghi trước/sau**: số dòng kỳ vọng, `@@ROWCOUNT`, kết quả kiểm chứng.
4. **Chạy cả file trừ khi được dặn khác.** Trong VS Code, bỏ bôi đen trước khi bấm Run Query; nếu đang bôi đen, chỉ phần được chọn chạy.
5. Gặp lỗi lạ: dừng, ghi lại thông báo lỗi, báo giảng viên. Không tự xóa database hay sửa script nguồn để "cho chạy được".

[Tiếp: Phần 0 – Dựng EventPassDB](02-build-eventpass.md)

[← Trang bắt đầu](../README.md)
