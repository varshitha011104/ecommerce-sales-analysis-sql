CREATE DATABASE ecommerce_analysis;
USE ecommerce_analysis;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    signup_date DATE
);
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(150),
    category_id INT,
    price DECIMAL(10,2),
    cost DECIMAL(10,2),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    discount DECIMAL(5,2),
    order_status VARCHAR(30),
    payment_method VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO customers VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'Bengaluru', 'Karnataka', 'India', '2024-01-15'),
(2, 'Priya Reddy', 'priya@gmail.com', 'Hyderabad', 'Telangana', 'India', '2024-02-10'),
(3, 'Arjun Kumar', 'arjun@gmail.com', 'Chennai', 'Tamil Nadu', 'India', '2024-02-20'),
(4, 'Sneha Rao', 'sneha@gmail.com', 'Mumbai', 'Maharashtra', 'India', '2024-03-05'),
(5, 'Kiran Patel', 'kiran@gmail.com', 'Ahmedabad', 'Gujarat', 'India', '2024-03-15'),
(6, 'Ananya Singh', 'ananya@gmail.com', 'Delhi', 'Delhi', 'India', '2024-04-01'),
(7, 'Vikram Das', 'vikram@gmail.com', 'Kolkata', 'West Bengal', 'India', '2024-04-10'),
(8, 'Meera Nair', 'meera@gmail.com', 'Kochi', 'Kerala', 'India', '2024-05-01'),
(9, 'Rohit Verma', 'rohit@gmail.com', 'Pune', 'Maharashtra', 'India', '2024-05-20'),
(10, 'Divya Shah', 'divya@gmail.com', 'Surat', 'Gujarat', 'India', '2024-06-05');
INSERT INTO categories VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Home & Kitchen'),
(4, 'Books'),
(5, 'Sports');
INSERT INTO products VALUES
(101, 'Laptop', 1, 65000, 52000),
(102, 'Smartphone', 1, 30000, 24000),
(103, 'Headphones', 1, 2500, 1500),
(104, 'T-Shirt', 2, 800, 450),
(105, 'Jeans', 2, 1800, 1000),
(106, 'Running Shoes', 5, 3500, 2200),
(107, 'Cookware Set', 3, 4500, 3000),
(108, 'Coffee Maker', 3, 6000, 4200),
(109, 'SQL Book', 4, 700, 400),
(110, 'Python Book', 4, 900, 550);
INSERT INTO orders VALUES
(1001, 1, 101, '2024-01-20', 1, 0.05, 'Delivered', 'UPI'),
(1002, 2, 102, '2024-01-25', 1, 0.10, 'Delivered', 'Credit Card'),
(1003, 3, 103, '2024-02-05', 2, 0.05, 'Delivered', 'UPI'),
(1004, 4, 104, '2024-02-15', 3, 0.00, 'Delivered', 'Debit Card'),
(1005, 5, 105, '2024-02-20', 2, 0.10, 'Delivered', 'UPI'),
(1006, 1, 106, '2024-03-01', 1, 0.05, 'Delivered', 'Credit Card'),
(1007, 6, 107, '2024-03-10', 1, 0.15, 'Delivered', 'UPI'),
(1008, 7, 108, '2024-03-18', 1, 0.05, 'Cancelled', 'Credit Card'),
(1009, 8, 109, '2024-04-02', 3, 0.00, 'Delivered', 'UPI'),
(1010, 9, 110, '2024-04-15', 2, 0.10, 'Delivered', 'Debit Card'),
(1011, 2, 101, '2024-04-20', 1, 0.05, 'Delivered', 'Credit Card'),
(1012, 3, 102, '2024-05-05', 1, 0.10, 'Delivered', 'UPI'),
(1013, 4, 103, '2024-05-15', 2, 0.00, 'Delivered', 'Debit Card'),
(1014, 5, 106, '2024-05-25', 2, 0.05, 'Delivered', 'UPI'),
(1015, 6, 107, '2024-06-01', 1, 0.10, 'Delivered', 'Credit Card'),
(1016, 7, 108, '2024-06-10', 2, 0.05, 'Delivered', 'UPI'),
(1017, 8, 109, '2024-06-20', 4, 0.00, 'Delivered', 'Debit Card'),
(1018, 9, 110, '2024-07-05', 2, 0.10, 'Delivered', 'UPI'),
(1019, 10, 104, '2024-07-15', 3, 0.05, 'Delivered', 'Credit Card'),
(1020, 1, 105, '2024-07-25', 1, 0.00, 'Delivered', 'UPI'),
(1021, 2, 106, '2024-08-05', 2, 0.05, 'Delivered', 'UPI'),
(1022, 3, 101, '2024-08-15', 1, 0.10, 'Delivered', 'Credit Card'),
(1023, 4, 102, '2024-08-20', 1, 0.05, 'Delivered', 'Debit Card'),
(1024, 5, 103, '2024-09-01', 3, 0.00, 'Delivered', 'UPI'),
(1025, 6, 107, '2024-09-10', 1, 0.10, 'Delivered', 'Credit Card'),
(1026, 7, 108, '2024-09-20', 1, 0.05, 'Cancelled', 'UPI'),
(1027, 8, 109, '2024-10-05', 2, 0.00, 'Delivered', 'UPI'),
(1028, 9, 110, '2024-10-15', 3, 0.10, 'Delivered', 'Credit Card'),
(1029, 10, 104, '2024-11-01', 2, 0.05, 'Delivered', 'Debit Card'),
(1030, 1, 101, '2024-11-15', 1, 0.10, 'Delivered', 'UPI'),
(1031, 2, 102, '2024-11-25', 1, 0.05, 'Delivered', 'Credit Card'),
(1032, 3, 106, '2024-12-01', 2, 0.00, 'Delivered', 'UPI'),
(1033, 4, 107, '2024-12-10', 1, 0.10, 'Delivered', 'Debit Card'),
(1034, 5, 108, '2024-12-15', 1, 0.05, 'Delivered', 'UPI');
SELECT COUNT(*) AS total_customers
FROM customers;
SELECT COUNT(*) AS total_products
FROM products;
SELECT COUNT(*) AS total_orders
FROM orders;
SELECT
    COUNT(*) AS total_rows,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(product_id IS NULL) AS missing_product_id,
    SUM(order_date IS NULL) AS missing_order_date,
    SUM(quantity IS NULL) AS missing_quantity
