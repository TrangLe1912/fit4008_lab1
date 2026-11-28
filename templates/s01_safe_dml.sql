/* =====================================================================
   FIT4008 Lab01 | s01_safe_dml.sql — BÀI LÀM NHIỆM VỤ C (nộp file này)
   Người thực hiện: ...        MSSV: ...        Lớp: ...
   GitHub username: ...        Repo cá nhân được cấp: ...
   Nhóm thảo luận / GroupCode: Gxx (không thay thế MSSV)
   Bài cá nhân: tự hoàn thiện, tự chạy, commit và push trong repo của mình.

   Yêu cầu OPS-0412: tăng 10% giá ghế VIP của suất 4, làm tròn đến đồng.
   Làm trên SANDBOX dbo.s01_SessionSeats_Sandbox — KHÔNG sửa dbo.SessionSeats.

   Điều kiện đạt:
     - chỉ SessionID = 4 và chỉ hạng vé có TypeName = 'VIP'
       (lấy theo tên hạng vé qua bảng TicketTypes, không ghi cứng TicketTypeID);
     - lưu giá trước/sau bằng truy vấn kiểm chứng;
     - ROLLBACK nếu @@ROWCOUNT khác số dòng kỳ vọng hoặc có dòng ngoài phạm vi bị đổi;
     - DML theo tập hợp (UPDATE ... FROM ... JOIN), không cursor/WHILE.
   Trước khi chạy lại bài: chạy scripts/s01_1_setup_sandbox.sql để sandbox về giá gốc.
   Sau khi chạy: chạy scripts/s01_3_self_check.sql và chép kết quả vào s01_evidence.md.
   ===================================================================== */
USE EventPassDB_Core;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;

DECLARE @GroupCode sysname = (SELECT GroupCode FROM dbo.s01_LabConfig WHERE ConfigID = 1);
IF @GroupCode IS NULL
    THROW 51300, N'Chưa có sandbox. Chạy scripts/s01_1_setup_sandbox.sql trước.', 1;

DECLARE @ExpectedRows   INT;
DECLARE @AffectedRows   INT;
DECLARE @OutsideBefore  INT;
DECLARE @OutsideAfter   INT;

/* ---------- Bước 1. SELECT trước: những dòng nào sẽ bị tác động? ---------- */
-- TODO: SELECT các dòng mục tiêu (SandboxRowID, SessionID, TypeName, Price,
--       giá mới dự kiến) từ sandbox của nhóm, nối TicketTypes.


/* ---------- Bước 2. Đếm kỳ vọng ---------- */
-- TODO: SELECT @ExpectedRows = COUNT(*) ... (cùng điều kiện với Bước 1)

-- TODO: SELECT @OutsideBefore = số dòng NGOÀI phạm vi đang có Price <> OriginalPrice


/* ---------- Bước 3. Giao dịch + DML ---------- */
BEGIN TRANSACTION;

-- TODO: UPDATE ... SET Price = ROUND(Price * 1.10, 0) FROM ... JOIN ... WHERE ...

SET @AffectedRows = @@ROWCOUNT;   -- đặt NGAY sau câu UPDATE, không chèn lệnh khác ở giữa

-- TODO: SELECT @OutsideAfter = (giống @OutsideBefore, đo lại sau UPDATE)


/* ---------- Bước 4. Kiểm sau → COMMIT hoặc ROLLBACK có lý do ---------- */
-- TODO: IF (điều kiện đủ để tin) BEGIN COMMIT ... END ELSE BEGIN ROLLBACK ... END
--       In ra một dòng: quyết định, @ExpectedRows, @AffectedRows, @OutsideBefore, @OutsideAfter.

-- Lưới an toàn (giữ nguyên): nếu Bước 4 chưa COMMIT/ROLLBACK thì tự ROLLBACK.
IF @@TRANCOUNT > 0
BEGIN
    ROLLBACK TRANSACTION;
    PRINT N'Transaction chưa được kết thúc ở Bước 4: đã ROLLBACK.';
END;

/* ---------- Kiểm chứng giá trước/sau ---------- */
-- TODO: SELECT so sánh OriginalPrice và Price của các dòng mục tiêu (vài dòng mẫu là đủ)
GO
