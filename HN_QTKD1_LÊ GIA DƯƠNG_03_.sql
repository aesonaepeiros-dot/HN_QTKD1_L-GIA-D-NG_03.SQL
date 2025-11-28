-- Tạo CSDL và sử dụng
CREATE DATABASE SalesDB;
USE SalesDB;

-- Bảng Customers
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(255)
);

-- Bảng Products
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) CHECK (price > 0),
    category VARCHAR(50)
);

-- Bảng Orders
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
INSERT INTO Customers(customer_name, email, phone, address) VALUES
('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Ha Noi'),
('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'TP HCM'),
('Le Van Cuong', 'cuong.le@email.com', '0903333333', 'Da Nang'),
('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Ha Noi'),
('Hoang Van Em', 'em.hoang@email.com', '0905555555', 'Can Tho'),
('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Hai Phong'),
('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'TP HCM'),
('Bui Thi Hang', 'hang.bui@email.com', '0908888888', 'Ha Noi'),
('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Thanh Hoa'),
('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'Nghe An');
INSERT INTO Products(product_name, price, category) VALUES
('Laptop Dell XPS', 25000000, 'Dien Tu'),
('iPhone 15 Pro', 30000000, 'Dien Tu'),
('Ao Thun Nam', 200000, 'Thoi Trang'),
('Giay The Thao', 1500000, 'Thoi Trang'),
('Tu Lanh Samsung', 12000000, 'Dien Lanh'),
('May Giat LG', 9000000, 'Dien Lanh'),
('Ban Phim Co', 1500000, 'Phu Kien'),
('Chuot Khong Day', 500000, 'Phu Kien'),
('Noi Com Dien', 800000, 'Gia Dung'),
('Tai Nghe Bluetooth', 2500000, 'Phu Kien');
INSERT INTO Orders(customer_id, product_id, quantity, order_date) VALUES
(1, 1, 1, '2024-01-10'),
(2, 1, 1, '2024-01-11'),
(3, 5, 1, '2024-01-12'),
(4, 2, 1, '2024-01-13'),
(5, 1, 1, '2024-01-14'),
(6, 1, 1, '2024-01-15'),
(7, 3, 1, '2024-01-16'),
(8, 10, 1, '2024-01-17'),
(9, 2, 1, '2024-01-18'),
(10, 4, 1, '2024-01-19');
-- Cập nhật giá iPhone 15 Pro
UPDATE Products
SET price = 32000000
WHERE product_name = 'iPhone 15 Pro';

-- Cập nhật quantity của đơn hàng có customer_id = 1
UPDATE Orders
SET quantity = 2
WHERE customer_id = 1;
-- Xóa đơn hàng có quantity = 10
DELETE FROM Orders
WHERE quantity = 10;

-- Xóa sản phẩm "Chuot Khong Day"
DELETE FROM Products
WHERE product_name = 'Chuot Khong Day';
-- Khách hàng ở TP HCM
SELECT * FROM Customers
WHERE address = 'TP HCM';

-- Sản phẩm thuộc danh mục Dien Tu
SELECT * FROM Products
WHERE category = 'Dien Tu';

-- Sản phẩm giá > 10 triệu
SELECT * FROM Products
WHERE price > 10000000;

-- Khách hàng có tên chứa chữ "Dung"
SELECT * FROM Customers
WHERE customer_name LIKE '%Dung%';

-- 5 đơn hàng gần nhất
SELECT * FROM Orders
ORDER BY order_date DESC
LIMIT 5;
-- Lấy tên khách hàng, tên sản phẩm, số lượng, ngày đặt
SELECT c.customer_name, p.product_name, o.quantity, o.order_date
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Products p ON o.product_id = p.product_id;

-- Tên sản phẩm và giá mà Nguyen Van An đã đặt
SELECT p.product_name, p.price
FROM Orders o
JOIN Products p ON o.product_id = p.product_id
JOIN Customers c ON o.customer_id = c.customer_id
WHERE c.customer_name = 'Nguyen Van An';

-- Tên khách hàng và tổng tiền đơn hàng
SELECT c.customer_name,
       (o.quantity * p.price) AS TotalAmount
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Products p ON o.product_id = p.product_id;

-- Sản phẩm chưa có ai mua
SELECT *
FROM Products
WHERE product_id NOT IN (SELECT product_id FROM Orders);
-- Thống kê số lượng khách hàng theo từng tỉnh/thành
SELECT address, COUNT(*) AS SoLuongKhach
FROM Customers
GROUP BY address;

-- Thống kê số lượng sản phẩm theo từng danh mục
SELECT category, COUNT(*) AS SoLuongSanPham
FROM Products
GROUP BY category;

-- Những tỉnh/thành có từ 2 khách hàng trở lên
SELECT address, COUNT(*) AS SoLuong
FROM Customers
GROUP BY address
HAVING COUNT(*) >= 2;












