[← Trang bắt đầu](../README.md)

# Phần IX. Nộp bài

## 24. Hồ sơ nộp

Mỗi nhóm nộp **một** thư mục `Gxx_lab01/` (thay `Gxx` bằng mã nhóm) qua kênh giảng viên chỉ định. Sao chép các file trong `templates/` vào thư mục này rồi điền.

| File | Nội dung | Nhiệm vụ |
| --- | --- | --- |
| `lab_log.md` | Nhật ký lab: Phần 0, preflight, tái hiện sự cố, các lần chạy DML | 0, A, C |
| `s01_detective.md` | 8 câu thám tử dữ liệu | B |
| `s01_safe_dml.sql` | Giao dịch DML an toàn đã chạy | C |
| `s01_evidence.md` | Bằng chứng chạy C: số dòng, quyết định, kết quả `s01_3_self_check.sql` | C |
| `s01_constraints.md` | Bảng bốn loại ràng buộc và kết luận | D |
| `group_transfer_card.md` | DML safety card cho CSDL nhóm | E |

## 25. Quy tắc minh chứng

- Mỗi con số phải có truy vấn tạo ra nó. Không điền tay số dòng chưa chạy.
- Ảnh chụp hoặc kết quả dán vào phải thấy được **tên database** và **thời điểm** (bảng `PREFLIGHT` / `SELF_CHECK` đã có sẵn hai thông tin này).
- Chưa chạy được thì ghi `UNVERIFIED` và lý do. Không ghi `PASS` cho việc chưa làm.
- Che tên máy, tên tài khoản Windows nếu xuất hiện trong ảnh.

## 26. Tiêu chí đánh giá

| Tiêu chí | Minh chứng | Điểm |
| --- | --- | ---: |
| Môi trường và an toàn | Phần 0 đạt 22/22; preflight đúng database; không DML trên bảng nguồn (K1 = PASS) | 1 |
| Thám tử dữ liệu | Q1–Q8 có truy vấn và kết luận; đúng tối thiểu 6/8; xác định đúng mục tiêu và số dòng kỳ vọng | 2 |
| Transaction và `@@ROWCOUNT` | Có `BEGIN TRAN`, lưu `@@ROWCOUNT` ngay sau DML, ROLLBACK khi lệch, COMMIT có căn cứ | 2 |
| DML theo tập hợp | `UPDATE … FROM … JOIN`, lọc theo `TypeName`, không cursor/WHILE | 1 |
| Ràng buộc | Phân biệt PK/FK/CHECK/UNIQUE, có truy vấn metadata, kết luận đúng về sự cố | 2 |
| Chuyển giao | Safety card đủ 6 mục, có tiêu chí rollback và câu kiểm sau | 1 |
| Nhật ký và trung thực bằng chứng | Nhật ký đủ; số liệu có nguồn; ghi `UNVERIFIED` khi cần | 1 |
| **Tổng** | | **10** |

Bài có thao tác DML trên bảng nguồn ngoài ngoại lệ ở [Nhiệm vụ D §21](07-constraints.md#21-thử-nghiệm-có-rollback-tùy-chọn-trên-sandbox-hoặc-trong-transaction) bị đánh giá **chưa đạt** tiêu chí an toàn. Giảng viên có thể điều chỉnh trọng số và thông báo trên lớp.

[← Trang bắt đầu](../README.md)
