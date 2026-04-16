create database session3_csdl;

use session3_csdl;

-- 1. Cấu trúc bảng ban đầu
CREATE TABLE SHIPPERS (
    ShipperID INT PRIMARY KEY AUTO_INCREMENT,
    ShipperName VARCHAR(255),
    Phone VARCHAR(20)
);

-- 2. DÒNG LỆNH LỖI 1: Hệ thống báo "Syntax Error"
-- Hãy tìm xem dấu nháy đơn đang bị thiếu ở đâu?
INSERT INTO SHIPPERS (ShipperName, Phone)
-- Do thiếu nháy đơn nên mình chỉ cần bổ sung nháy đơn
VALUES ('Giao Hàng Nhanh', '0901234567');

-- 3. DÒNG LỆNH LỖI 2: Hệ thống chạy được nhưng dữ liệu bị "Kẹt" (Thiếu thông tin)
-- Tại sao cột Phone lại bị NULL trong trường hợp này?
INSERT INTO SHIPPERS (ShipperName, Phone)
-- Phần này không có thuộc tính phone nên phone bị null, minh cần thêm thuộc tính phone cho trường này
VALUES ('Viettel Post','0123456789');