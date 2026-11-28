# Bằng chứng Nhiệm vụ C — DML an toàn · Nhóm `Gxx`

Trạng thái: `UNVERIFIED` cho đến khi dán kết quả chạy thật bên dưới.

## 1. Môi trường

| Mục | Operator | Verifier |
| --- | --- | --- |
| `CurrentDatabase` | | |
| `GroupCode` | | |
| `ProductVersion` | | |
| Thời điểm chạy `s01_1` (làm mới sandbox) | | |
| Thời điểm chạy `s01_safe_dml.sql` | | |

## 2. Kết quả chạy `s01_safe_dml.sql`

| Mục | Operator | Verifier |
| --- | --- | --- |
| `@ExpectedRows` | | |
| `@AffectedRows` | | |
| Ngoài phạm vi trước / sau | | |
| Quyết định (COMMIT / ROLLBACK) | | |
| Lý do | | |

Giá trước/sau của vài dòng mục tiêu (dán bảng kết quả hoặc đường dẫn ảnh):

```text
```

## 3. Kết quả `s01_3_self_check.sql`

| CheckID | Result (Operator) | Result (Verifier) |
| --- | --- | --- |
| K1 | | |
| K2 | | |
| K3 | | |

Dòng `SELF_CHECK` (GroupCode, CurrentDatabase, CheckedAt):

```text
```

## 4. Câu hỏi suy ngẫm

1. Chạy file hai lần liên tiếp mà không chạy lại `s01_1`: lần thứ hai có COMMIT không? `K2` báo gì? Kiểm số dòng chưa đủ ở điểm nào?

2. Điều kiện nào trong cổng quyết định của nhóm sẽ bắt được lỗi của ca trực tối?
