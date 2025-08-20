USE monie_demo;

CREATE TABLE IF NOT EXISTS transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    type ENUM('credit', 'debit') NOT NULL,
    status ENUM('pending', 'completed', 'failed') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX status_idx (status),
    INDEX created_at_idx (created_at)
);

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data
INSERT IGNORE INTO users (name, email) VALUES
('Alice Johnson', 'alice@example.com'),
('Bob Smith', 'bob@example.com'),
('Charlie Brown', 'charlie@example.com');

INSERT IGNORE INTO transactions (user_id, amount, type, status) VALUES
(1, 100.00, 'credit', 'completed'),
(2, 50.50, 'debit', 'completed'),
(3, 75.25, 'credit', 'completed'),
(1, 30.00, 'debit', 'failed'),
(2, 20.00, 'credit', 'pending'),
(1, 45.75, 'debit', 'completed'),
(3, 60.00, 'credit', 'failed'),
(2, 25.50, 'debit', 'completed');