CREATE DATABASE BookStoreDB;
USE BookStoreDB;

books

CREATE TABLE Categories (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE Books (
	book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    status INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL(18,2) CHECK(price > 0),
	category_id INT,
    CONSTRAINT FOREIGN KEY (category_id) REFERENCES Categories(category_id) ON DELETE CASCADE
);

CREATE TABLE BookOrder (
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    book_id INT ,
    CONSTRAINT FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE ,
    order_date DATE DEFAULT (current_date),
    delivery_date DATE 

);

ALTER TABLE Books
ADD COLUMN author_name VARCHAR(100) NOT NULL;

ALTER TABLE BookOrder
CHANGE customer_name customer_name VARCHAR(200);

ALTER TABLE BookOrder
ADD CONSTRAINT CHECK(delivery_date >= order_date);

INSERT INTO Categories (category_id, category_name, description) 
VALUES
(1, 'IT & Tech', 'Sách lập trình'),
(2, 'Business', 'Sách kinh doanh'),
(3, 'Novel', 'Tiểu thuyết');


INSERT INTO Books (book_id, title, status, publish_date, price, category_id, author_name) 
VALUES
(1, 'Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
(2, 'Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
(3, 'JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
(4, 'Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');


INSERT INTO BookOrder (order_id, customer_name, book_id, order_date, delivery_date) 
VALUES
(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

SET SQL_SAFE_UPDATES = 0;

UPDATE Books
SET price  = price + 50000
WHERE category_id = 1;



UPDATE BookOrder
SET delivery_date = '2025-12-31'
WHERE delivery_date IS NULL;

DELETE FROM BookOrder
WHERE order_date < '2025-02-01';


SELECT title, author_name, 
    CASE 
        WHEN status = 1 THEN 'Còn hàng'
        ELSE 'Hết hàng'
    END AS status_name
FROM Books;

SELECT UPPER(title) AS title_uppercase, 
TIMESTAMPDIFF(YEAR, publish_date, CURDATE()) AS years_since_published
FROM Books;

SELECT b.title, b.price, c.category_name
FROM Books b
INNER JOIN Categories c 
ON b.category_id = c.category_id;
                                                     
SELECT * 
FROM Books 
ORDER BY price DESC 
LIMIT 2;

SELECT c.category_name, COUNT(b.book_id) AS total_books
FROM Categories c
JOIN Books b 
ON c.category_id = b.category_id
GROUP BY c.category_name
HAVING COUNT(b.book_id) >= 2;

SELECT * FROM Books 
WHERE price > (SELECT AVG(price) FROM Books);

SELECT * FROM Books 
WHERE book_id IN (
    SELECT DISTINCT book_id 
    FROM BookOrder
);

SELECT *
FROM Books b1
WHERE price = (
    SELECT MAX(price)
    FROM Books b2
    WHERE b2.category_id = b1.category_id
);





