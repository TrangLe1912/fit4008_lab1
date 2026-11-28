[← Trang bắt đầu](../README.md)

# Phụ lục. Các bảng EventPassDB dùng trong Lab01

EventPassDB có 14 bảng. Lab01 chỉ cần 7 bảng dưới đây. Ràng buộc CHECK và UNIQUE đầy đủ: tự tra bằng metadata ở [Nhiệm vụ D](07-constraints.md).

```mermaid
erDiagram
  Events ||--o{ EventSessions : "có suất"
  Venues ||--o{ EventSessions : "diễn tại"
  Venues ||--o{ Seats : "có ghế"
  Events ||--o{ TicketTypes : "định nghĩa hạng vé"
  EventSessions ||--o{ SessionSeats : "phân bổ ghế"
  Seats ||--o{ SessionSeats : "dùng lại mỗi suất"
  TicketTypes ||--o{ SessionSeats : "định giá"
  SessionSeats ||--o{ OrderItems : "được đặt"
```

## Events — sự kiện

| Cột | Kiểu | Ghi chú |
| --- | --- | --- |
| `EventID` | INT, PK | |
| `OrganizerID` | INT, FK → `Organizers` | |
| `EventName` | NVARCHAR(200) | Tên sự kiện, ví dụ "Giai Điệu Phố Cổ" |
| `Status` | VARCHAR(10) | `DRAFT`, `PUBLISHED`, `COMPLETED`, `CANCELLED` |
| `CreatedAt` | DATETIME2(0) | |

## EventSessions — suất diễn

| Cột | Kiểu | Ghi chú |
| --- | --- | --- |
| `SessionID` | INT, PK | Suất 4–9 đang mở bán trong dữ liệu mẫu |
| `EventID` | INT, FK → `Events` | |
| `VenueID` | INT, FK → `Venues` | |
| `StartAt` | DATETIME2(0) | Được dời theo ngày nạp dữ liệu |
| `Status` | VARCHAR(10) | `SCHEDULED`, `ON_SALE`, `SOLD_OUT`, `COMPLETED`, `CANCELLED` |

## Venues — địa điểm · Seats — ghế vật lý

| Bảng | Cột chính |
| --- | --- |
| `Venues` | `VenueID` (PK), `VenueName`, `City` |
| `Seats` | `SeatID` (PK), `VenueID` (FK → `Venues`), `Section`, `RowLabel`, `SeatNo` |

Một ghế vật lý thuộc một địa điểm và được dùng lại cho mọi suất diễn tại địa điểm đó.

## TicketTypes — hạng vé của sự kiện

| Cột | Kiểu | Ghi chú |
| --- | --- | --- |
| `TicketTypeID` | INT, PK | Khóa kỹ thuật — **không** đoán từ đề bài |
| `EventID` | INT, FK → `Events` | Hạng vé thuộc về sự kiện, không thuộc về suất |
| `TypeName` | NVARCHAR(50) | `VIP`, `STANDARD`, `ECONOMY` |
| `BasePrice` | DECIMAL(12,0) | Giá gốc (đồng) |

## SessionSeats — ghế trong từng suất (bảng của sự cố)

| Cột | Kiểu | Ghi chú |
| --- | --- | --- |
| `SessionSeatID` | INT, PK | Một dòng = một ghế trong một suất |
| `SessionID`, `EventID`, `VenueID` | INT | Cùng nhau là khóa ngoại 3 cột `FK_SessionSeats_EventSessions` → `EventSessions (SessionID, EventID, VenueID)` |
| `SeatID` | INT | Cùng `VenueID` là khóa ngoại `FK_SessionSeats_Seats` → `Seats (SeatID, VenueID)` |
| `TicketTypeID` | INT | Cùng `EventID` là khóa ngoại `FK_SessionSeats_TicketTypes` → `TicketTypes (TicketTypeID, EventID)` |
| `Price` | DECIMAL(12,0) | Giá hiện hành của ghế trong suất (đồng) |
| `Status` | VARCHAR(10) | `AVAILABLE`, `ON_HOLD`, `SOLD` |
| `HoldByCustomerID`, `HoldUntil` | INT, DATETIME2(0) | Chỉ có giá trị khi ghế đang `ON_HOLD` |

## OrderItems — chi tiết đơn (dùng ở Nhiệm vụ D)

| Cột | Ghi chú |
| --- | --- |
| `OrderItemID` (PK), `OrderID` (FK → `Orders`), `SessionSeatID` (FK → `SessionSeats`) | |
| `UnitPrice`, `Status` | `Status`: `RESERVED`, `PAID`, `CANCELLED`, `REFUNDED` |

## Bảng của Lab01 (không thuộc EventPassDB gốc)

| Bảng | Do script nào tạo | Nội dung |
| --- | --- | --- |
| `dbo.s01_SessionSeats_Sandbox` | `s01_1_setup_sandbox.sql` | Bản sao ghế suất 4–9, thêm `GroupCode`, `SandboxRowID`, `SourceSessionSeatID`, `OriginalPrice` |
| `dbo.s01_LabConfig` | `s01_1_setup_sandbox.sql` | Một dòng: mã nhóm và thời điểm tạo sandbox |

[← Trang bắt đầu](../README.md)
