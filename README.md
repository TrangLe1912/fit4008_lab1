# Lab01 – Dựng EventPassDB và DML an toàn

Học phần **FIT4008 – Hệ quản trị cơ sở dữ liệu** · Buổi 1 · v1.0

Dành cho lớp **CNTT 19-03** và **KHMT-HTTT 19-01**. Làm theo nhóm 3 người (Operator, Verifier, Scribe); mỗi người chạy trên SQL Server của máy mình.

Lab01 bắt đầu từ môi trường đã **ENVIRONMENT READY** ở [Lab00](https://github.com/TrangLe1912/fit4008_lab0_set_up). Bạn sẽ dựng CSDL `EventPassDB_Core` – hệ thống bán vé concert dùng suốt học phần – rồi điều tra sự cố "tăng giá VIP suất 4 nhưng tăng nhầm cả hệ thống" và viết lại thao tác cập nhật an toàn.

## Bắt đầu từ đây

Làm Lab01 trên **đúng máy Windows x64 đã hoàn thành Lab00**, kết nối **HQTCSDL-Local** trong VS Code. Không cài lại SQL Server ở máy khác giữa giờ.

| Phần | Việc | Khi nào |
| --- | --- | --- |
| [Phần 0. Dựng EventPassDB](docs/02-build-eventpass.md) | Chạy 4 script trong `database/`, xác nhận 22/22 PASS | Trước Buổi 1 (khuyến nghị) hoặc phút 20–30 tại lớp |
| [Preflight và sandbox](docs/04-sandbox-and-incident.md#13-preflight-và-tạo-sandbox-nhịp-2) | Chạy `s01_1_setup_sandbox.sql`, ghi số liệu vào phiếu sự cố | Nhịp 2, **sau khi** nhóm đã chốt dự đoán |
| [A. Tái hiện sự cố](docs/04-sandbox-and-incident.md#14-nhiệm-vụ-a--tái-hiện-sự-cố-nhịp-4) | Chạy `s01_2_incident_replay.sql`, đọc kết quả | Nhịp 4 |
| [B. Thám tử dữ liệu](docs/05-detective.md) | 8 câu truy vấn chỉ đọc | Nhịp 4 |
| [C. DML an toàn](docs/06-safe-dml.md) | Viết `s01_safe_dml.sql` theo nghi thức 4 bước | Nhịp 4 |
| [D. Ràng buộc](docs/07-constraints.md) | Tra PK, FK, CHECK, UNIQUE | Nhịp 4 |
| [E. Chuyển giao](docs/08-transfer.md) | DML safety card cho CSDL đồ án của nhóm | Nhịp 6 |

Trước khi bắt đầu, đọc [tổng quan và quy tắc lớp](docs/01-overview.md) và [nghi thức DML 4 bước](docs/03-safety-ritual.md).

## Tải repo

**Lab00:** sinh viên clone [repo hướng dẫn cài đặt](https://github.com/TrangLe1912/fit4008_lab0_set_up) để chuẩn bị môi trường.

**Lab01:** giảng viên phát repo qua **GitHub Organization của lớp**. Sinh viên **bắt buộc dùng Git** để clone repo được cấp, lưu bài bằng commit và nộp bài bằng push lên chính repo đó.

1. Mở link nhận Lab01 do giảng viên cung cấp, đăng nhập đúng tài khoản GitHub dùng cho học phần và nhận repo theo hướng dẫn.
2. Truy cập repo được cấp cho nhóm trong Organization của lớp, kiểm tra đúng nhóm và quyền truy cập.
3. Chọn **Code → HTTPS**, sao chép URL repo của nhóm. Mở PowerShell tại thư mục muốn lưu bài, chạy:

```powershell
$RepoUrl = Read-Host "Dan URL HTTPS repo Lab01 duoc cap cho nhom"
git clone "$RepoUrl" lab01
cd lab01
git remote -v
```

Kiểm tra `origin` trỏ đến **repo của nhóm trong Organization của lớp**. Nếu đúng, mở thư mục `lab01` bằng **File → Open Folder** trong VS Code. Mỗi thành viên clone repo của nhóm trên máy mình.

**Không dùng Download ZIP để làm bài Lab01.** Link nhận bài sẽ được giảng viên thông báo khi phát lab. Repo `TrangLe1912/fit4008_lab1` là nguồn học liệu; bài nộp phải nằm trong repo được cấp cho nhóm.

Quy trình: **Nhận repo → clone → làm bài → git add → git commit → git push → kiểm tra bài trên GitHub**. Xem [hướng dẫn nộp bài bằng Git](docs/09-submission.md) để tạo thư mục bài nộp, đồng bộ nhóm và xác nhận nộp thành công.

## Cấu trúc

```text
database/    00 → 01 → 02 → 99: tạo, dựng bảng, nạp dữ liệu, kiểm tra EventPassDB_Core
scripts/     s01_1 (sandbox) · s01_2 (tái hiện sự cố) · s01_3 (tự kiểm tra)
templates/   mẫu bài nộp và nhật ký lab
docs/        hướng dẫn từng phần
```

## Hoàn thành Lab01

Nộp thư mục `Gxx_lab01/` bằng **commit và push lên nhánh `main` của repo được cấp cho nhóm trong Organization của lớp**, theo [hướng dẫn nộp bài bằng Git](docs/09-submission.md). Tự kiểm bằng [checklist](templates/checklist.md). Gặp lỗi: xem [xử lý lỗi](docs/10-troubleshooting.md); chưa xử lý được thì báo giảng viên trạng thái **CẦN HỖ TRỢ** kèm thông báo lỗi.

[Sơ đồ bảng EventPassDB dùng trong lab](docs/11-eventpass-schema.md) · [Lịch sử thay đổi](CHANGELOG.md)

Toàn bộ dữ liệu EventPassDB là dữ liệu **giả** (email `@example.com`, số điện thoại đầu `000`). Không đưa dữ liệu thật, mật khẩu hay thông tin kết nối riêng vào bài nộp hoặc GitHub.
