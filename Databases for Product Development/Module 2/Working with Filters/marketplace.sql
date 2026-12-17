-- Use only in the marketplace practice database. Reruns reset demo data.
DROP TABLE IF EXISTS reviews;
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
    phone TEXT,
    city TEXT NOT NULL
);
CREATE TABLE products (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    seller_id INTEGER NOT NULL REFERENCES sellers(id),
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    rating NUMERIC(2,1),
    in_stock BOOLEAN NOT NULL,
    refurbished BOOLEAN NOT NULL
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
CREATE TABLE reviews (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(id),
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    rating INTEGER NOT NULL,
    review_text TEXT,
    created_at TIMESTAMP NOT NULL
);

INSERT INTO sellers (name) VALUES ('Pocket Tech'), ('Page Turners'), ('Carry Studio');
INSERT INTO customers (full_name, email, phone, city) VALUES
    ('Ira Shah', 'ira@example.com', NULL, 'Bengaluru'),
    ('Dev Menon', 'dev@example.com', '0000000001', 'Chennai'),
    ('Riya Das', 'riya@example.com', '0000000002', 'Pune');
INSERT INTO products (seller_id, name, category, price, rating, in_stock, refurbished) VALUES
    (1, 'iPhone 15 case', 'Electronics', 499, 4.2, TRUE, FALSE),
    (1, 'Phone stand', 'Electronics', 499, 4.5, TRUE, FALSE),
    (1, 'Phone charger', 'Electronics', 799, 4.5, TRUE, FALSE),
    (1, 'Refurbished phone', 'Electronics', 1999, 4.1, TRUE, TRUE),
    (1, 'Phone grip', 'Electronics', 199, NULL, TRUE, FALSE),
    (1, 'Smartphone pouch', 'Electronics', 349, 3.8, FALSE, FALSE),
    (1, 'PHONE cleaning kit', 'Electronics', 299, NULL, TRUE, FALSE),
    (1, 'phone cable', 'Electronics', 399, 4.0, TRUE, FALSE),
    (1, 'Headphones', 'Electronics', 1499, 4.5, TRUE, FALSE),
    (1, 'Desk phone', 'Electronics', 999, 3.7, FALSE, TRUE),
    (1, 'Phone tripod', 'Electronics', 1299, 4.6, TRUE, FALSE),
    (1, 'Phone screen guard', 'Electronics', 249, 4.0, TRUE, FALSE),
    (2, 'SQL Pocket Guide', 'Books', 699, 4.8, TRUE, FALSE),
    (2, 'Database Sketchbook', 'Books', 500, NULL, TRUE, FALSE),
    (2, 'Build Your First App', 'Books', 999, 4.5, TRUE, FALSE),
    (3, 'Bag for campus', 'Accessories', 1199, 4.3, TRUE, FALSE),
    (3, 'bag organiser', 'Accessories', 399, 3.9, TRUE, FALSE),
    (3, 'BAG tag', 'Accessories', 149, NULL, TRUE, FALSE),
    (3, 'Travel bag', 'Accessories', 2000, 4.1, TRUE, FALSE),
    (1, 'Phone power bank', 'Electronics', 2000, 4.4, TRUE, FALSE);
INSERT INTO orders (customer_id, ordered_at, status, total) VALUES
    (1, '2026-02-20 10:15', 'delivered', 1198),
    (2, '2026-03-01 16:45', 'delivered', 1199),
    (1, '2026-03-02 09:05', 'placed', 997),
    (3, '2026-03-05 18:30', 'placed', 1499);
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
    (1, 1, 1, 499), (1, 13, 1, 699),
    (2, 16, 1, 1199), (3, 8, 2, 399), (3, 5, 1, 199), (4, 9, 1, 1499);
INSERT INTO reviews (product_id, customer_id, rating, review_text, created_at) VALUES
    (13, 1, 5, 'Easy to follow.', '2026-02-25 12:00'),
    (13, 2, 5, 'Helpful examples.', '2026-02-26 09:00'),
    (13, 3, 4, 'Good quick reference.', '2026-03-01 09:00'),
    (13, 1, 5, 'Clear practice steps.', '2026-03-02 10:00'),
    (13, 2, 5, 'Useful recap.', '2026-03-03 11:00'),
    (16, 2, 4, 'Fits my laptop.', '2026-03-06 13:00');
