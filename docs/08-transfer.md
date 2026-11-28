[← Trang bắt đầu](../README.md)

# Phần VIII. Nhiệm vụ E – Chuyển giao sang CSDL nhóm

Thời gian: 15 phút. Ghi vào [`templates/group_transfer_card.md`](../templates/group_transfer_card.md).

## 23. Yêu cầu

Chọn **một bảng giao dịch** trong CSDL đồ án của nhóm (bảng có dữ liệu thay đổi thường xuyên: đơn hàng, đăng ký, phiếu mượn…). Hình dung một yêu cầu cập nhật hợp lý cho bảng đó, rồi viết **DML safety card** gồm:

1. Bảng và nghiệp vụ (yêu cầu cập nhật là gì).
2. Điều kiện lọc (`WHERE`) bằng lời và bằng T-SQL.
3. Câu `SELECT` trước và số dòng kỳ vọng (ghi rõ truy vấn tạo ra con số).
4. Ràng buộc cần quan sát (PK, FK, CHECK, UNIQUE nào liên quan).
5. Tiêu chí `ROLLBACK`: khi nào nhóm dừng lại.
6. Câu kiểm chứng sau `COMMIT`.

Nếu CSDL nhóm chưa có dữ liệu thật để chạy, viết card ở mức thiết kế và ghi `UNVERIFIED`; không điền số dòng giả định như thể đã chạy.

Không đưa dữ liệu cá nhân thật, mật khẩu hay chuỗi kết nối vào card.

[Tiếp: Nộp bài](09-submission.md)

[← Trang bắt đầu](../README.md)
