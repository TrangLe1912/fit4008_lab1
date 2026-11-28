/* =====================================================================
   FIT4008 Lab01 | s01_1_setup_sandbox.sql — Preflight và tạo sandbox
   Dùng ở: Nhịp 2 (sau khi nhóm đã chốt dự đoán trong phiếu sự cố).

   Việc script làm:
     1. In thông tin môi trường (database, phiên bản SQL Server).
     2. Sao chép ghế của suất 4–9 từ dbo.SessionSeats sang bảng sandbox
        dbo.s01_SessionSeats_Sandbox (chỉ ĐỌC bảng nguồn, không sửa).
     3. In bảng BEFORE_INCIDENT và dòng SANDBOX_READY để ghi vào phiếu.

   Bạn chỉ sửa MỘT dòng: @GroupCode (mã nhóm do giảng viên cấp).
   Chạy lại được: mỗi lần chạy sẽ làm mới sandbox của nhóm về giá gốc.
   ===================================================================== */
USE EventPassDB_Core;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

DECLARE @GroupCode sysname = N'Gxx';   -- <== SỬA: mã nhóm, ví dụ N'G07'

IF @GroupCode NOT LIKE N'G[0-9][0-9]'
    THROW 51000, N'Hãy sửa @GroupCode thành mã nhóm do giảng viên cấp (ví dụ N''G07''), rồi chạy lại.', 1;

IF OBJECT_ID(N'dbo.SessionSeats', N'U') IS NULL
    THROW 51001, N'Chưa có bảng EventPassDB. Làm Phần 0 (database/00 → 01 → 02 → 99) trước.', 1;

/* 1. Preflight: môi trường đang dùng */
SELECT N'PREFLIGHT'                       AS Stage,
       DB_NAME()                          AS CurrentDatabase,
       @GroupCode                         AS GroupCode,
       CAST(SERVERPROPERTY('ProductVersion') AS nvarchar(30)) AS ProductVersion,
       CAST(SERVERPROPERTY('Edition') AS nvarchar(60))        AS Edition,
       SYSDATETIME()                      AS RunAt;

/* 2a. Lưu mã nhóm để các script sau tự đọc (không phải sửa lại) */
IF OBJECT_ID(N'dbo.s01_LabConfig', N'U') IS NULL
    CREATE TABLE dbo.s01_LabConfig
    (
        ConfigID  TINYINT       NOT NULL
            CONSTRAINT PK_s01_LabConfig PRIMARY KEY
            CONSTRAINT CK_s01_LabConfig_One CHECK (ConfigID = 1),
        GroupCode sysname       NOT NULL,
        SetupAt   DATETIME2(0)  NOT NULL
    );

DELETE FROM dbo.s01_LabConfig;
INSERT dbo.s01_LabConfig (ConfigID, GroupCode, SetupAt)
VALUES (1, @GroupCode, SYSDATETIME());

/* 2b. Bảng sandbox (tạo một lần) */
IF OBJECT_ID(N'dbo.s01_SessionSeats_Sandbox', N'U') IS NULL
    CREATE TABLE dbo.s01_SessionSeats_Sandbox
    (
        GroupCode           sysname         NOT NULL,
        SandboxRowID        INT IDENTITY(1,1) NOT NULL,
        SourceSessionSeatID INT             NOT NULL,
        SessionID           INT             NOT NULL,
        EventID             INT             NOT NULL,
        VenueID             INT             NOT NULL,
        SeatID              INT             NOT NULL,
        TicketTypeID        INT             NOT NULL,
        Price               DECIMAL(12,0)   NOT NULL,
        Status              VARCHAR(10)     NOT NULL,
        HoldByCustomerID    INT             NULL,
        HoldUntil           DATETIME2(0)    NULL,
        OriginalPrice       DECIMAL(12,0)   NOT NULL,
        CONSTRAINT PK_s01_SessionSeats_Sandbox PRIMARY KEY (GroupCode, SandboxRowID)
    );

/* 2c. Làm mới sandbox của nhóm này (không đụng dữ liệu nhóm khác) */
DELETE FROM dbo.s01_SessionSeats_Sandbox
WHERE GroupCode = @GroupCode;

INSERT dbo.s01_SessionSeats_Sandbox
(
    GroupCode, SourceSessionSeatID, SessionID, EventID, VenueID, SeatID,
    TicketTypeID, Price, Status, HoldByCustomerID, HoldUntil, OriginalPrice
)
SELECT
    @GroupCode, ss.SessionSeatID, ss.SessionID, ss.EventID, ss.VenueID,
    ss.SeatID, ss.TicketTypeID, ss.Price, ss.Status, ss.HoldByCustomerID,
    ss.HoldUntil, ss.Price
FROM dbo.SessionSeats AS ss
WHERE ss.SessionID BETWEEN 4 AND 9;

IF NOT EXISTS (SELECT 1 FROM dbo.s01_SessionSeats_Sandbox WHERE GroupCode = @GroupCode)
    THROW 51003, N'Không có ghế nào của suất 4–9. Chạy lại 01 + 02 rồi 99_verify.sql.', 1;

/* 3a. Hiện trạng giá trước sự cố, theo suất và loại vé */
SELECT
    N'BEFORE_INCIDENT' AS Stage,
    ss.SessionID,
    tt.TypeName,
    COUNT(*)      AS SeatCount,
    MIN(ss.Price) AS MinPrice,
    MAX(ss.Price) AS MaxPrice
FROM dbo.s01_SessionSeats_Sandbox AS ss
JOIN dbo.TicketTypes AS tt ON tt.TicketTypeID = ss.TicketTypeID
WHERE ss.GroupCode = @GroupCode
GROUP BY ss.SessionID, tt.TypeName
ORDER BY ss.SessionID, tt.TypeName;

/* 3b. Tổng kết để ghi vào phiếu sự cố */
SELECT
    N'SANDBOX_READY' AS Stage,
    @GroupCode       AS GroupCode,
    DB_NAME()        AS CurrentDatabase,
    COUNT(*)         AS SandboxRows,
    SUM(CASE WHEN Price = OriginalPrice THEN 1 ELSE 0 END) AS RowsAtBaseline
FROM dbo.s01_SessionSeats_Sandbox
WHERE GroupCode = @GroupCode;
GO
