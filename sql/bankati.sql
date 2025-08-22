CREATE DATABASE IF NOT EXISTS bankati;
USE bankati;

CREATE TABLE IF NOT EXISTS users (
                                     id INT AUTO_INCREMENT PRIMARY KEY,
                                     username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role ENUM('ADMIN', 'CLIENT') NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );

CREATE TABLE IF NOT EXISTS accounts (
                                        id INT AUTO_INCREMENT PRIMARY KEY,
                                        user_id INT NOT NULL,
                                        account_number VARCHAR(20) NOT NULL UNIQUE,
    balance DECIMAL(15, 2) DEFAULT 0.00,
    currency VARCHAR(3) DEFAULT 'MAD',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
    );

CREATE TABLE IF NOT EXISTS credit_requests (
                                               id INT AUTO_INCREMENT PRIMARY KEY,
                                               client_id INT NOT NULL,
                                               amount DECIMAL(15, 2) NOT NULL,
    duration_months INT NOT NULL,
    purpose VARCHAR(255),
    status ENUM('PENDING', 'APPROVED', 'REJECTED') DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    processed_at TIMESTAMP NULL,
    processed_by INT NULL,
    FOREIGN KEY (client_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (processed_by) REFERENCES users(id) ON DELETE SET NULL
    );

-- Insert admin user (password: admin)
INSERT INTO users (username, password, role, full_name, email)
VALUES ('admin', 'admin', 'ADMIN', 'Admin', 'admin@gmail.com');

-- Insert sample client (password: 123)
INSERT INTO users (username, password, role, full_name, email, phone)
VALUES ('mohammed', '123', 'CLIENT', 'mohammed khayatti', 'zoldyck@gmail.com', '0612345678');

-- Create account for client
INSERT INTO accounts (user_id, account_number, balance, currency)
VALUES (2, 'ACC123456789', 5000.00, 'MAD');