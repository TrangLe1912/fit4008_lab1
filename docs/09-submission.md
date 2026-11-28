[← Trang bắt đầu](../README.md)

# Phần IX. Nộp bài cá nhân bằng Git

## 24. Hồ sơ nộp

**Mỗi sinh viên nhận một repo và nộp một bài riêng** trong GitHub Organization của lớp. Tạo thư mục `MSSV_lab01/` ở gốc repo, thay `MSSV` bằng mã sinh viên của mình. Thực hành A–E trên SQL Server cục bộ và nộp bằng **Git: add → commit → push lên nhánh `main`** của repo cá nhân được cấp.

Giảng viên chấm bài của từng sinh viên trên GitHub. Lưu file hoặc commit trên máy chưa hoàn tất nộp bài. Nhóm 3 người chỉ phục vụ thảo luận và kiểm tra chéo; không có đại diện nộp thay cả nhóm.

| File trong `MSSV_lab01/` | Nội dung cá nhân phải hoàn thành | Nhiệm vụ |
| --- | --- | --- |
| `lab_log.md` | Nhận diện người nộp, nhật ký Phần 0, preflight, tái hiện sự cố và các lần chạy DML của mình | 0, A, C |
| `s01_detective.md` | Tự viết/chạy 8 truy vấn, ghi kết quả quan sát và kết luận | B |
| `s01_safe_dml.sql` | Giao dịch DML an toàn do mình hoàn thiện, có thông tin người thực hiện | C |
| `s01_evidence.md` | Kết quả chạy trên máy mình: số dòng, quyết định, kiểm giá và self-check | C |
| `s01_constraints.md` | Truy vấn metadata, bốn loại ràng buộc và giải thích của mình | D |
| `group_transfer_card.md` | Safety card áp dụng cho CSDL đồ án nhóm, có phần đóng góp và giải thích cá nhân | E |

Ảnh minh chứng (nếu dùng) đặt trong `MSSV_lab01/evidence/` và liên kết bằng đường dẫn tương đối. Ghi họ tên, MSSV, lớp, GitHub username và link repo cá nhân trong các mẫu. `GroupCode` chỉ là mã thảo luận/sandbox trên máy mình, không phải MSSV hay mã repo.

### 24.1. Nhận repo và tạo thư mục bài làm

