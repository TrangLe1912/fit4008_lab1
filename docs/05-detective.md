[← Trang bắt đầu](../README.md)

# Phần V. Nhiệm vụ B – Thám tử dữ liệu

Thời gian: 20 phút. Viết truy vấn **chỉ đọc** (`SELECT`, `JOIN`, `GROUP BY`). Không thay đổi dữ liệu ở nhiệm vụ này.

Ghi từng câu vào [`templates/s01_detective.md`](../templates/s01_detective.md) theo mẫu: **câu hỏi → truy vấn → kết quả quan sát → kết luận một câu**. Tên bảng và cột: xem [sơ đồ EventPassDB](11-eventpass-schema.md).

Đạt khi trả lời đúng **ít nhất 6/8 câu**. Mỗi con số trong bài phải có truy vấn tạo ra nó.

## 15. Tầng nền – nhận diện schema và dữ liệu (Q1–Q4)

**Q1.** Liệt kê các suất `SessionID` 4–9, tên sự kiện và trạng thái suất. Tên sự kiện nằm ở bảng nào?

**Q2.** Đếm số ghế trong `SessionSeats` theo từng `SessionID` và `Status`, chỉ suất 4–9. Trạng thái nào là ghế còn có thể bán?

**Q3.** Liệt kê các hạng vé (`TicketTypes`) và `BasePrice` của sự kiện gắn với `SessionID = 4`. Vì sao không nên đoán `TicketTypeID` từ đề bài mà phải lấy theo `TypeName`?

**Q4.** Đếm số ghế VIP của `SessionID = 4` trong **sandbox của nhóm** bằng cách nối `s01_SessionSeats_Sandbox` với `TicketTypes` (lọc theo `GroupCode` của nhóm). Đây là **số dòng kỳ vọng** cho Nhiệm vụ C.

## 16. Tầng áp dụng – phạm vi và ràng buộc (Q5–Q8)

**Q5.** So sánh số dòng mục tiêu ở Q4 với tổng số dòng của nhóm trong `s01_SessionSeats_Sandbox`. Nếu một câu `UPDATE` chỉ lọc theo `GroupCode`, nó sẽ tác động bao nhiêu dòng, và rủi ro là gì?

**Q6.** Lập bảng phân bố `Status` của ghế suất 4 trong sandbox của nhóm. Truy vấn nào nên chạy trước khi cập nhật giá để biết hiện trạng?

**Q7.** Dùng `LEFT JOIN` tìm các dòng `SessionSeats` của suất 4–9 **không** có hạng vé tương ứng trong `TicketTypes`. Kết quả là gì, và loại ràng buộc nào bảo đảm kết quả đó?

**Q8.** So sánh `VenueID` của `SessionSeats` với `VenueID` của `EventSessions` cho suất 4–9; tìm các dòng không khớp. Kết quả là gì, và ràng buộc nào trong schema ngăn tình trạng ghế của suất diễn ở Hà Nội lại trỏ tới địa điểm ở Đà Nẵng?

> Gợi ý Q8: xem định nghĩa `FK_SessionSeats_EventSessions` trong [sơ đồ](11-eventpass-schema.md). Khóa ngoại này có mấy cột?

[Tiếp: Nhiệm vụ C – DML an toàn](06-safe-dml.md)

[← Trang bắt đầu](../README.md)
