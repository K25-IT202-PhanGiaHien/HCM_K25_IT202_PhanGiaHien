
CREATE DATABASE BookStoreDB;
USE BookStoreDB;

CREATE TABLE Category (
    category_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE Book (
    book_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    title VARCHAR(150) NOT NULL,
    status INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE BookOrder (
    order_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    book_id INT,
    order_date DATE DEFAULT (CURRENT_DATE),
    delivery_date DATE,
    FOREIGN KEY (book_id) REFERENCES Book(book_id) ON DELETE CASCADE
);

ALTER TABLE Book ADD author_name VARCHAR(100) NOT NULL;
ALTER TABLE BookOrder MODIFY customer_name VARCHAR(200);
ALTER TABLE BookOrder ADD CONSTRAINT chk_delivery CHECK (delivery_date >= order_date);


INSERT INTO Category (category_id, category_name, description) VALUES
(1, 'IT & Tech', 'Sách lập trình'),
(2, 'Business', 'Sách kinh doanh'),
(3, 'Novel', 'Tiểu thuyết');

INSERT INTO Book (book_id, title, status, publish_date, price, category_id, author_name) VALUES
(1, 'Clean Code', 1, '2020-05-10', 50000, 1, 'Robert C. Martin'),
(2, 'Đắc Nhân Tâm', 0, '2018-08-20', 15000, 2, 'Dale Carnegie'),
(3, 'JavaScript Nâng cao', 1, '2023-01-15', 35000, 1, 'Kyle Simpson'),
(4, 'Nhà Giả Kim', 0, '2015-11-25', 12000, 3, 'Paulo Coelho');

INSERT INTO BookOrder (order_id, customer_name, book_id, order_date, delivery_date) VALUES
(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

 SET SQL_SAFE_UPDATES = 0;

UPDATE Book SET price = price + 50000 WHERE category_id = 1;
UPDATE BookOrder SET delivery_date = '2025-12-31' WHERE delivery_date IS NULL;

DELETE FROM BookOrder WHERE order_date < '2025-02-01';

SELECT title, author_name,
       CASE WHEN status = 1 THEN 'Còn hàng' ELSE 'Hết hàng' END AS status_name
FROM Book;

SELECT UPPER(title) AS title_upper, YEAR(publish_date) AS publish_year
FROM Book;

SELECT b.title, b.price, c.category_name
FROM Book b
INNER JOIN Category c ON b.category_id = c.category_id;

SELECT title, price
FROM Book
ORDER BY price DESC
LIMIT 2;

SELECT c.category_name, COUNT(b.book_id) AS num_books
FROM Book b
INNER JOIN Category c ON b.category_id = c.category_id
GROUP BY c.category_name
HAVING COUNT(b.book_id) >= 2;

SELECT title, price
FROM Book
WHERE price > (SELECT AVG(price) FROM Book);

SELECT book_id, title, author_name
FROM Book
WHERE book_id IN (SELECT book_id FROM BookOrder);

SELECT title, price, category_id
FROM Book b
WHERE price = (
    SELECT MAX(price)
    FROM Book
    WHERE category_id = b.category_id
);