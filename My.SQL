CREATE DATABASE IF NOT EXISTS store_db;
USE store_db;

-- Products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    image VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(255) NOT NULL,
    customer_email VARCHAR(255) NOT NULL,
    customer_phone VARCHAR(50) NOT NULL,
    address TEXT NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    status ENUM('pending', 'paid', 'shipped', 'cancelled') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Order items table
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Insert sample products
INSERT INTO products (name, description, price, image) VALUES
('Product 1', 'Description for product 1', 19.99, 'product1.png'),
('Product 2', 'Description for product 2', 29.99, 'product2.png'),
('Product 3', 'Description for product 3', 39.99, 'product3.png'),
('Product 4', 'Description for product 4', 49.99, 'product4.png'),
('Product 5', 'Description for product 5', 59.99, 'product5.png'),
('Product 6', 'Description for product 6', 69.99, 'product6.png'),
('Product 7', 'Description for product 7', 79.99, 'product7.png'),
('Product 8', 'Description for product 8', 89.99, 'product8.png');