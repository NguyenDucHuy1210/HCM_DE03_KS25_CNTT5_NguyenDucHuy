CREATE DATABASE MechKeyStore;
USE MechKeyStore;

CREATE TABLE Product (
    Product_id INT AUTO_INCREMENT PRIMARY KEY,
    Product_name VARCHAR(100) NOT NULL,
    Product_brand VARCHAR(100) NOT NULL,
    price DECIMAL(15,2) CHECK (price >= 0),
    quantity INT CHECK (quantity >= 0)
);


CREATE TABLE Customer(
    Customer_id INT AUTO_INCREMENT PRIMARY KEY,
    Customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone CHAR(11) NOT NULL,
    address VARCHAR(100) NOT NULL
);


CREATE TABLE Orders(
    Orders_id INT AUTO_INCREMENT PRIMARY KEY,
    Customer_id INT,
    booking_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(15,2) CHECK (total_amount >= 0),
    FOREIGN KEY (Customer_id) REFERENCES Customer(Customer_id)
);


CREATE TABLE Order_Detail(
    Orders_id INT,
    Product_id INT,
    Purchase_quantity INT CHECK (Purchase_quantity >= 0),
    sell DECIMAL(15,2) CHECK (sell >= 0),
    PRIMARY KEY (Orders_id, Product_id),
    FOREIGN KEY (Orders_id) REFERENCES Orders(Orders_id),
    FOREIGN KEY (Product_id) REFERENCES Product(Product_id)
);


INSERT INTO Product (Product_name, Product_brand, price, quantity)
VALUES
('ASUS TUF 15','Aula',16000000,13),
('MSI B12','MSI',27000000,23),
('REDMI NOTE 15','Xiaomi',5500000,3),
('OPPO A37','Aula',2600000,13),
('IPHONE 17','Apple',25000000,22);


INSERT INTO Customer (Customer_name, email, phone, address)
VALUES
('Phúc','phuc@gmail.com','0987654321','Hà Nội'),
('Hưng','hung@gmail.com','0897563412','TPHCM'),
('Lộc','loc@gmail.com','0895674321','Đắk Nông'),
('Nam','nam@gmail.com','0997654387','Đắk Lắk'),
('Nhiệm','nhiem@gmail.com','0912345678','Lâm Đồng');


INSERT INTO Orders (Customer_id, booking_time, total_amount)
VALUES
(1,'2026-05-04 13:31:40',16000000),
(2,'2026-05-01 14:31:25',36000000),
(3,'2026-04-30 15:31:24',96000000),
(4,'2026-04-08 16:31:22',1000000),
(5,'2026-05-24 17:31:23',2000000);

INSERT INTO Order_Detail (Orders_id, Product_id, Purchase_quantity, sell)
VALUES
(1,1,2,32000000),
(2,2,1,27000000),
(3,3,3,16500000),
(4,4,1,2600000),
(5,5,2,50000000);


ALTER TABLE Product 
ADD category VARCHAR(100);


ALTER TABLE Product 
CHANGE Product_brand brand VARCHAR(100);


UPDATE Product
SET price = price * 1.1
WHERE brand = 'Aula';


DELETE FROM Customer
WHERE address IS NULL;


SELECT * 
FROM Product
WHERE price BETWEEN 1000000 AND 3000000;
 
 
SELECT *
FROM Orders
WHERE MONTH(booking_time) = 4
AND YEAR(booking_time) =2026;


SELECT * 
FROM Product
WHERE brand = 'Aula';

SELECT Customer_id, total_amount
FROM Orders
WHERE total_amount >= 5000000;

SELECT *
FROM Product
WHERE quantity < 10;

-- DROP TABLE Order_Detail;
-- DROP TABLE Orders;

