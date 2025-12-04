-- ------------------------------
-- CREATE DATABASE
-- ------------------------------
CREATE DATABASE IF NOT EXISTS restaurant_db;
USE restaurant_db;

-- ------------------------------
-- CUSTOMER TABLE
-- ------------------------------
CREATE TABLE customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name        VARCHAR(50) NOT NULL,
    phone       VARCHAR(15)
);

-- ------------------------------
-- RESTAURANT TABLES (TABLE 1,2,3...)
-- ------------------------------
CREATE TABLE restaurant_table (
    table_id INT PRIMARY KEY,
    capacity INT NOT NULL,
    status   VARCHAR(10) NOT NULL DEFAULT 'Free'
);

-- ------------------------------
-- MENU ITEMS (YOUR DISHES)
-- ------------------------------
CREATE TABLE menu_item (
    item_id  INT PRIMARY KEY AUTO_INCREMENT,
    name     VARCHAR(50) NOT NULL,
    category VARCHAR(30),
    price    DECIMAL(8,2) NOT NULL
);

-- ------------------------------
-- ORDERS TABLE
-- ------------------------------
CREATE TABLE orders (
    order_id       INT PRIMARY KEY AUTO_INCREMENT,
    order_datetime DATETIME NOT NULL,
    customer_id    INT,
    table_id       INT,
    status         VARCHAR(20) NOT NULL DEFAULT 'Active',
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (table_id)    REFERENCES restaurant_table(table_id)
);

-- ------------------------------
-- ORDER ITEMS TABLE
-- (INSIDE EACH ORDER)
-- ------------------------------
CREATE TABLE order_item (
    order_id INT,
    item_id  INT,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, item_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (item_id) REFERENCES menu_item(item_id)
);

-- ------------------------------
-- SAMPLE DATA
-- ------------------------------

-- Tables in restaurant
INSERT INTO restaurant_table (table_id, capacity, status) VALUES
(1, 4, 'Free'),
(2, 2, 'Free'),
(3, 6, 'Free');

-- Menu items
INSERT INTO menu_item (name, category, price) VALUES
('Paneer Butter Masala', 'Main Course', 220.00),
('Butter Naan', 'Bread', 40.00),
('Veg Manchurian', 'Starter', 180.00),
('Gulab Jamun', 'Dessert', 90.00);