FROM orders;
SELECT order_id, COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;
SELECT
    ROUND(SUM(p.price * o.quantity * (1 - o.discount)), 2) AS total_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered';
SELECT COUNT(*) AS total_orders
FROM orders
WHERE order_status = 'Delivered';
SELECT SUM(quantity) AS total_units_sold
FROM orders
WHERE order_status = 'Delivered';
SELECT
    ROUND(
        SUM(p.price * o.quantity * (1 - o.discount))
        / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered';
SELECT
    ROUND(
        SUM(
            ((p.price - p.cost) * o.quantity)
            - (p.price * o.quantity * o.discount)
        ),
        2
    ) AS total_profit
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered';
SELECT
    p.product_name,
    SUM(o.quantity) AS units_sold
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC;
SELECT
    p.product_name,
    ROUND(
        SUM(p.price * o.quantity * (1 - o.discount)),
        2
    ) AS revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC;
SELECT
    c.category_name,
    SUM(o.quantity) AS units_sold,
    ROUND(
        SUM(p.price * o.quantity * (1 - o.discount)),
        2
    ) AS revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
JOIN categories c
    ON p.category_id = c.category_id
WHERE o.order_status = 'Delivered'
GROUP BY c.category_id, c.category_name
ORDER BY revenue DESC;
SELECT
    c.customer_id,
    c.customer_name,
    ROUND(
        SUM(p.price * o.quantity * (1 - o.discount)),
        2
    ) AS total_spent
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN products p
    ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS number_of_orders
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY number_of_orders DESC;
SELECT
    YEAR(o.order_date) AS year,
    MONTH(o.order_date) AS month,
    ROUND(
        SUM(p.price * o.quantity * (1 - o.discount)),
        2
    ) AS revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY YEAR(o.order_date), MONTH(o.order_date)
ORDER BY year, month;
SELECT
    c.state,
    ROUND(
        SUM(p.price * o.quantity * (1 - o.discount)),
        2
    ) AS revenue
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN products p
    ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY c.state
ORDER BY revenue DESC;
SELECT
    payment_method,
    COUNT(*) AS orders,
    ROUND(
        SUM(p.price * o.quantity * (1 - o.discount)),
        2
    ) AS revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY payment_method
ORDER BY revenue DESC;
SELECT
    COUNT(*) AS cancelled_orders
FROM orders
WHERE order_status = 'Cancelled';
SELECT
    c.customer_name,
    ROUND(
        SUM(p.price * o.quantity * (1 - o.discount)),
        2
    ) AS total_spent,
    CASE
        WHEN SUM(p.price * o.quantity * (1 - o.discount)) >= 50000
            THEN 'High Value'
        WHEN SUM(p.price * o.quantity * (1 - o.discount)) >= 20000
            THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN products p
    ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;
WITH product_sales AS (
    SELECT
        c.category_name,
        p.product_name,
        SUM(o.quantity) AS units_sold
    FROM orders o
    JOIN products p
        ON o.product_id = p.product_id
    JOIN categories c
        ON p.category_id = c.category_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.category_name, p.product_id, p.product_name
),

ranked_products AS (
    SELECT
        category_name,
        product_name,
        units_sold,
        RANK() OVER (
            PARTITION BY category_name
            ORDER BY units_sold DESC
        ) AS product_rank
    FROM product_sales
)

SELECT *
FROM ranked_products
WHERE product_rank <= 3;
SELECT
    p.product_name,
    SUM(o.quantity) AS units_sold,
    RANK() OVER (
        ORDER BY SUM(o.quantity) DESC
    ) AS sales_rank
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name;
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        SUM(p.price * o.quantity * (1 - o.discount)) AS revenue
    FROM orders o
    JOIN products p
        ON o.product_id = p.product_id
    WHERE o.order_status = 'Delivered'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)

