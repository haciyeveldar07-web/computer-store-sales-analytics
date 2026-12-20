CREATE DATABASE IF NOT EXISTS computer_store;
USE computer_store;

-- Məhsul cədvəli
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    brand VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL
);

-- Müştəri cədvəli
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    join_date DATE NOT NULL
);

-- Satış cədvəli
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    sale_date DATE NOT NULL,
    sale_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Məhsullar
INSERT INTO products VALUES
(1, 'Predator Helios Neo 16', 'Laptop', 'Acer', 2899.00, 5),
(2, 'ROG Strix G16', 'Laptop', 'ASUS', 3499.00, 3),
(3, 'Victus 15', 'Laptop', 'HP', 1899.00, 7),
(4, 'Legion 5', 'Laptop', 'Lenovo', 2699.00, 4),
(5, 'GeForce RTX 4070', 'Graphics Card', 'MSI', 1599.00, 6),
(6, 'GeForce RTX 4060', 'Graphics Card', 'Gigabyte', 899.00, 8),
(7, 'Radeon RX 7800 XT', 'Graphics Card', 'Sapphire', 1399.00, 4),
(8, 'Core i7-14700K', 'Processor', 'Intel', 999.00, 10),
(9, 'Ryzen 7 7800X3D', 'Processor', 'AMD', 1099.00, 9),
(10, 'B760 Gaming Plus', 'Motherboard', 'MSI', 429.00, 12),
(11, 'B650 Aorus Elite', 'Motherboard', 'Gigabyte', 499.00, 7),
(12, 'DDR5 32GB 6000MHz', 'RAM', 'Kingston', 249.00, 15),
(13, 'DDR5 16GB 5600MHz', 'RAM', 'Corsair', 139.00, 20),
(14, 'NVMe SSD 1TB', 'Storage', 'Samsung', 189.00, 18),
(15, 'NVMe SSD 2TB', 'Storage', 'WD', 299.00, 11),
(16, '27-inch QHD 180Hz', 'Monitor', 'Xiaomi', 499.00, 8),
(17, '24-inch FHD 165Hz', 'Monitor', 'AOC', 279.00, 10),
(18, 'Mechanical Keyboard', 'Accessories', 'Logitech', 159.00, 14),
(19, 'Gaming Mouse', 'Accessories', 'Razer', 89.00, 25),
(20, '750W Gold PSU', 'Power Supply', 'Corsair', 229.00, 9);

-- Müştərilər
INSERT INTO customers VALUES
(1, 'Ali Mammadov', 'Baku', '2025-01-12'),
(2, 'Aysel Karimova', 'Sumqayit', '2025-02-05'),
(3, 'Murad Hasanov', 'Baku', '2025-02-18'),
(4, 'Leyla Aliyeva', 'Ganja', '2025-03-11'),
(5, 'Rashad Ibrahimov', 'Baku', '2025-04-02'),
(6, 'Nigar Huseynova', 'Shaki', '2025-04-19'),
(7, 'Orkhan Safarov', 'Sumqayit', '2025-05-07'),
(8, 'Sabina Ismayilova', 'Baku', '2025-06-15'),
(9, 'Tural Abdullayev', 'Ganja', '2025-07-03'),
(10, 'Gunel Ahmadova', 'Baku', '2025-08-21'),
(11, 'Elvin Jafarov', 'Mingachevir', '2025-09-09'),
(12, 'Farid Nabiyev', 'Baku', '2025-10-14');

