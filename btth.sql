create database ss6btth;
use ss6btth;

-- Users
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100)
);

-- Hotels
CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(100),
    star_rating INT
);

-- Bookings
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    hotel_id INT,
    total_price DECIMAL(15,2),
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);
INSERT INTO Users VALUES
(1, 'Nguyen Van A'),
(2, 'Le Thi B'),
(3, 'Tran Van C'),
(4, 'Pham Thi D');


INSERT INTO Hotels VALUES
(101, 'Luxury Palace', 5),
(102, 'Sunshine Hotel', 4),
(103, 'Budget Stay', 3);

-- USER 1: chi nhiều ở 5 sao (đạt)
INSERT INTO Bookings (user_id, hotel_id, total_price, status) VALUES
(1,101,10000000,'COMPLETED'),
(1,101,12000000,'COMPLETED'),
(1,101,15000000,'COMPLETED'),
(1,101,18000000,'COMPLETED'),

-- USER 1: có đơn 4 sao nhưng ít tiền (không đạt)
(1,102,5000000,'COMPLETED'),
(1,102,4000000,'COMPLETED'),

-- USER 2: nhiều đơn nhưng có CANCELLED (phải bị loại)
(2,101,20000000,'CANCELLED'),
(2,101,20000000,'COMPLETED'),
(2,101,15000000,'COMPLETED'),

-- USER 3: đủ tiền nhưng ở 3 sao (vẫn hợp lệ nếu >50tr)
(3,103,20000000,'COMPLETED'),
(3,103,20000000,'COMPLETED'),
(3,103,15000000,'COMPLETED'),

-- USER 4: nhiều đơn nhưng tổng <50tr (không đạt)
(4,101,10000000,'COMPLETED'),
(4,101,12000000,'COMPLETED');

-- Báo cáo cần hiển thị: Tên Khách Hàng, Hạng Khách Sạn (3 sao, 4 sao, 5 sao...), và 
-- Tổng tiền khách đã chi tiêu cho hạng khách sạn đó.
SELECT 
    u.user_name,
    h.star_rating,
    SUM(b.total_price) AS total_spent
FROM Bookings  as b
JOIN Users  as u ON b.user_id = u.user_id
JOIN Hotels as  h ON b.hotel_id = h.hotel_id
GROUP BY 
    u.user_id,
    u.user_name,
    h.star_rating;
    
-- Bảo toàn dữ liệu hợp lệ: 
-- Chỉ tính các đơn đặt phòng thành công (status = 'COMPLETED').
SELECT 
    u.user_name,
    h.star_rating,
    SUM(b.total_price) AS total_spent
FROM Bookings as b
JOIN Users as u ON b.user_id = u.user_id
JOIN Hotels as h ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED' -- thêm mỗi phần này 
GROUP BY 
    u.user_id,
    u.user_name,
    h.star_rating;
    
-- Điều kiện lọc VIP: Chỉ hiển thị những khách hàng có
-- Tổng chi tiêu cho một Hạng khách sạn lớn hơn 50.000.000 VNĐ.
SELECT 
    u.user_name,
    h.star_rating,
    SUM(b.total_price) AS total_spent
FROM Bookings as b
JOIN Users as u ON b.user_id = u.user_id
JOIN Hotels as h ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED' -- thêm mỗi phần này 
GROUP BY 
    u.user_id,
    u.user_name,
    h.star_rating
HAVING SUM(b.total_price) > 50000000; -- thêm phần sum 

-- Sắp xếp UI: Khách sạn 5 sao phải được xếp lên đầu tiên.
 -- Trong cùng nhóm 5 sao, khách nào chi nhiều tiền hơn phải đứng trên.
 SELECT 
    u.user_name,
    h.star_rating,
    SUM(b.total_price) AS total_spent
FROM Bookings as b
JOIN Users as u ON b.user_id = u.user_id
JOIN Hotels as h ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED' -- thêm mỗi phần này 
GROUP BY 
    u.user_id,
    u.user_name,
    h.star_rating
HAVING SUM(b.total_price) > 50000000 -- thêm phần sum 
ORDER BY 
    h.star_rating DESC,
    total_spent DESC;

