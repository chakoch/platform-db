-- Warehouse.sql

CREATE DATABASE IF NOT EXISTS pet_platform;
USE pet_platform;


CREATE TABLE warehouses (
  warehouse_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  city VARCHAR(100) NOT NULL,
  address VARCHAR(250) NOT NULL
);

CREATE TABLE inventory (
  warehouse_id INT,
  product_id INT,
  quantity INT DEFAULT 0,
  PRIMARY KEY (warehouse_id, product_id),
  FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
  FOREIGN KEY (product_id) REFERENCES product(product_id)
);


START TRANSACTION;

INSERT INTO warehouses (name, city, address) VALUES
('Main warehouse Stockholm', 'Stockholm', 'Logistikvägen 1'),
('Warehouse Göteborg', 'Göteborg', 'Hamnvägen 15'),
('Warehouse Malmö', 'Malmö', 'Industrivägen 8'),
('Warehouse Uppsala', 'Uppsala', 'Företagsvägen 22'),
('Warehouse Västerås', 'Västerås', 'Distributionsvägen 5');

-- Stockholm
INSERT INTO inventory (warehouse_id, product_id, quantity) VALUES
(1, 1, 150),
(1, 2, 200),
(1, 3, 100),
(1, 4, 80),
(1, 5, 120);

-- Göteborg
INSERT INTO inventory (warehouse_id, product_id, quantity) VALUES
(2, 1, 80),
(2, 2, 90),
(2, 3, 50),
(2, 6, 60);

-- Malmö
INSERT INTO inventory (warehouse_id, product_id, quantity) VALUES
(3, 1, 70),
(3, 3, 45),
(3, 4, 55),
(3, 7, 40);

-- Uppsala
INSERT INTO inventory (warehouse_id, product_id, quantity) VALUES
(4, 2, 60),
(4, 5, 75),
(4, 8, 30);

-- Västerås
INSERT INTO inventory (warehouse_id, product_id, quantity) VALUES
(5, 1, 50),
(5, 4, 45),
(5, 9, 35);

COMMIT;
