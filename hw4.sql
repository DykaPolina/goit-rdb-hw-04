-- 1. DDL — створення БД та таблиць

CREATE DATABASE IF NOT EXISTS LibraryManagement;
USE LibraryManagement;

-- 1.b authors
CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(255) NOT NULL
);

-- 1.c genres
CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(255) NOT NULL
);

-- 1.d books
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    publication_year YEAR,
    author_id INT,
    genre_id INT,
    CONSTRAINT fk_books_authors FOREIGN KEY (author_id) REFERENCES authors(author_id),
    CONSTRAINT fk_books_genres FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

-- 1.e users
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255),
    email VARCHAR(255)
);

-- 1.f borrowed_books
CREATE TABLE borrowed_books (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    user_id INT,
    borrow_date DATE,
    return_date DATE,
    CONSTRAINT fk_borrowed_books_books FOREIGN KEY (book_id) REFERENCES books(book_id),
    CONSTRAINT fk_borrowed_books_users FOREIGN KEY (user_id) REFERENCES users(user_id)
);


-- 2. DML — наповнення даними

INSERT INTO authors (author_name)
VALUES 
    ('George Orwell'),
    ('J. K. Rowling');

INSERT INTO genres (genre_name)
VALUES
    ('Dystopian'),
    ('Fantasy');

INSERT INTO books (title, publication_year, author_id, genre_id)
VALUES
    ('1984', 1949, 1, 1),
    ('Harry Potter and the Philosopher''s Stone', 1997, 2, 2);

INSERT INTO users (username, email)
VALUES
    ('polina', 'polina@example.com'),
    ('kirilo', 'kirilo@example.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date)
VALUES
    (1, 1, '2025-11-01', '2025-11-15'),
    (2, 2, '2025-11-05', NULL);

-- 3. JOIN усіх таблиць з Теми 3

USE goit_rdb_hw_03;

SELECT
    order_details.id AS order_details_id,
    orders.id AS order_id,
    orders.date AS order_date,
    customers.name AS customer_name,
    employees.first_name AS employee_first_name,
    employees.last_name AS employee_last_name,
    products.name AS product_name,
    categories.name AS category_name,
    shippers.name AS shipper_name,
    suppliers.name AS supplier_name,
    order_details.quantity,
    products.price
FROM order_details
INNER JOIN orders
    ON order_details.order_id = orders.id
INNER JOIN customers
    ON orders.customer_id = customers.id
INNER JOIN employees
    ON orders.employee_id = employees.employee_id
INNER JOIN products
    ON order_details.product_id = products.id
INNER JOIN categories
    ON products.category_id = categories.id
INNER JOIN shippers
    ON orders.shipper_id = shippers.id
INNER JOIN suppliers
    ON products.supplier_id = suppliers.id;


-- 4. Складні запити

-- 4.1. Порахувати кількість рядків (COUNT)
SELECT COUNT(*) AS total_rows
FROM order_details
INNER JOIN orders        ON order_details.order_id = orders.id
INNER JOIN customers     ON orders.customer_id = customers.id
INNER JOIN employees     ON orders.employee_id = employees.employee_id
INNER JOIN products      ON order_details.product_id = products.id
INNER JOIN categories    ON products.category_id = categories.id
INNER JOIN shippers      ON orders.shipper_id = shippers.id
INNER JOIN suppliers     ON products.supplier_id = suppliers.id;


-- 4.2. Змінити INNER на LEFT/RIGHT та визначити різницю
SELECT COUNT(*) AS total_rows_left
FROM order_details
INNER JOIN orders        ON order_details.order_id = orders.id
INNER JOIN customers     ON orders.customer_id = customers.id
INNER JOIN employees     ON orders.employee_id = employees.employee_id
INNER JOIN products      ON order_details.product_id = products.id
INNER JOIN categories    ON products.category_id = categories.id
INNER JOIN shippers      ON orders.shipper_id = shippers.id
LEFT JOIN suppliers      ON products.supplier_id = suppliers.id;


-- 4.3. Обрати рядки, де employee_id > 3 та <= 10
SELECT
    order_details.id AS order_details_id,
    orders.id AS order_id,
    orders.date AS order_date,
    customers.name AS customer_name,
    employees.first_name AS employee_first_name,
    employees.last_name AS employee_last_name,
    products.name AS product_name,
    categories.name AS category_name,
    shippers.name AS shipper_name,
    suppliers.name AS supplier_name,
    order_details.quantity,
    products.price
FROM order_details
INNER JOIN orders        ON order_details.order_id = orders.id
INNER JOIN customers     ON orders.customer_id = customers.id
INNER JOIN employees     ON orders.employee_id = employees.employee_id
INNER JOIN products      ON order_details.product_id = products.id
INNER JOIN categories    ON products.category_id = categories.id
INNER JOIN shippers      ON orders.shipper_id = shippers.id
INNER JOIN suppliers     ON products.supplier_id = suppliers.id
WHERE employees.employee_id > 3
  AND employees.employee_id <= 10;

--або простіше якщо не на основі запита з пункту 3
SELECT
    order_details.*,
    orders.employee_id
FROM order_details
INNER JOIN orders        ON order_details.order_id = orders.id
INNER JOIN employees     ON orders.employee_id = employees.employee_id
WHERE employees.employee_id > 3
  AND employees.employee_id <= 10;


-- 4.4. Групування за категорією: COUNT + AVG(quantity)
SELECT
    categories.name AS category_name,
    COUNT(*) AS rows_count,
    AVG(order_details.quantity) AS avg_quantity
FROM order_details
INNER JOIN products      ON order_details.product_id = products.id
INNER JOIN categories    ON products.category_id = categories.id
GROUP BY categories.name;


-- 4.5. HAVING avg_quantity > 21
SELECT
    categories.name AS category_name,
    COUNT(*) AS rows_count,
    AVG(order_details.quantity) AS avg_quantity
FROM order_details
INNER JOIN products      ON order_details.product_id = products.id
INNER JOIN categories    ON products.category_id = categories.id
GROUP BY categories.name
HAVING AVG(order_details.quantity) > 21;


-- 4.6. ORDER BY rows_count DESC
SELECT
    categories.name AS category_name,
    COUNT(*) AS rows_count
FROM order_details
INNER JOIN products      ON order_details.product_id = products.id
INNER JOIN categories    ON products.category_id = categories.id
GROUP BY categories.name
ORDER BY rows_count DESC;


-- 4.7. LIMIT 4 OFFSET 1
SELECT
    categories.name AS category_name,
    COUNT(*) AS rows_count
FROM order_details
INNER JOIN products      ON order_details.product_id = products.id
INNER JOIN categories    ON products.category_id = categories.id
GROUP BY categories.name
ORDER BY rows_count DESC
LIMIT 4 OFFSET 1;

