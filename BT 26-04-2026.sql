CREATE DATABASE db_26042026;
USE db_26042026;

CREATE TABLE Categories (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Products (
	product_id VARCHAR(10) PRIMARY KEY,
	product_name VARCHAR(100) NOT NULL,
    price DECIMAL(18, 2) NOT NULL,
    stock INT NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories (category_id)
);

CREATE TABLE Customers (
	customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    address VARCHAR(255) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    email VARCHAR(50) NOT NULL
);

CREATE TABLE Orders (
	order_id VARCHAR(10) PRIMARY KEY,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers (customer_id)
);

CREATE TABLE Order_details (
	order_id VARCHAR(10),
    product_id VARCHAR(10),
    quantity INT NOT NULL CHECK(quantity > 0),
    total_price DECIMAL(18, 2),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders (order_id),
    FOREIGN KEY (product_id) REFERENCES Products (product_id)
);

INSERT INTO Categories VALUES
(1, 'Nước giải khát'), 
(2, 'Bánh kẹo'), 
(3, 'Đồ gia dụng');

INSERT INTO Products VALUES
('SP01', 'Trà xanh không độ', 12000, 100, 1),
('SP02', 'Coca Cola', 10000, 50, 1),
('SP03', 'Nồi cơm điện', 850000, 20, 3),
('SP04', 'Bánh quy bơ', 60000, 10, 2),
('SP05', 'Nước tăng lực', 15000, 0, 1);

INSERT INTO Customers VALUES
(1, 'Nguyễn Văn A', 'Quận Hoàn Kiếm, Hà Nội', '0912345678', 'anv@gmail.com'),
(2, 'Trần Thị B', 'Quận 1, TP.HCM', '0988888888', 'btt@gmail.com'),
(3, 'Nguyễn Hoàng C', 'Đà Nẵng', '0905123456', 'cnh@gmail.com'),
(4, 'Phạm Minh D', 'Quận Cầu Giấy, Hà Nội', '0944556677', 'dpm@gmail.com'),
(5, 'Lê Văn E', 'Cần Thơ', '0933112233', 'elv@gmail.com');

INSERT INTO Orders VALUES
('DH01', '2026-04-20 10:30:00', 'Đã giao', 1),
('DH02', '2026-04-25 15:00:00', 'Đang xử lý', 2),
('DH03', '2026-04-26 08:20:00', 'Đã thanh toán', 4);

INSERT INTO Order_details VALUES
('DH01', 'SP01', 5, 60000),
('DH01', 'SP02', 10, 100000),
('DH02', 'SP04', 2, 120000),
('DH03', 'SP03', 1, 850000);

-- 1. Lấy danh sách các sản phẩm thuộc danh mục 'Nước giải khát' có giá bán từ 10.000đ đến 50.000đ và vẫn còn hàng trong kho.
SELECT p.product_id, p.product_name, p.price, p.stock
FROM Products AS p
INNER JOIN Categories AS cat
ON p.category_id = cat.category_id
WHERE cat.category_name = 'Nước giải khát'
	AND p.price BETWEEN 10000 AND 50000
    AND p.stock > 0;

-- 2. Tìm những khách hàng có họ là "Nguyễn" HOẶC địa chỉ ở "Hà Nội".
SELECT * FROM Customers
WHERE full_name LIKE 'Nguyễn%' OR address LIKE '%Hà Nội%';

-- 3. In ra danh sách tổng quan Đơn hàng gồm: Mã Đơn, Ngày Mua, Trạng thái và Tên Khách Hàng. Sắp xếp kết quả theo ngày mua mới nhất lên đầu.
SELECT o.order_id, o.order_date, o.status, c.full_name
FROM Orders AS o
INNER JOIN Customers AS c
ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;

-- 4. Một khách hàng gọi lên tổng đài hỏi về chi tiết hóa đơn. Hãy in ra biên lai gồm: Tên khách hàng, Ngày mua, Tên sản phẩm, Số lượng mua, Đơn giá.
SELECT c.full_name AS 'Tên khách hàng', o.order_date AS 'Ngày mua',
		p.product_name AS 'Tên sản phẩm', od.quantity AS 'Số lượng mua',
        od.total_price AS 'Đơn giá'
FROM Orders AS o
INNER JOIN Customers AS c
ON o.customer_id = c.customer_id
INNER JOIN Order_details AS od
ON o.order_id = od.order_id
INNER JOIN Products AS p
ON od.product_id = p.product_id;

-- 5. Phòng Marketing cần danh sách những khách hàng chưa từng mua bất kỳ đơn hàng nào để gửi mã giảm giá kích cầu. Lấy ra thông tin của họ.
SELECT c.customer_id, c.full_name, c.address, c.phone, c.email
FROM Customers AS c
LEFT JOIN Orders AS o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;