-- DELIVERABLE 1: CREATE DATABASE statement
CREATE DATABASE ECommerceDB;
USE ECommerceDB;

-- DELIVERABLE 2: CREATE TABLE statements (Customers)
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(15),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- DELIVERABLE 2: CREATE TABLE statements (Products)
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL,
    CHECK (price >= 0),
    CHECK (stock_quantity >= 0)
);

-- DELIVERABLE 2 & 3: CREATE TABLE statement(Orders)
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    
    -- Relationship Constraint (One-to-Many)
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- DELIVERABLE 2 & 3: CREATE TABLE statement(Order_Items)
CREATE TABLE Order_Items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    
    -- Relationship Constraint (Foreign Key to Orders)
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    
    -- Relationship Constraint (Foreign Key to Products)
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    
    -- Constraint to prevent duplicate entries for the same product in the same order
    UNIQUE KEY (order_id, product_id)
);