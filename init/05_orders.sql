-- 5.5 Orders & 5.5.1 Order Details
-- Shopping cart and receipts
CREATE DATABASE IF NOT EXISTS pet_platform;
USE pet_platform;

CREATE TABLE IF NOT EXISTS orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    warehouse_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('awaiting', 'fulfilled', 'cancelled') DEFAULT 'awaiting',     
    billing_address VARCHAR(255) NOT NULL,
    delivery_address VARCHAR(255) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
);

CREATE TABLE IF NOT EXISTS order_items (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

START TRANSACTION;

INSERT INTO orders (user_id, warehouse_id, order_date, status, billing_address, delivery_address) VALUES
(1, 1, '2026-02-18 10:00:00', 'fulfilled', '123 Main St, Stockholm', '123 Main St, Stockholm'),
(2, 2, '2026-02-19 14:30:00', 'awaiting', '456 Elm St, Göteborg', '456 Elm St, Göteborg'),
(3, 3, '2026-02-20 08:15:00', 'fulfilled', '789 Oak St, Malmö', '789 Oak St, Malmö'),
(4, 4, '2026-02-21 11:45:00', 'awaiting', '321 Pine St, Uppsala', '321 Pine St, Uppsala'),
(5, 5, '2026-02-22 16:20:00', 'cancelled', '654 Maple St, Västerås', '654 Maple St, Västerås');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),
(1, 7, 1),
(2, 2, 3),
(3, 3, 1),
(3, 9, 2),
(4, 5, 1),
(5, 4, 4);

COMMIT;