SELECT
    month,
    ROUND(revenue, 2) AS monthly_revenue,
    ROUND(
        SUM(revenue) OVER (
            ORDER BY month
        ),
        2
    ) AS cumulative_revenue
FROM monthly_sales
ORDER BY month;
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        SUM(p.price * o.quantity * (1 - o.discount)) AS revenue
    FROM orders o
    JOIN products p
        ON o.product_id = p.product_id
    WHERE o.order_status = 'Delivered'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
),

previous_month AS (
    SELECT
        month,
        revenue,
        LAG(revenue) OVER (
            ORDER BY month
        ) AS previous_revenue
    FROM monthly_sales
)

SELECT
    month,
    ROUND(revenue, 2) AS revenue,
    ROUND(previous_revenue, 2) AS previous_month_revenue,
    ROUND(
        100 * (revenue - previous_revenue)
        / NULLIF(previous_revenue, 0),
        2
    ) AS growth_percentage
FROM previous_month
ORDER BY month;
SELECT
    p.product_name,
    ROUND(
        SUM(
            ((p.price - p.cost) * o.quantity)
            - (p.price * o.quantity * o.discount)
        ),
        2
    ) AS profit,

    ROUND(
        100 *
        SUM(
            ((p.price - p.cost) * o.quantity)
            - (p.price * o.quantity * o.discount)
        )
        /
        NULLIF(
            SUM(p.price * o.quantity * (1 - o.discount)),
            0
        ),
        2
    ) AS profit_margin_percentage

FROM orders o
JOIN products p
    ON o.product_id = p.product_id

WHERE o.order_status = 'Delivered'

GROUP BY p.product_id, p.product_name

ORDER BY profit_margin_percentage DESC;
SELECT
    customer_name,
    total_spent
FROM (
    SELECT
        c.customer_name,
        SUM(
            p.price * o.quantity * (1 - o.discount)
        ) AS total_spent
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN products p
        ON o.product_id = p.product_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id, c.customer_name
) customer_sales

WHERE total_spent > (
    SELECT AVG(total_spent)
    FROM (
        SELECT
            SUM(
                p.price * o.quantity * (1 - o.discount)
            ) AS total_spent
        FROM orders o
        JOIN products p
            ON o.product_id = p.product_id
        WHERE o.order_status = 'Delivered'
        GROUP BY o.customer_id
    ) avg_sales
);