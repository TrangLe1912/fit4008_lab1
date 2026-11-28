[← Trang bắt đầu](../README.md)

# Phần VI. Nhiệm vụ C – DML an toàn

Thời gian: 35 phút. Làm trong [`templates/s01_safe_dml.sql`](../templates/s01_safe_dml.sql) (sao chép vào thư mục bài nộp rồi sửa).

## 17. Yêu cầu

Viết **một** giao dịch thực hiện đúng phiếu OPS-0412 trên sandbox của nhóm:

- chỉ `SessionID = 4`;
- chỉ hạng vé có `TicketTypes.TypeName = 'VIP'`, nối qua bảng `TicketTypes` (không ghi cứng `TicketTypeID`);
- tăng giá 10%, làm tròn đến đồng: `ROUND(Price * 1.10, 0)`;
- DML theo tập hợp: `UPDATE … FROM … JOIN …`, không dùng cursor hay vòng lặp `WHILE`;
- `ROLLBACK` nếu `@@ROWCOUNT` khác số dòng kỳ vọng **hoặc** có dòng ngoài phạm vi bị đổi giá;
- `COMMIT` chỉ khi mọi điều kiện kiểm đều đạt;
- có truy vấn kiểm chứng giá trước/sau của vài dòng mục tiêu.

File mẫu đã có sẵn khung bốn bước và một "lưới an toàn" tự `ROLLBACK` nếu transaction chưa được kết thúc.

## 18. Quy trình nhóm

1. **Trước khi chạy:** chạy `scripts/s01_1_setup_sandbox.sql` để sandbox về giá gốc.
2. Operator chạy `s01_safe_dml.sql`. Ghi `@ExpectedRows`, `@AffectedRows`, số dòng ngoài phạm vi trước/sau.
3. Verifier chạy **cùng file** trên máy mình (sau khi cũng chạy `s01_1`), đối chiếu từng số. Hai máy phải ra cùng kết quả và cùng quyết định.
4. Cả hai chạy `scripts/s01_3_self_check.sql` và đọc ba dòng kết quả:

| Mục | Ý nghĩa | Kết quả mong muốn |
| --- | --- | --- |
| `K1` | Bảng nguồn `SessionSeats` không bị đổi | `PASS` |
| `K2` | Trạng thái sandbox | `SAFE_COMMIT_OK` nếu nhóm đã COMMIT; `BASELINE` nếu nhóm quyết định ROLLBACK |
| `K3` | Không có giá âm | `PASS` |

Nếu `K2` là `OUTSIDE_SCOPE_CHANGED`, `TARGET_PARTIAL` hoặc `TARGET_WRONG_PRICE`: đọc cột `WhatToDo`, sửa bài, chạy lại `s01_1` rồi chạy lại bài.

5. Scribe chép kết quả bước 2–4 vào [`s01_evidence.md`](../templates/s01_evidence.md).

## 19. Câu hỏi suy ngẫm (ghi vào s01_evidence.md)

- Nếu nhóm chạy file hai lần liên tiếp mà không chạy lại `s01_1`, lần thứ hai có `COMMIT` không? `K2` sẽ báo gì? Điều đó cho thấy kiểm số dòng **chưa đủ** ở điểm nào?
- Trong các điều kiện ở cổng quyết định (Bước 4) của nhóm, điều kiện nào sẽ bắt được đúng lỗi của ca trực tối nếu áp dụng cho câu lệnh của họ?

[Tiếp: Nhiệm vụ D – Ràng buộc](07-constraints.md)

[← Trang bắt đầu](../README.md)
