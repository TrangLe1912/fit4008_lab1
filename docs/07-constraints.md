[← Trang bắt đầu](../README.md)

# Phần VII. Nhiệm vụ D – Ràng buộc

Thời gian: 20 phút. Ghi vào [`templates/s01_constraints.md`](../templates/s01_constraints.md).

## 20. Tra cứu metadata

Dùng các view hệ thống để tìm ràng buộc của bảng `dbo.SessionSeats` (và `dbo.OrderItems` cho UNIQUE):

| View hệ thống | Cho biết |
| --- | --- |
| `sys.key_constraints` | PRIMARY KEY và UNIQUE constraint (`type` = `'PK'` hoặc `'UQ'`) |
| `sys.foreign_keys`, `sys.foreign_key_columns` | Khóa ngoại và các cột tham gia |
| `sys.check_constraints` | Ràng buộc CHECK và biểu thức (`definition`) |
| `sys.indexes` | Index; `is_unique = 1` là index duy nhất, `has_filter = 1` là filtered index |

Lọc theo bảng bằng `parent_object_id = OBJECT_ID(N'dbo.SessionSeats')` (với `sys.indexes` dùng `object_id`).

Lập bảng tối thiểu bốn dòng:

| Loại | Ví dụ trong EventPassDB | Truy vấn đã dùng | Ý nghĩa vận hành |
| --- | --- | --- | --- |
| PRIMARY KEY | | | Định danh duy nhất một ghế-trong-suất |
| FOREIGN KEY | | | Không cho tham chiếu tới bản ghi không tồn tại hoặc sai quan hệ |
| CHECK | | | Chặn giá trị hoặc trạng thái sai miền |
| UNIQUE | | | Chặn trùng theo quy tắc nghiệp vụ |

## 21. Thử nghiệm có rollback (tùy chọn, trên sandbox hoặc trong transaction)

Có thể kiểm chứng một ràng buộc bằng câu lệnh **cố ý vi phạm** đặt trong transaction rồi `ROLLBACK`, ví dụ thử đặt `Price` âm cho **một** ghế trong `dbo.SessionSeats`:

```sql
BEGIN TRANSACTION;
UPDATE dbo.SessionSeats SET Price = -1 WHERE SessionSeatID = <một ID có thật>;
ROLLBACK TRANSACTION;
SELECT @@TRANCOUNT AS OpenTransactions;   -- phải bằng 0
```

Ghi lại thông báo lỗi (số lỗi và tên ràng buộc). Đây là ngoại lệ duy nhất được chạm vào bảng nguồn trong Lab01: **một dòng, trong transaction, ROLLBACK ngay**. Không thử ràng buộc bằng cách xóa hoặc sửa hàng loạt.

## 22. Câu hỏi kết luận

Các ràng buộc trên có ngăn được sự cố OPS-0412 không? Giải thích bằng ít nhất một ràng buộc cụ thể. Nếu không, biện pháp nào trong lab mới thực sự ngăn được?

[Tiếp: Nhiệm vụ E – Chuyển giao](08-transfer.md)

[← Trang bắt đầu](../README.md)
