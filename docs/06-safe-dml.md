[← Trang bắt đầu](../README.md)

# Phần VI. Nhiệm vụ C – DML an toàn

Thời gian: 35 phút. Làm trong [`templates/s01_safe_dml.sql`](../templates/s01_safe_dml.sql) (mỗi sinh viên sao chép vào `MSSV_lab01/` trong repo cá nhân rồi tự hoàn thiện).

## 17. Yêu cầu

Viết **một** giao dịch thực hiện đúng phiếu OPS-0412 trên sandbox trên máy mình, với `GroupCode` của nhóm thảo luận:

- chỉ `SessionID = 4`;
- chỉ hạng vé có `TicketTypes.TypeName = 'VIP'`, nối qua bảng `TicketTypes` (không ghi cứng `TicketTypeID`);
- tăng giá 10%, làm tròn đến đồng: `ROUND(Price * 1.10, 0)`;
- DML theo tập hợp: `UPDATE … FROM … JOIN …`, không dùng cursor hay vòng lặp `WHILE`;
- `ROLLBACK` nếu `@@ROWCOUNT` khác số dòng kỳ vọng **hoặc** có dòng ngoài phạm vi bị đổi giá;
- `COMMIT` chỉ khi mọi điều kiện kiểm đều đạt;
- có truy vấn kiểm chứng giá trước/sau của vài dòng mục tiêu.

File mẫu đã có sẵn khung bốn bước và một "lưới an toàn" tự `ROLLBACK` nếu transaction chưa được kết thúc.

## 18. Quy trình cá nhân và kiểm tra chéo

1. **Trước khi chạy:** chạy `scripts/s01_1_setup_sandbox.sql` để sandbox về giá gốc.
2. Mỗi sinh viên tự hoàn thiện và chạy bản `s01_safe_dml.sql` trong thư mục bài nộp của mình. Ghi `@ExpectedRows`, `@AffectedRows`, số dòng ngoài phạm vi trước/sau và lý do quyết định vào hồ sơ cá nhân.
3. Đối chiếu kết quả với bạn đóng vai Verifier/Operator. Mỗi người đều phải chạy trên máy mình; không nộp file của bạn thay cho phần việc chưa tự làm. Nếu điều kiện ban đầu và câu lệnh tương đương, kết quả phải khớp; khác nhau thì tìm nguyên nhân và ghi lại.
4. Mỗi sinh viên chạy `scripts/s01_3_self_check.sql` trên máy mình và đọc ba dòng kết quả:

| Mục | Ý nghĩa | Kết quả mong muốn |
| --- | --- | --- |
| `K1` | Bảng nguồn `SessionSeats` không bị đổi | `PASS` |
| `K2` | Trạng thái sandbox | `SAFE_COMMIT_OK` nếu bạn đã COMMIT; `BASELINE` nếu bạn quyết định ROLLBACK |
| `K3` | Không có giá âm | `PASS` |

Nếu `K2` là `OUTSIDE_SCOPE_CHANGED`, `TARGET_PARTIAL` hoặc `TARGET_WRONG_PRICE`: đọc cột `WhatToDo`, sửa bài, chạy lại `s01_1` rồi chạy lại bài.

5. Mỗi sinh viên ghi kết quả chạy của chính mình ở bước 2–4 vào bản [`s01_evidence.md`](../templates/s01_evidence.md) trong `MSSV_lab01/`. Ghi rõ người kiểm tra chéo và ý kiến nếu có; không bắt buộc dán đầy đủ kết quả của người khác.

## 19. Câu hỏi suy ngẫm (ghi vào s01_evidence.md)

- Nếu bạn chạy file hai lần liên tiếp mà không chạy lại `s01_1`, lần thứ hai có `COMMIT` không? `K2` sẽ báo gì? Điều đó cho thấy kiểm số dòng **chưa đủ** ở điểm nào?
- Trong các điều kiện ở cổng quyết định (Bước 4) của bạn, điều kiện nào sẽ bắt được đúng lỗi của ca trực tối nếu áp dụng cho câu lệnh của họ?

[Tiếp: Nhiệm vụ D – Ràng buộc](07-constraints.md)

[← Trang bắt đầu](../README.md)