Clone **repo được cấp cho chính mình** theo [hướng dẫn nhận repo](../README.md#tải-repo). Mở PowerShell tại thư mục gốc của bản clone, nơi có `README.md`, `database/`, `scripts/` và `templates/`.

Chạy lần lượt các lệnh dưới. Nhập MSSV khi được hỏi; ví dụ MSSV `20260001` sẽ tạo `20260001_lab01/`. Dùng nhánh nộp `main`.

```powershell
git remote -v
git switch main
git pull --rebase origin main
$StudentId = Read-Host "Nhap MSSV cua ban"
$SubmissionDir = "${StudentId}_lab01"
if ([string]::IsNullOrWhiteSpace($StudentId) -or $StudentId -match '[^A-Za-z0-9_-]') {
    throw "MSSV khong hop le. Dung chu, so, dau gach ngang hoac gach duoi."
}
if (Test-Path $SubmissionDir) {
    throw "Thu muc bai lam da ton tai. Giu bai hien co, khong sao chep de mau."
}
New-Item -ItemType Directory -Path $SubmissionDir
$Files = @(
    "lab_log.md",
    "s01_detective.md",
    "s01_safe_dml.sql",
    "s01_evidence.md",
    "s01_constraints.md",
    "group_transfer_card.md"
)
foreach ($File in $Files) {
    Copy-Item "templates/$File" "$SubmissionDir/$File"
}
```

Kiểm tra `origin` trỏ đúng repo cá nhân trong Organization trước khi làm tiếp. Nếu một lệnh báo lỗi, dừng và xử lý xong rồi mới tiếp tục. Chỉ sao chép mẫu lần đầu; khi đã có bài, mở thư mục hiện có để tiếp tục.

Tự điền và thực hành trên các bản trong thư mục bài nộp. Riêng Phần 0 và script hỗ trợ vẫn chạy từ `database/`, `scripts/`. Sửa `@GroupCode` trong `scripts/s01_1_setup_sandbox.sql` theo mã nhóm thảo luận, không đổi nó thành MSSV.

### 24.2. Commit và push bài cá nhân

Lưu các file, kiểm tra bài và chạy tại thư mục gốc repo. Khối lệnh dưới hỏi lại MSSV nên vẫn dùng được khi mở PowerShell mới.

```powershell
$StudentId = Read-Host "Nhap MSSV cua ban"
$SubmissionDir = "${StudentId}_lab01"
if ([string]::IsNullOrWhiteSpace($StudentId) -or $StudentId -match '[^A-Za-z0-9_-]') {
    throw "MSSV khong hop le."
}
if (-not (Test-Path $SubmissionDir -PathType Container)) {
    throw "Chua thay thu muc bai lam. Kiem tra MSSV va thu muc hien tai."
}
git remote -v
git branch --show-current
git status
git add -- "$SubmissionDir" "scripts/s01_1_setup_sandbox.sql"
git diff --cached --stat
git commit -m "Lab01: hoan thanh bai lam ca nhan $StudentId"
git pull --rebase origin main
git push origin main
git status
```

- Kiểm tra đúng repo cá nhân và nhánh `main` trước khi add/commit/push. Nếu chưa ở `main`, dừng và làm theo bước chuẩn bị hoặc báo giảng viên.
- Chạy lần lượt, xử lý lỗi trước khi chạy lệnh tiếp theo. Lệnh add đưa vào commit thư mục bài làm cùng script setup đã sửa mã nhóm.
- Kiểm tra `git diff --cached --stat`: không đưa mật khẩu, dữ liệu thật hay file ngoài phạm vi bài vào commit.
- Khi cập nhật bài, lặp lại add → commit → pull → push. Có thể commit theo từng nhiệm vụ để lưu tiến độ.
- Nếu Git hỏi tên/email tác giả, cấu hình theo Lab00 rồi commit lại. Nếu không có thay đổi mới để commit, kiểm tra commit hiện có và tiếp tục push nếu nó chưa được đẩy lên.
- Nếu pull/rebase có xung đột hoặc push bị từ chối, ghi lại thông báo và báo giảng viên khi cần hỗ trợ; không force push để bỏ qua lỗi.

### 24.3. Thảo luận nhóm, thực hành và nộp cá nhân

Luân phiên Operator–Verifier–Scribe để trao đổi dự đoán, điều kiện lọc và lý do quyết định. Theo thứ tự **tự dự đoán → thảo luận nhóm → tự chạy → đối chiếu**; nhật ký lưu riêng dự đoán cá nhân ban đầu, kết luận nhóm và giải thích sau khi kiểm chứng. Mỗi người vẫn tự hoàn thành **toàn bộ Phần 0 và A–E**, chạy trên máy mình và lưu kết quả vào repo của mình. Không chia sáu file cho ba người rồi ghép thành một bài chung.

Mỗi sinh viên commit và push vào repo cá nhân; không push sang repo của bạn, không đổi `origin` sang repo nhóm. Được tham khảo ý tưởng đã thảo luận nhưng phải tự giải thích câu lệnh và kết quả. Ghi thông tin kiểm tra chéo riêng, không thay minh chứng cá nhân bằng ảnh hoặc số liệu của người khác.

Safety card có thể cùng thống nhất ở mức thiết kế cho CSDL đồ án nhóm; từng người ghi rõ phần đóng góp và diễn giải cá nhân. Nếu chưa chạy được một phần, ghi `UNVERIFIED` và lý do. Chưa có bạn kiểm tra chéo thì ghi “chưa đối chiếu”, không tự xác nhận.

### 24.4. Xác nhận đã nộp

1. Mở **repo được cấp cho chính mình trong Organization** trên GitHub, chọn nhánh **main**.
2. Mở `MSSV_lab01/` đúng mã sinh viên, kiểm tra đủ **6 file chính** và các minh chứng liên quan.
3. Kiểm tra thông tin người nộp, nội dung mới nhất, ảnh và liên kết hiển thị được.
4. Đối chiếu commit mới nhất trên GitHub với `git log -1 --oneline` trên máy.

**Chỉ hoàn tất nộp khi commit chứa bài cá nhân đã xuất hiện trên GitHub ở đúng repo và nhánh nộp.** Thực hiện trước hạn giảng viên thông báo.

## 25. Quy tắc minh chứng

- Mỗi con số phải có truy vấn và lần chạy của chính sinh viên tạo ra nó. Không điền tay số dòng chưa chạy, không dùng minh chứng của bạn thay cho phần chưa thực hiện.
- Ảnh chụp hoặc kết quả dán vào phải thấy được **tên database** và **thời điểm** (bảng `PREFLIGHT` / `SELF_CHECK` đã có sẵn hai thông tin này).
- Chưa chạy được thì ghi `UNVERIFIED` và lý do. Không ghi `PASS` cho việc chưa làm.
- Che tên máy, tên tài khoản Windows nếu xuất hiện trong ảnh.

## 26. Tiêu chí đánh giá cá nhân

Chấm riêng từng sinh viên theo nội dung, SQL và minh chứng trên repo cá nhân; không lấy một bài chung làm điểm mặc định cho cả nhóm.

| Tiêu chí | Minh chứng | Điểm |
| --- | --- | ---: |
| Môi trường và an toàn | Phần 0 đạt 22/22; preflight đúng database; không DML trên bảng nguồn (K1 = PASS) | 1 |
| Thám tử dữ liệu | Q1–Q8 có truy vấn và kết luận; đúng tối thiểu 6/8; xác định đúng mục tiêu và số dòng kỳ vọng | 2 |
| Transaction và `@@ROWCOUNT` | Có `BEGIN TRAN`, lưu `@@ROWCOUNT` ngay sau DML, ROLLBACK khi lệch, COMMIT có căn cứ | 2 |
| DML theo tập hợp | `UPDATE … FROM … JOIN`, lọc theo `TypeName`, không cursor/WHILE | 1 |
| Ràng buộc | Phân biệt PK/FK/CHECK/UNIQUE, có truy vấn metadata, kết luận đúng về sự cố | 2 |
| Chuyển giao | Safety card đủ 6 mục, có tiêu chí rollback và câu kiểm sau | 1 |
| Nhật ký và trung thực bằng chứng | Nhật ký cá nhân đủ nhận diện và lần chạy; số liệu có nguồn; ghi `UNVERIFIED` khi cần; bài đã push lên repo cá nhân | 1 |
| **Tổng** | | **10** |

Bài có thao tác DML trên bảng nguồn ngoài ngoại lệ ở [Nhiệm vụ D §21](07-constraints.md#21-thử-nghiệm-có-rollback-tùy-chọn-trên-sandbox-hoặc-trong-transaction) bị đánh giá **chưa đạt** tiêu chí an toàn. Giảng viên có thể điều chỉnh trọng số và thông báo trên lớp.

[← Trang bắt đầu](../README.md)
