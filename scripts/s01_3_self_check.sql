/* =====================================================================
   FIT4008 Lab01 | s01_3_self_check.sql — Tự kiểm tra an toàn
   Dùng ở: sau Nhiệm vụ C (DML an toàn), và bất cứ lúc nào nhóm muốn
   biết sandbox/bảng nguồn đang ở trạng thái nào. Chỉ ĐỌC, không sửa gì.

   K1  Bảng nguồn dbo.SessionSeats không bị thay đổi kể từ lúc tạo sandbox.
   K2  Trạng thái sandbox: còn nguyên giá gốc, hay đã COMMIT đúng phạm vi
       OPS-0412, hay có dòng ngoài phạm vi bị đổi.
   K3  Không có giá âm trong sandbox.
   ===================================================================== */
USE EventPassDB_Core;
GO
SET NOCOUNT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

IF OBJECT_ID(N'dbo.s01_LabConfig', N'U') IS NULL
    THROW 51200, N'Chưa có sandbox. Chạy scripts/s01_1_setup_sandbox.sql trước.', 1;

DECLARE @GroupCode sysname = (SELECT GroupCode FROM dbo.s01_LabConfig WHERE ConfigID = 1);
DECLARE @SetupAt DATETIME2(0) = (SELECT SetupAt FROM dbo.s01_LabConfig WHERE ConfigID = 1);

IF @GroupCode IS NULL
    THROW 51201, N'Chưa có mã nhóm. Chạy scripts/s01_1_setup_sandbox.sql trước.', 1;

/* ---------- K1: bảng nguồn ---------- */
DECLARE @SourceRows INT, @SandboxRows INT, @SourceDiff INT;

SELECT @SourceRows = COUNT(*) FROM dbo.SessionSeats WHERE SessionID BETWEEN 4 AND 9;
SELECT @SandboxRows = COUNT(*) FROM dbo.s01_SessionSeats_Sandbox WHERE GroupCode = @GroupCode;

SELECT @SourceDiff = COUNT(*)
FROM dbo.s01_SessionSeats_Sandbox AS sb
LEFT JOIN dbo.SessionSeats AS src ON src.SessionSeatID = sb.SourceSessionSeatID
WHERE sb.GroupCode = @GroupCode
  AND (src.SessionSeatID IS NULL OR src.Price <> sb.OriginalPrice);

/* ---------- K2: sandbox ---------- */
DECLARE @TargetRows INT, @ChangedTotal INT, @ChangedTarget INT,
        @ChangedOutside INT, @TargetWrongPrice INT, @NegativePrice INT;

SELECT
    @TargetRows       = SUM(CASE WHEN t.IsTarget = 1 THEN 1 ELSE 0 END),
    @ChangedTotal     = SUM(CASE WHEN t.Price <> t.OriginalPrice THEN 1 ELSE 0 END),
    @ChangedTarget    = SUM(CASE WHEN t.IsTarget = 1 AND t.Price <> t.OriginalPrice THEN 1 ELSE 0 END),
    @ChangedOutside   = SUM(CASE WHEN t.IsTarget = 0 AND t.Price <> t.OriginalPrice THEN 1 ELSE 0 END),
    @TargetWrongPrice = SUM(CASE WHEN t.IsTarget = 1 AND t.Price <> t.OriginalPrice
                                  AND t.Price <> ROUND(t.OriginalPrice * 1.10, 0) THEN 1 ELSE 0 END),
    @NegativePrice    = SUM(CASE WHEN t.Price < 0 THEN 1 ELSE 0 END)
FROM (
    SELECT ss.Price, ss.OriginalPrice,
           CASE WHEN ss.SessionID = 4 AND tt.TypeName = N'VIP' THEN 1 ELSE 0 END AS IsTarget
    FROM dbo.s01_SessionSeats_Sandbox AS ss
    JOIN dbo.TicketTypes AS tt ON tt.TicketTypeID = ss.TicketTypeID
    WHERE ss.GroupCode = @GroupCode
) AS t;

DECLARE @SandboxState NVARCHAR(40) =
    CASE
        WHEN @ChangedOutside > 0                       THEN N'OUTSIDE_SCOPE_CHANGED'
        WHEN @ChangedTotal = 0                         THEN N'BASELINE'
        WHEN @ChangedTarget = @TargetRows
             AND @TargetWrongPrice = 0                 THEN N'SAFE_COMMIT_OK'
        WHEN @TargetWrongPrice > 0                     THEN N'TARGET_WRONG_PRICE'
        ELSE                                                N'TARGET_PARTIAL'
    END;

SELECT CheckID, Description, Observed, Result, WhatToDo
FROM (VALUES
    (N'K1', N'Bảng nguồn SessionSeats (suất 4–9) không đổi so với lúc tạo sandbox',
         CONCAT(N'nguồn ', @SourceRows, N' dòng · sandbox ', @SandboxRows, N' dòng · lệch giá ', @SourceDiff),
         CASE WHEN @SourceDiff = 0 AND @SourceRows = @SandboxRows THEN N'PASS' ELSE N'FAIL' END,
         CASE WHEN @SourceDiff = 0 AND @SourceRows = @SandboxRows THEN N'—'
              ELSE N'Bảng nguồn đã bị sửa. Dừng lại, báo giảng viên; ghi vào nhật ký.' END),
    (N'K2', N'Trạng thái sandbox của nhóm',
         CONCAT(N'đổi giá ', ISNULL(@ChangedTotal, 0), N' dòng (trong phạm vi ', ISNULL(@ChangedTarget, 0),
                N'/', ISNULL(@TargetRows, 0), N', ngoài phạm vi ', ISNULL(@ChangedOutside, 0), N')'),
         @SandboxState,
         CASE @SandboxState
              WHEN N'BASELINE'              THEN N'Chưa COMMIT thay đổi nào (hợp lệ nếu nhóm quyết định ROLLBACK).'
              WHEN N'SAFE_COMMIT_OK'        THEN N'Đã COMMIT đúng phạm vi và đúng mức tăng 10%.'
              WHEN N'OUTSIDE_SCOPE_CHANGED' THEN N'Có dòng ngoài phạm vi bị đổi. Xem lại điều kiện lọc; chạy lại s01_1 để làm mới sandbox.'
              WHEN N'TARGET_WRONG_PRICE'    THEN N'Giá mới không bằng giá gốc × 1,10 (làm tròn). Có thể đã chạy DML hai lần; chạy lại s01_1.'
              ELSE                               N'Mới đổi một phần dòng mục tiêu. Xem lại điều kiện lọc; chạy lại s01_1.'
         END),
    (N'K3', N'Không có giá âm trong sandbox',
         CONCAT(ISNULL(@NegativePrice, 0), N' dòng giá âm'),
         CASE WHEN ISNULL(@NegativePrice, 0) = 0 THEN N'PASS' ELSE N'FAIL' END,
         CASE WHEN ISNULL(@NegativePrice, 0) = 0 THEN N'—' ELSE N'Chạy lại s01_1 để làm mới sandbox.' END)
) AS r (CheckID, Description, Observed, Result, WhatToDo);

SELECT N'SELF_CHECK' AS Stage, @GroupCode AS GroupCode, DB_NAME() AS CurrentDatabase,
       @SetupAt AS SandboxSetupAt, SYSDATETIME() AS CheckedAt;
GO
