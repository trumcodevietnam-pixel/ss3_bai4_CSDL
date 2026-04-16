/*Em chọn giải pháp Soft Delete (Xóa logic) bằng cách thêm cột IsDeleted. 
Giải pháp này giúp các đơn hàng hủy "biến mất" khỏi các hoạt động bán hàng hằng ngày qua bộ lọc WHERE IsDeleted = 0, 
giúp tăng tốc độ xử lý nghiệp vụ chính. Đồng thời, nó bảo vệ tính vẹn toàn dữ liệu cho phòng Kế toán, 
cho phép họ truy xuất lịch sử kiểm toán bất cứ lúc nào mà không cần can thiệp vào các bản sao lưu bên ngoài.*/

CREATE DATABASE IF NOT EXISTS HeThongBanHang;
USE HeThongBanHang;
CREATE TABLE IF NOT EXISTS ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATETIME,
    CustomerName VARCHAR(100),
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), 
    IsDeleted TINYINT DEFAULT 0 
);
INSERT INTO ORDERS (OrderDate, CustomerName, TotalAmount, Status, IsDeleted)
VALUES 
('2026-01-01', 'Nguyen Van A', 500000, 'Completed', 0),
('2026-01-02', 'Tran Thi B', 200000, 'Canceled', 0), 
('2026-01-03', 'Le Van C', 150000, 'Canceled', 0);  
UPDATE ORDERS 
SET IsDeleted = 1 
WHERE Status = 'Canceled';
SELECT * FROM ORDERS WHERE IsDeleted = 0;
SELECT * FROM ORDERS WHERE Status = 'Canceled';