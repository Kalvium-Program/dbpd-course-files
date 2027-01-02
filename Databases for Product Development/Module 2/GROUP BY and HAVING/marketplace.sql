-- Use only in the Campus Market GROUP BY and HAVING practice database. Reruns reset the demo tables.
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS sellers;

CREATE TABLE sellers (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    city TEXT NOT NULL
);
CREATE TABLE customers (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL,
    phone TEXT,
    city TEXT NOT NULL
);
CREATE TABLE products (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    seller_id INTEGER NOT NULL REFERENCES sellers(id),
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    discount_price NUMERIC(10,2)
);
CREATE TABLE orders (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    ordered_at TIMESTAMP NOT NULL,
    status TEXT NOT NULL,
    total NUMERIC(10,2) NOT NULL
);
CREATE TABLE order_items (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL,
    price NUMERIC(10,2) NOT NULL
);

INSERT INTO sellers (name, city) VALUES
    ('Pocket Tech', 'Bengaluru'),
    ('Page Turners', 'Mumbai'),
    ('Carry Studio', 'Pune');
INSERT INTO customers (full_name, email, phone, city) VALUES
    ('Ira Shah', 'ira@example.com', '98450 11111', 'Bengaluru'),
    ('Dev Menon', 'dev@example.com', '98450 22222', 'Chennai'),
    ('Riya Das', 'riya@example.com', NULL, 'Pune'),
    ('Kabir Rao', 'kabir@example.com', '98450 44444', 'Mumbai'),
    ('Neha Iyer', 'neha@example.com', NULL, 'Mumbai'),
    ('Zoya Khan', 'zoya@example.com', '98450 66666', 'Delhi'),
    ('Aman Verma', 'aman@example.com', NULL, 'Jaipur');
INSERT INTO products (seller_id, name, category, price, discount_price) VALUES
    (1, 'Phone charger', 'Electronics', 799, 699),
    (1, 'Phone stand', 'Electronics', 499, NULL),
    (1, 'Earbuds', 'Electronics', 1299, 1099),
    (2, 'SQL Pocket Guide', 'Books', 699, NULL),
    (2, 'Database Sketchbook', 'Books', 500, NULL),
    (3, 'Campus bag', 'Accessories', 1199, NULL),
    (3, 'Bag tag', 'Accessories', 149, 99),
    (3, 'Laptop sleeve', 'Accessories', 899, NULL);
INSERT INTO orders (customer_id, ordered_at, status, total) VALUES
    (1, '2026-02-20 10:15', 'delivered', 1498),
    (2, '2026-02-25 16:45', 'delivered', 1199),
    (1, '2026-03-01 09:05', 'delivered', 2297),
    (4, '2026-03-03 18:30', 'delivered', 1199),
    (3, '2026-03-05 12:10', 'placed', 499),
    (5, '2026-03-07 20:00', 'placed', 799),
    (4, '2026-03-09 11:25', 'placed', 2299),
    (2, '2026-03-11 14:40', 'placed', 1199),
    (5, '2026-03-12 08:55', 'placed', 699);
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
    (1, 1, 1, 799), (1, 4, 1, 699),
    (2, 6, 1, 1199),
    (3, 3, 1, 1299), (3, 2, 2, 499),
    (4, 5, 1, 500), (4, 4, 1, 699),
    (5, 2, 1, 499),
    (6, 1, 1, 799),
    (7, 3, 1, 1299), (7, 5, 2, 500),
    (8, 6, 1, 1199),
    (9, 4, 1, 699);

CREATE TABLE reviews (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(id),
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    rating INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT
);
INSERT INTO reviews (product_id, customer_id, rating, comment) VALUES
    (1, 1, 5, 'Charges fast'),
    (1, 5, 4, NULL),
    (3, 1, 5, 'Clear sound'),
    (3, 4, 3, NULL),
    (4, 1, 4, 'Short and useful'),
    (4, 4, 5, 'Great for beginners'),
    (6, 2, 4, 'Roomy'),
    (6, 5, 5, 'Sturdy'),
    (5, 4, 2, 'Pages are thin');
