-- =========================================
-- SHOP DATABASE SCHEMA + TEST DATA
-- Assignment: Databasutveckling och lagring
-- =========================================
-- -----------------------------
-- 1. Create database
-- -----------------------------
CREATE DATABASE IF NOT EXISTS pet_platform;
USE pet_platform;

SET NAMES utf8mb4;
-- -----------------------------
-- 2. Create manufacturer table
-- -----------------------------
CREATE TABLE IF NOT EXISTS manufacturer (
    manufacturer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address TEXT NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100),
    contact_phone VARCHAR(50)
);


-- -----------------------------
-- 3. Create category table
-- -----------------------------
CREATE TABLE IF NOT EXISTS category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);


-- -----------------------------
-- 4. Create product table
-- -----------------------------
CREATE TABLE IF NOT EXISTS product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    sku VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    manufacturer_id INT NOT NULL,
    category_id INT NOT NULL,
    buying_price DECIMAL(10,2) NOT NULL,
    selling_price DECIMAL(10,2) NOT NULL,
    description TEXT,
    FOREIGN KEY (manufacturer_id) REFERENCES manufacturer(manufacturer_id),
    FOREIGN KEY (category_id) REFERENCES category(category_id)
);


START TRANSACTION;
-- -----------------------------
-- 5. Insert test data into manufacturer
-- -----------------------------
INSERT INTO manufacturer (name, address, contact_name, contact_email, contact_phone) VALUES
('Happy Pets', '123 Pet Street, Stockholm, Sweden', 'Anna Svensson', 'anna@happypets.com', '070-1234567'),
('Furry Friends', '456 Animal Avenue, Gothenburg, Sweden', 'Erik Larsson', 'erik@furryfriends.se', '073-8901234'),
('Pet Supplies.', '789 Paw Lane, Malm�, Sweden', 'Sara Nilsson', 'sara@petsupplies.se', '072-5678901');

-- -----------------------------
-- 6. Insert test data into category
-- -----------------------------
INSERT INTO category (name, description) VALUES
('Food', 'Pet food including dry, wet,special diets and snacks'),
('Toys', 'Toys for pets of all sizes and ages'),
('Accessories', 'Collars, leashes, beds, cages, and other accessories'),
('Grooming', 'Shampoos, brushes, nail clippers and grooming products');

-- -----------------------------
-- 7. Insert test data into product
-- -----------------------------
INSERT INTO product (sku, name, manufacturer_id, category_id, buying_price, selling_price, description) VALUES
('HP1001', 'Dog Kibble 5kg', 1, 1, 120.00, 199.00, 'High-quality dry dog food for all breeds.'),
('FF2002', 'Catnip Toy Mouse', 2, 2, 15.00, 39.00, 'Interactive cat toy filled with organic catnip.'),
('PS3003', 'Adjustable Dog Collar', 3, 3, 50.00, 120.00, 'Durable collar with adjustable buckle and metal ring.'),
('HP1004', 'Premium Cat Food 2kg', 1, 1, 80.00, 150.00, 'Grain-free wet cat food for adult cats.'),
('FF2005', 'Pet Brush', 2, 4, 25.00, 60.00, 'Soft bristle brush suitable for dogs and cats.'),
('PS3006', 'Rabbit Chew Toy', 3, 2, 10.00, 25.00, 'Safe chew toy for rabbits and small rodents.'),
('HP1007', 'Dog Bed Medium', 1, 3, 200.00, 399.00, 'Comfortable dog bed with washable cover.'),
('FF2008', 'Bird Cage Small', 2, 3, 300.00, 550.00, 'Cage for small birds with feeding tray and perch.'),
('PS3009', 'Cat Grooming Kit', 3, 4, 70.00, 149.00, 'Complete kit with comb, brush, and nail trimmer.');

COMMIT;
