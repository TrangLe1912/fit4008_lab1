[← Trang bắt đầu](../README.md)

# Phần IV. Sandbox và sự cố OPS-0412

**Tình huống.** Ban tổ chức yêu cầu tăng 10% giá ghế **VIP** của **suất 4** (phiếu OPS-0412). Bạn vận hành chạy một câu lệnh, báo "đã thực hiện", và mười lăm phút sau khách ở nhiều suất khác bắt đầu hỏi vì sao giá vé đổi.

Lab01 không tái hiện sự cố trên bảng nguồn. Script sao chép ghế của suất 4–9 sang bảng **sandbox** `dbo.s01_SessionSeats_Sandbox`; mọi thao tác thay đổi giá đều làm ở đó.

## 13. Preflight và tạo sandbox (Nhịp 2)

Trước hết, mỗi sinh viên **tự ghi dự đoán và lý do**, rồi nhóm mới thảo luận và chốt dự đoán trong phiếu sự cố. Chỉ chạy bước này **sau khi đã lưu cả dự đoán cá nhân và kết luận nhóm**; không xóa dự đoán ban đầu khi kết quả khác dự kiến.

1. Mở `scripts/s01_1_setup_sandbox.sql`.
2. Sửa **một dòng**: `@GroupCode = N'Gxx'` thành mã nhóm do giảng viên cấp, ví dụ `N'G07'`. Cả ba thành viên dùng cùng một mã trên **SQL Server riêng của từng người**. `GroupCode` là nhãn nhóm thảo luận, không thay thế MSSV và không tạo repo hay database dùng chung.
3. Bỏ bôi đen, chạy cả file.

Script in ba bảng kết quả:

| Bảng | Cột cần đọc | Dùng để |
| --- | --- | --- |
| `PREFLIGHT` | `CurrentDatabase`, `GroupCode`, `ProductVersion` | Xác nhận đang ở `EventPassDB_Core`, đúng mã nhóm, SQL Server 16.x |
| `BEFORE_INCIDENT` | `SessionID`, `TypeName`, `SeatCount`, `MinPrice`, `MaxPrice` | Hiện trạng giá **trước** sự cố. Ghi số ghế VIP của suất 4 vào phiếu |
| `SANDBOX_READY` | `SandboxRows`, `RowsAtBaseline` | Tổng số ghế trong sandbox của nhóm. Ghi `SandboxRows` vào phiếu |

Mỗi sinh viên tự chạy file trên máy mình, ghi ba bảng kết quả vào nhật ký cá nhân. Sau đó đối chiếu với bạn đóng vai Verifier/Operator; kết quả kiểm tra chéo chỉ là thông tin bổ sung. Chưa chạy được thì ghi `UNVERIFIED`, không dùng số liệu của bạn làm kết quả của mình.

Chạy lại file này bất cứ lúc nào để **đưa sandbox về giá gốc**. Script chỉ làm mới dữ liệu sandbox của nhóm, không đụng bảng nguồn.

## 14. Nhiệm vụ A – Tái hiện sự cố (Nhịp 4)

Thời gian: 5–10 phút.

1. Mở `scripts/s01_2_incident_replay.sql`. File này **không cần sửa**: mã nhóm được lấy từ bước 1.
2. Đọc phần đầu file: phiếu OPS-0412 yêu cầu gì, và câu lệnh của ca trực tối được viết thế nào.
3. Trước khi chạy, mỗi sinh viên tự ghi **dự đoán** `ActualAffectedRowCount` và lý do. Sau đó nhóm thảo luận, mỗi người ghi thêm dự đoán đã thống nhất (hoặc điểm còn bất đồng), giữ nguyên ý kiến cá nhân ban đầu.
4. Chạy cả file. Script chạy câu lệnh trong một transaction, in kết quả, rồi `ROLLBACK`.

Mỗi sinh viên đọc ba bảng kết quả từ lần chạy trên máy mình theo thứ tự và tự trả lời trong nhật ký:

| Bảng | Câu hỏi |
| --- | --- |
| `AFTER_UPDATE_BEFORE_ROLLBACK` | `IntendedRowCount` và `ActualAffectedRowCount` lần lượt là bao nhiêu? Con số thứ hai trùng với cột nào khác trong cùng bảng? Điều đó nói gì về phạm vi câu lệnh? |
| `AFTER_UPDATE` | So với `BEFORE_INCIDENT`: những suất và loại vé nào bị đổi giá? Cột `RowsChanged` có dòng nào bằng 0 không? |
| `ROLLBACK_COMPLETE` | `RowsStillChanged` là bao nhiêu? Vì sao? |

Cuối cùng, mỗi người so kết quả tự chạy với cả dự đoán cá nhân và dự đoán nhóm: giữ, bổ sung hay đổi nhận định? Ghi lý do của mình dựa trên bảng kết quả, sau đó trao đổi để giải thích điểm khớp hoặc khác giữa các thành viên.

> Nếu script báo "Sandbox đang có giá đã bị đổi", chạy lại `s01_1_setup_sandbox.sql` rồi chạy lại file này.

[Tiếp: Nhiệm vụ B – Thám tử dữ liệu](05-detective.md)

[← Trang bắt đầu](../README.md)
