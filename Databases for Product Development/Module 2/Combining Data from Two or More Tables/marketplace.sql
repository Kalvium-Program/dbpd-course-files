-- Use only in the Campus Market joins practice database. Reruns reset the demo tables.
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS sellers;

CREATE TABLE sellers (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL
);
CREATE TABLE customers (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL,
    city TEXT NOT NULL
);
CREATE TABLE products (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    seller_id INTEGER NOT NULL REFERENCES sellers(id),
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    price NUMERIC(10,2) NOT NULL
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

INSERT INTO sellers (name) VALUES ('Pocket Tech'), ('Page Turners'), ('Carry Studio');
INSERT INTO customers (full_name, email, city) VALUES
    ('Ira Shah', 'ira@example.com', 'Bengaluru'),
    ('Dev Menon', 'dev@example.com', 'Chennai'),
    ('Riya Das', 'riya@example.com', 'Pune'),
    ('Kabir Rao', 'kabir@example.com', 'Mumbai'),
    ('Neha Iyer', 'neha@example.com', 'Mumbai'),
    ('Zoya Khan', 'zoya@example.com', 'Delhi');
INSERT INTO products (seller_id, name, category, price) VALUES
    (1, 'Phone charger', 'Electronics', 799),
    (1, 'Phone stand', 'Electronics', 499),
    (1, 'Earbuds', 'Electronics', 1299),
    (2, 'SQL Pocket Guide', 'Books', 699),
    (2, 'Database Sketchbook', 'Books', 500),
    (3, 'Campus bag', 'Accessories', 1199),
    (3, 'Bag tag', 'Accessories', 149),
    (3, 'Laptop sleeve', 'Accessories', 899);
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
