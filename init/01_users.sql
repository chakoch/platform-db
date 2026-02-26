-- Create database

CREATE DATABASE IF NOT EXISTS pet_platform;
USE pet_platform;

-- Users table
CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE
);

START TRANSACTION;
-- Testdata for Users
INSERT INTO users (username, email, password, is_verified)
VALUES 
('alice', 'alice@example.com', 'password123', TRUE),
('bob', 'bob@example.com', 'password456', FALSE),
('carol', 'carol@example.com', 'password789', TRUE),
('david', 'david@example.com', 'pass1234', TRUE),
('eva', 'eva@example.com', 'mypassword', FALSE);

COMMIT;
