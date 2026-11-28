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

**Mỗi sinh viên nhận một repo riêng**, tự clone, dựng `EventPassDB_Core` trên máy mình và nộp bằng Git. Bài làm nằm trong `MSSV_lab01/` ở gốc repo cá nhân; thay `MSSV` bằng mã sinh viên, không dùng mã nhóm làm tên bài nộp. Dữ liệu được sinh **tất định**, nên ba máy trong nhóm cho **cùng một kết quả**. Đây là công cụ kiểm chứng của nhóm: nếu số của hai người khác nhau, có ít nhất một người đang chạy sai database, sai script hoặc sai điều kiện.

```text
VS Code (MSSQL) ──localhost──► SQL Server 2022 ──► EventPassDB_Core
                                                     ├─ 14 bảng nguồn (không sửa trong Lab01)
                                                     └─ dbo.s01_SessionSeats_Sandbox (nơi thực hành)
```

## 3. Vai trò trong nhóm

Các vai hỗ trợ **thảo luận và kiểm tra chéo trên lớp**, không chia nhiệm vụ nộp bài giữa ba người.

Mỗi lượt đi theo thứ tự **tự dự đoán → thảo luận nhóm → tự chạy → đối chiếu**. Trước khi trao đổi, mỗi người ghi ngắn dự đoán và lý do của mình. Sau trao đổi, ghi kết luận nhóm rồi tự chạy để kiểm chứng. Giữ cả dự đoán ban đầu khi nó sai; việc giải thích được sự thay đổi mới thể hiện quá trình học.

| Vai | Vai trò trong lượt thảo luận | Trách nhiệm cá nhân vẫn phải làm |
| --- | --- | --- |
| **Operator** | Trình bày cách chạy và quyết định COMMIT/ROLLBACK để nhóm cùng kiểm tra | Tự viết, chạy và lưu bài trong repo của mình |
| **Verifier** | Đối chiếu điều kiện lọc, số dòng và kết quả từ lần chạy độc lập | Tự thực hiện đầy đủ mọi nhiệm vụ, không chỉ xem bài của Operator |
| **Scribe** | Tóm tắt dự đoán và kết luận chung để nhóm trao đổi | Mỗi người tự ghi nhật ký và minh chứng của chính mình |

Luân phiên vai giữa các nhiệm vụ. **Mỗi người đều phải hoàn thành Phần 0 và A–E**, tự giải thích kết quả, commit và push vào repo cá nhân. Nhóm được thảo luận truy vấn và dùng chung ý tưởng, nhưng không lấy kết quả chạy của người khác làm minh chứng của mình.

`GroupCode` vẫn là mã nhóm thảo luận do giảng viên cấp (G + 2 chữ số). Các thành viên dùng cùng mã trên **các SQL Server cục bộ riêng biệt**; dữ liệu không được chia sẻ giữa máy. Họ tên, MSSV và GitHub username mới xác định người nộp bài.

## 4. Lộ trình trong Buổi 1

| Thời điểm | Việc | Tài liệu |
| --- | --- | --- |
| Trước buổi học | Phần 0: dựng `EventPassDB_Core`, đạt 22/22 PASS | [Phần II](02-build-eventpass.md) |
| Nhịp 1 | Xem video sự cố, nhận vai | — |
| Nhịp 2 | Phiếu sự cố: quan sát, **ghi dự đoán cá nhân → thảo luận và chốt dự đoán nhóm**, rồi mới chạy `s01_1_setup_sandbox.sql` | [Phần IV §13](04-sandbox-and-incident.md#13-preflight-và-tạo-sandbox-nhịp-2) |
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
