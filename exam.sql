create database category_db;
use category_db;

create table Category (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    descriptions VARCHAR(255)
);
create table Book (
	book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    statuss INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL(10,2),
    category_id	INT,
    foreign key (category_id) references Category(category_id)
);

create table BookOrder (
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    book_id INT,
    FOREIGN KEY (book_id) references Book(book_id),
    order_date DATE DEFAULT (CURRENT_DATE),
    delivery_date DATE,
    FOREIGN KEY (book_id) REFERENCES Book(book_id) ON DELETE CASCADE
);


alter table Book
add column author_name VARCHAR(100) NOT NULL;

alter table BookOrder 
change customer_name customer_name VARCHAR(200) not null;

alter table BookOrder
add constraint ck_date check(delivery_date >= order_date);

INSERT INTO Category (category_id, category_name, descriptions)
values
	(1, 'IT & Tech', 'Sách lập trình'),
    (2, 'Business', 'Sách kinh doanh'),
    (3, 'Novel', 'Tiểu thuyết');
    

INSERT INTO Book
(book_id, title, statuss, publish_date, price, category_id, author_name)
VALUES
	(1, 'Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
	(2, 'Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
	(3, 'JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
	(4, 'Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');
    
INSERT INTO BookOrder
(order_id, customer_name, book_id, order_date, delivery_date)
VALUES
	(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
	(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
	(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);
    
update Book
set price = price + 50000 where category_id = 1;

update BookOrder
set delivery_date = '2025-12-31' where delivery_date is null and order_id > 0;

DELETE FROM BookOrder
WHERE order_date < '2025-02-01' and order_id > 0 ;

SELECT title,author_name,
case 
	WHEN STATUSS = 1 THEN 'CÒN HÀNG'
    WHEN STATUSS = 0 THEN 'HẾT HÀNG'
end as status_name
from Book;

SELECT UPPER(title ) FROM Book;

SELECT b.title, b.price, c.category_name
FROM Book b
INNER JOIN Category c ON b.category_id = c.category_id;

SELECT b.title, b.price, c.category_name
FROM Book b
INNER JOIN Category c ON b.category_id = c.category_id
ORDER BY b.price DESC
LIMIT 2;

SELECT c.category_name, COUNT(b.book_id) AS total_books
FROM Category c
INNER JOIN Book b ON c.category_id = b.category_id
GROUP BY c.category_name
HAVING COUNT(b.book_id) >= 2;

SELECT title, author_name, price
FROM Book
WHERE price > (SELECT AVG(price) FROM Book);



