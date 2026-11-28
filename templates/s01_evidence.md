# Bằng chứng Nhiệm vụ C — Cá nhân

Họ tên: …  · MSSV: …  · Lớp: …
GitHub username: …  · Repo cá nhân được cấp: …
Nhóm thảo luận / `GroupCode`: `Gxx` (chỉ là mã hoạt động trên lớp).

Trạng thái: `UNVERIFIED` cho đến khi dán kết quả **tự chạy trên máy mình** bên dưới. Đặt ảnh trong `evidence/` thuộc thư mục bài nộp và liên kết tương đối.

## 1. Môi trường của tôi

| Mục | Kết quả trên máy tôi |
| --- | --- |
| `CurrentDatabase` | |
| `GroupCode` | |
| `ProductVersion` | |
| Thời điểm chạy `s01_1` (làm mới sandbox) | |
| Thời điểm chạy `s01_safe_dml.sql` | |

## 2. Kết quả tôi chạy `s01_safe_dml.sql`

| Mục | Kết quả trên máy tôi |
| --- | --- |
| `@ExpectedRows` | |
| `@AffectedRows` | |
| Ngoài phạm vi trước / sau | |
| Quyết định (COMMIT / ROLLBACK) | |
| Lý do của tôi | |

Giá trước/sau của vài dòng mục tiêu (dán bảng kết quả hoặc liên kết ảnh):

```text
```

## 3. Kết quả tôi chạy `s01_3_self_check.sql`

| CheckID | Result trên máy tôi |
| --- | --- |
| K1 | |
| K2 | |
| K3 | |

Dòng `SELF_CHECK` (GroupCode, CurrentDatabase, CheckedAt):

```text
```

## 4. Câu hỏi suy ngẫm — Tôi tự giải thích

1. Chạy file hai lần liên tiếp mà không chạy lại `s01_1`: lần thứ hai có COMMIT không? `K2` báo gì? Kiểm số dòng chưa đủ ở điểm nào?

2. Điều kiện nào trong cổng quyết định của tôi sẽ bắt được lỗi của ca trực tối?

## 5. Kiểm tra chéo trong nhóm

- Người đối chiếu (họ tên/MSSV), nếu có: …
- Nội dung đã đối chiếu và nhận xét: …
- Tôi đã tự kiểm chứng lại như thế nào: …
- Nếu chưa đối chiếu, ghi “chưa đối chiếu”. Kết quả của bạn không thay thế các mục 1–4.
