-- Mall Management System Database Schema
-- Run this script in MySQL to create the database and tables

CREATE DATABASE IF NOT EXISTS mall_db;
USE mall_db;

-- Users table for authentication
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'CASHIER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Products table
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Bills table for sales records
CREATE TABLE IF NOT EXISTS bills (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    bill_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    cashier_name VARCHAR(50) NOT NULL
);

-- Insert default admin user (username: admin, password: admin)
INSERT INTO users (username, password, role) VALUES 
('admin', 'admin', 'ADMIN'),
('cashier', 'cashier', 'CASHIER');

-- Insert sample products
INSERT INTO products (name, price, quantity) VALUES
('Laptop', 50000.00, 10),
('Mouse', 500.00, 50),
('Keyboard', 1500.00, 30),
('Monitor', 15000.00, 15),
('Headphones', 2000.00, 25);
