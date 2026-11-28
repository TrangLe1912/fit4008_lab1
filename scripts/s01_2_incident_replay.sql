/* =====================================================================
   FIT4008 Lab01 | s01_2_incident_replay.sql — Tái hiện sự cố OPS-0412
   Dùng ở: Nhịp 4, Nhiệm vụ A.

   Script chạy lại đúng thao tác của ca trực tối trên SANDBOX của nhóm,
   trong một transaction, rồi ROLLBACK. Sau khi chạy, sandbox trở về
   nguyên trạng. Không sửa bảng nguồn dbo.SessionSeats.

   Không cần sửa gì: mã nhóm được đọc từ bước s01_1_setup_sandbox.sql.
   Đọc kỹ từng bảng kết quả theo thứ tự, ghi vào nhật ký lab.
   ===================================================================== */
USE EventPassDB_Core;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF OBJECT_ID(N'dbo.s01_LabConfig', N'U') IS NULL
    THROW 51100, N'Chưa có sandbox. Chạy scripts/s01_1_setup_sandbox.sql trước.', 1;

DECLARE @GroupCode sysname = (SELECT GroupCode FROM dbo.s01_LabConfig WHERE ConfigID = 1);

IF @GroupCode IS NULL
    THROW 51101, N'Chưa có mã nhóm. Chạy scripts/s01_1_setup_sandbox.sql trước.', 1;

IF EXISTS (SELECT 1 FROM dbo.s01_SessionSeats_Sandbox
           WHERE GroupCode = @GroupCode AND Price <> OriginalPrice)
    THROW 51102, N'Sandbox đang có giá đã bị đổi. Chạy lại scripts/s01_1_setup_sandbox.sql để về giá gốc, rồi chạy file này.', 1;

/* ---------- Yêu cầu của phiếu OPS-0412 ---------- */
DECLARE @TargetSessionID INT = 4;
DECLARE @TargetTypeName  NVARCHAR(50) = N'VIP';
DECLARE @IntendedRows    INT;
DECLARE @CandidateRows   INT;
DECLARE @AffectedRows    INT;

SELECT @IntendedRows = COUNT(*)
FROM dbo.s01_SessionSeats_Sandbox AS ss
JOIN dbo.TicketTypes AS tt ON tt.TicketTypeID = ss.TicketTypeID
WHERE ss.GroupCode = @GroupCode
  AND ss.SessionID = @TargetSessionID
  AND tt.TypeName  = @TargetTypeName;

SELECT @CandidateRows = COUNT(*)
FROM dbo.s01_SessionSeats_Sandbox
WHERE GroupCode = @GroupCode;

BEGIN TRANSACTION;

/* ---------- Thao tác của ca trực tối 22:47 (giữ nguyên, không sửa) ---------- */
UPDATE dbo.s01_SessionSeats_Sandbox
SET Price = ROUND(Price * 1.10, 0)
WHERE GroupCode = @GroupCode;

SET @AffectedRows = @@ROWCOUNT;

/* Kết quả 1: số dòng dự kiến và số dòng thực tế bị tác động */
SELECT
    N'AFTER_UPDATE_BEFORE_ROLLBACK' AS Stage,
    @GroupCode       AS GroupCode,
    @TargetSessionID AS IntendedSessionID,
    @TargetTypeName  AS IntendedTypeName,
    @IntendedRows    AS IntendedRowCount,
    @CandidateRows   AS SandboxRowCount,
    @AffectedRows    AS ActualAffectedRowCount;

/* Kết quả 2: giá sau thao tác, theo suất và loại vé (so với BEFORE_INCIDENT) */
SELECT
    N'AFTER_UPDATE' AS Stage,
    ss.SessionID,
    tt.TypeName,
    COUNT(*)      AS SeatCount,
    MIN(ss.Price) AS MinPrice,
    MAX(ss.Price) AS MaxPrice,
    SUM(CASE WHEN ss.Price <> ss.OriginalPrice THEN 1 ELSE 0 END) AS RowsChanged
FROM dbo.s01_SessionSeats_Sandbox AS ss
JOIN dbo.TicketTypes AS tt ON tt.TicketTypeID = ss.TicketTypeID
WHERE ss.GroupCode = @GroupCode
GROUP BY ss.SessionID, tt.TypeName
ORDER BY ss.SessionID, tt.TypeName;

ROLLBACK TRANSACTION;

/* Kết quả 3: sau ROLLBACK, sandbox đã về nguyên trạng chưa? */
SELECT
    N'ROLLBACK_COMPLETE' AS Stage,
    @GroupCode AS GroupCode,
    COUNT(*)   AS SandboxRowsAfterRollback,
    SUM(CASE WHEN Price <> OriginalPrice THEN 1 ELSE 0 END) AS RowsStillChanged
FROM dbo.s01_SessionSeats_Sandbox
WHERE GroupCode = @GroupCode;
GO
