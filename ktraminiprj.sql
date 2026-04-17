CREATE DATABASE ShopManager;
USE ShopManager;
CREATE TABLE categories(
cateagory_id INT AUTO_INCREMENT PRIMARY KEY,
category_name VARCHAR(200) NOT NULL
);

CREATE TABLE Products(
product_id INT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR(255) NOT NULL,
price DECIMAL(15,2) NOT NULL,
stock INT NOT NULL,
category_id INT,
FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

-- Thêm dữ liệu Categories
INSERT INTO Categories (category_name)
VALUES
('Điện tử'),
('Thời trang');

-- thêm dữ liệu bảng products
INSERT INTO Products (product_name, price, stock, category_id) 
 VALUES 
('iPhone 15', 25000000, 10, 1),
('Samsung S23', 20000000, 5, 1),
('Áo sơ mi nam', 500000, 50, 2),
('Giày thể thao', 1200000, 20, 2);

-- cập nhật sản phẩm 
UPDATE Products
SET Price = 26000000 
WHERE product_name = 'iphone 15';

UPDATE Products
SET stock = stock +10 
WHERE category_id = 1 ;

-- xóa 
DELETE FROM Products WHERE product_id = 4 
and price < 1000000 ;

-- truy vấn
SELECT * FROM Products;
SELECT * FROM Products WHERE stock > 15;
SELECT * FROM Products WHERE price BETWEEN 1000000 AND 2500000 ;
SELECT * FROM Products WHERE product_name <> 'iPhone 15' AND stock > 0;
SELECT * FROM Products WHERE category_id <> 1 AND price > 500000;










