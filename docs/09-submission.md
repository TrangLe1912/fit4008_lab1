[← Trang bắt đầu](../README.md)

# Phần IX. Nộp bài

## 24. Hồ sơ nộp

Mỗi nhóm nộp **một** thư mục `Gxx_lab01/` (thay `Gxx` bằng mã nhóm) ở thư mục gốc của **repo Lab01 được cấp cho nhóm trong GitHub Organization của lớp**. Nộp bài bằng **Git: add → commit → push lên nhánh `main`**. Giảng viên chấm nội dung đã có trên GitHub; chỉ lưu file hoặc commit trên máy chưa hoàn tất nộp bài.

| File | Nội dung | Nhiệm vụ |
| --- | --- | --- |
| `lab_log.md` | Nhật ký lab: Phần 0, preflight, tái hiện sự cố, các lần chạy DML | 0, A, C |
| `s01_detective.md` | 8 câu thám tử dữ liệu | B |
| `s01_safe_dml.sql` | Giao dịch DML an toàn đã chạy | C |
| `s01_evidence.md` | Bằng chứng chạy C: số dòng, quyết định, kết quả `s01_3_self_check.sql` | C |
| `s01_constraints.md` | Bảng bốn loại ràng buộc và kết luận | D |
| `group_transfer_card.md` | DML safety card cho CSDL nhóm | E |

### 24.1. Chuẩn bị thư mục bài làm

Clone repo được cấp theo [hướng dẫn nhận repo](../README.md#tải-repo). Mở PowerShell tại thư mục gốc của repo, nơi có `README.md`, `database/`, `scripts/` và `templates/`.

Ví dụ dưới đây dùng nhóm **G01**. Thay mọi `G01` bằng mã nhóm của bạn. Nhánh nộp bài là `main`.

```powershell
git remote -v
git switch main
git pull --rebase origin main
New-Item -ItemType Directory -Force G01_lab01
$Files = @(
    "lab_log.md",
    "s01_detective.md",
    "s01_safe_dml.sql",
    "s01_evidence.md",
    "s01_constraints.md",
    "group_transfer_card.md"
)
foreach ($File in $Files) {
    Copy-Item "templates/$File" "G01_lab01/$File"
}
```

Kiểm tra `origin` đúng repo của nhóm trước khi làm tiếp. Chỉ sao chép mẫu **lần đầu**, khi chưa điền bài; chạy lại bước sao chép có thể ghi đè bài đã làm. Điền bài và chạy SQL từ các file trong `G01_lab01/`. Ghi danh sách thành viên và người thực hiện từng phần trong `lab_log.md`. Nếu dùng ảnh minh chứng, lưu vào `G01_lab01/evidence/` và liên kết bằng đường dẫn tương đối trong file Markdown.

### 24.2. Commit và push để nộp bài

Sau khi lưu bài và tự kiểm tra, chạy tại thư mục gốc của repo (ví dụ nhóm G01):

```powershell
git status
git add -- G01_lab01/
git diff --cached --stat
git commit -m "Lab01: hoan thanh bai lam nhom G01"
git pull --rebase origin main
git push origin main
git status
```

- Trước khi commit, kiểm tra danh sách file được đưa vào commit; bài nộp nằm trong thư mục của nhóm và có đầy đủ minh chứng được liên kết.
- Chạy các lệnh lần lượt. Nếu một lệnh báo lỗi, xử lý xong rồi mới tiếp tục.
- Khi nhóm cập nhật bài, lặp lại add → commit → pull → push. Có thể commit theo từng nhiệm vụ để ghi nhận tiến độ.
- Nếu Git yêu cầu tên/email tác giả commit, cấu hình tài khoản Git theo Lab00 rồi chạy lại commit.
- Nếu pull/rebase có xung đột hoặc push bị từ chối, phối hợp với thành viên đang sửa file đó; cần hỗ trợ thì báo giảng viên. Không dùng force push để ghi đè bài của thành viên khác.

### 24.3. Đồng bộ khi làm theo nhóm

Mỗi thành viên làm trên bản clone của mình, cùng trỏ đến repo được cấp cho nhóm. Phân công người sửa từng file để tránh sửa chồng nhau. Trước mỗi lượt làm, khi đã commit các thay đổi của lượt trước, chạy `git pull --rebase origin main` để lấy bài mới nhất. Sau khi hoàn thành phần việc, commit và push để các thành viên khác cập nhật.

### 24.4. Xác nhận đã nộp

1. Mở **repo của nhóm trong Organization** trên GitHub, chọn nhánh **main**.
2. Mở `Gxx_lab01/`, kiểm tra đủ **6 file chính** trong bảng trên và các ảnh minh chứng liên quan.
3. Mở file để xác nhận đã có nội dung bài làm mới nhất; kiểm tra ảnh và liên kết hiển thị được.
4. Đối chiếu commit mới nhất trên GitHub với kết quả `git log -1 --oneline` trên máy.

**Chỉ hoàn tất nộp khi commit chứa bài làm đã xuất hiện trên GitHub ở đúng repo và nhánh nộp.** Thực hiện trước hạn do giảng viên thông báo.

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