-- Satışlar
INSERT INTO sales VALUES
(1, 1, 1, 1, 2899.00, '2025-01-15', 'Completed'),
(2, 2, 16, 1, 499.00, '2025-02-08', 'Completed'),
(3, 3, 5, 1, 1599.00, '2025-02-20', 'Completed'),
(4, 4, 3, 1, 1899.00, '2025-03-14', 'Completed'),
(5, 5, 12, 2, 249.00, '2025-04-05', 'Completed'),
(6, 6, 19, 1, 89.00, '2025-04-22', 'Completed'),
(7, 7, 4, 1, 2699.00, '2025-05-10', 'Completed'),
(8, 8, 17, 2, 279.00, '2025-06-18', 'Completed'),
(9, 9, 8, 1, 999.00, '2025-07-06', 'Completed'),
(10, 10, 14, 1, 189.00, '2025-08-24', 'Completed'),
(11, 1, 18, 1, 159.00, '2025-09-12', 'Completed'),
(12, 2, 9, 1, 1099.00, '2025-10-17', 'Completed'),
(13, 3, 6, 1, 899.00, '2025-11-03', 'Completed'),
(14, 4, 10, 1, 429.00, '2025-11-19', 'Completed'),
(15, 5, 15, 1, 299.00, '2025-12-02', 'Completed'),
(16, 6, 2, 1, 3499.00, '2025-12-11', 'Pending'),
(17, 7, 13, 2, 139.00, '2025-12-15', 'Completed'),
(18, 8, 7, 1, 1399.00, '2025-12-20', 'Cancelled'),
(19, 9, 20, 1, 229.00, '2026-01-08', 'Completed'),
(20, 10, 11, 1, 499.00, '2026-01-16', 'Completed'),
(21, 11, 5, 1, 1599.00, '2026-02-04', 'Completed'),
(22, 12, 16, 1, 499.00, '2026-02-12', 'Completed'),
(23, 1, 3, 1, 1899.00, '2026-03-01', 'Completed'),
(24, 2, 19, 2, 89.00, '2026-03-09', 'Completed'),
(25, 3, 12, 1, 249.00, '2026-04-06', 'Pending'),
(26, 4, 1, 1, 2899.00, '2026-04-18', 'Completed'),
(27, 5, 14, 2, 189.00, '2026-05-02', 'Completed'),
(28, 6, 17, 1, 279.00, '2026-05-14', 'Completed'),
(29, 7, 8, 1, 999.00, '2026-06-07', 'Completed'),
(30, 8, 18, 2, 159.00, '2026-06-21', 'Completed'),
(31, 9, 4, 1, 2699.00, '2026-07-05', 'Completed'),
(32, 10, 6, 1, 899.00, '2026-07-19', 'Completed'),
(33, 11, 15, 1, 299.00, '2026-08-03', 'Completed'),
(34, 12, 2, 1, 3499.00, '2026-08-17', 'Pending'),
(35, 1, 13, 3, 139.00, '2026-09-01', 'Completed'),
(36, 2, 10, 1, 429.00, '2026-09-12', 'Completed'),
(37, 3, 7, 1, 1399.00, '2026-10-04', 'Completed'),
(38, 4, 20, 1, 229.00, '2026-10-16', 'Completed'),
(39, 5, 9, 1, 1099.00, '2026-11-08', 'Completed'),
(40, 6, 5, 1, 1599.00, '2026-11-22', 'Completed');

-- 1. Ümumi satış sayı
SELECT COUNT(*) AS total_sales
FROM sales;

-- 2. Satış statuslarına görə bölgü
SELECT sale_status, COUNT(*) AS sales_count
FROM sales
GROUP BY sale_status
ORDER BY sales_count DESC;

-- 3. Kateqoriyalar üzrə satılan məhsul sayı
SELECT p.category, SUM(s.quantity) AS items_sold
FROM sales s
JOIN products p ON s.product_id = p.product_id
WHERE s.sale_status = 'Completed'
GROUP BY p.category
ORDER BY items_sold DESC;

-- 4. Kateqoriyalar üzrə ümumi gəlir
SELECT p.category, SUM(s.quantity * s.unit_price) AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
WHERE s.sale_status = 'Completed'
GROUP BY p.category
ORDER BY total_revenue DESC;

-- 5. Ən çox satılan məhsul
SELECT p.product_name, SUM(s.quantity) AS units_sold
FROM sales s
JOIN products p ON s.product_id = p.product_id
WHERE s.sale_status = 'Completed'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC
LIMIT 1;

-- 6. Orta məhsul qiyməti
SELECT AVG(price) AS average_product_price
FROM products;

-- 7. Ən bahalı və ən ucuz məhsul
SELECT MAX(price) AS highest_price, MIN(price) AS lowest_price
FROM products;

-- 8. Aylar üzrə satış gəliri
SELECT YEAR(sale_date) AS sale_year, MONTH(sale_date) AS sale_month,
       SUM(quantity * unit_price) AS monthly_revenue
FROM sales
WHERE sale_status = 'Completed'
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY sale_year, sale_month;

-- 9. Şəhərlər üzrə müştəri sayı
SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
ORDER BY customer_count DESC;

-- 10. Hər müştərinin tamamlanmış sifarişlərinin sayı və xərci
SELECT c.customer_name, COUNT(s.sale_id) AS order_count,
       SUM(s.quantity * s.unit_price) AS total_spent
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_status = 'Completed'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;

-- 11. Stoku 10-dan az olan məhsullar
SELECT product_name, category, stock
FROM products
WHERE stock < 10
ORDER BY stock ASC;

-- 12. Orta qiymətdən baha olan məhsullar
SELECT product_name, brand, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- 13. Müəyyən qiymət aralığındakı monitorlar və aksesuarlar
SELECT product_name, category, price
FROM products
WHERE category IN ('Monitor', 'Accessories')
  AND price BETWEEN 80 AND 500
ORDER BY price;

-- 14. Adında "Gaming" sözü olan məhsullar
SELECT product_name, brand, price
FROM products
WHERE product_name LIKE '%Gaming%'
ORDER BY price DESC;
