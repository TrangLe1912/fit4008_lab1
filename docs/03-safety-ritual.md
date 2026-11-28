[← Trang bắt đầu](../README.md)

# Phần III. Nghi thức DML 4 bước

Áp dụng cho **mọi** câu `UPDATE`, `DELETE`, `INSERT … SELECT` trong học phần, từ Lab01 trở đi.

## 10. Bốn bước

| Bước | Làm gì | Câu hỏi phải trả lời được |
| --- | --- | --- |
| 1. SELECT trước | Viết câu `SELECT` với **đúng** điều kiện mà câu DML sẽ dùng, xem các dòng sẽ bị tác động | Dòng nào, vì điều kiện nào? |
| 2. Đếm kỳ vọng | Lưu số dòng vào biến, ví dụ `@ExpectedRows` | Kỳ vọng bao nhiêu dòng? Con số lấy từ truy vấn nào? |
| 3. Giao dịch + DML | `BEGIN TRANSACTION;` rồi chạy DML; lưu `@@ROWCOUNT` **ngay** sau câu DML | Nếu sai thì còn `ROLLBACK` được không? |
| 4. Kiểm sau → quyết định | So `@@ROWCOUNT` với kỳ vọng, kiểm dữ liệu ngoài phạm vi không đổi, rồi `COMMIT` hoặc `ROLLBACK` | Bằng chứng nào cho phép `COMMIT`? |

## 11. Khung T-SQL

```sql
DECLARE @ExpectedRows INT, @AffectedRows INT;

-- 1. SELECT trước
SELECT ... FROM ... WHERE <điều kiện>;

-- 2. Đếm kỳ vọng
SELECT @ExpectedRows = COUNT(*) FROM ... WHERE <cùng điều kiện>;

-- 3. Giao dịch + DML
BEGIN TRANSACTION;
UPDATE ... SET ... FROM ... WHERE <cùng điều kiện>;
SET @AffectedRows = @@ROWCOUNT;      -- ngay sau DML

-- 4. Kiểm sau → quyết định
IF @AffectedRows = @ExpectedRows /* AND <kiểm ngoài phạm vi> */
    COMMIT TRANSACTION;
ELSE
    ROLLBACK TRANSACTION;
```

Ba lỗi hay gặp:

- **Đọc `@@ROWCOUNT` muộn.** Bất kỳ câu lệnh nào chen vào giữa (kể cả `SELECT`, `SET`) đều ghi đè `@@ROWCOUNT`.
- **Điều kiện ở bước 1 và bước 3 khác nhau.** Khi đó con số kỳ vọng không còn ý nghĩa.
- **Để transaction treo.** Chạy một phần file có `BEGIN TRAN` mà không chạy đến `COMMIT`/`ROLLBACK` sẽ giữ khóa trên bảng. Kiểm bằng `SELECT @@TRANCOUNT;` (phải bằng 0 khi xong việc).

## 12. Ghi nhật ký

Mỗi sinh viên tự ghi một khối cho mỗi lần mình thay đổi dữ liệu vào bản [nhật ký lab](../templates/lab_log.md) đã sao chép trong `MSSV_lab01/`, theo bốn bước trên, kèm thời điểm, database và quyết định. Scribe hỗ trợ ghi nhận thảo luận chung trên lớp; vai này không thay thế nhật ký cá nhân. Bằng chứng không có tên database và thời điểm thì không dùng được làm minh chứng độc lập.

[Tiếp: Sandbox và sự cố](04-sandbox-and-incident.md)

[← Trang bắt đầu](../README.md)
