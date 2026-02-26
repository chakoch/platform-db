USE pet_platform;

CREATE TABLE log_users (
  log_id INT AUTO_INCREMENT PRIMARY KEY,
  action VARCHAR(10) NOT NULL,
  changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  user_id INT,
  username VARCHAR(50),
  email VARCHAR(100),
  is_verified BOOLEAN
);

CREATE TABLE log_species (
  log_id INT AUTO_INCREMENT PRIMARY KEY,
  action VARCHAR (15) NOT NULL,
  changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  species_id INT,
  common_name VARCHAR(100),
  latin_name VARCHAR(150)
);

CREATE TABLE IF NOT EXISTS log_species_common_names (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action VARCHAR(10) NOT NULL,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    scn_id INT,
    species_id INT,
    common_name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS log_species_latin_names (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action VARCHAR(10) NOT NULL,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    sln_id INT,
    species_id INT,
    latin_name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS log_pets (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action VARCHAR(10) NOT NULL,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    pet_id INT,
    user_id INT,
    species_id INT,
    given_name VARCHAR(100),
    is_alive BOOLEAN
);

CREATE TABLE IF NOT EXISTS log_manufacturer (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action VARCHAR(10) NOT NULL,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    manufacturer_id INT,
    name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS log_category (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action VARCHAR(10) NOT NULL,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    category_id INT,
    name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS log_product (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action VARCHAR(10) NOT NULL,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    product_id INT,
    sku VARCHAR(20),
    name VARCHAR(100),
    buying_price DECIMAL(10,2),
    selling_price DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS log_warehouses (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action VARCHAR(10) NOT NULL,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    warehouse_id INT,
    name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS log_inventory (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action VARCHAR(10) NOT NULL,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    warehouse_id INT,
    product_id INT,
    old_quantity INT,
    new_quantity INT
);

-- LOG TABLES FOR ORDERS AND ORDER_ITEMS

CREATE TABLE IF NOT EXISTS log_orders (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action VARCHAR(10) NOT NULL,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    order_id INT,
    user_id INT,
    warehouse_id INT,
    status VARCHAR(20),
    billing_address VARCHAR(255),
    delivery_address VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS log_order_items (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action VARCHAR(10) NOT NULL,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    order_id INT,
    product_id INT,
    quantity INT
);

CREATE TABLE IF NOT EXISTS log_messages (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    action VARCHAR(10) NOT NULL,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    message_id INT,
    sender_id INT,
    receiver_id INT
);



-- TRIGGERS

DELIMITER //

-- USERS
CREATE TRIGGER after_users_insert
AFTER INSERT ON users FOR EACH ROW
BEGIN
    INSERT INTO log_users (action, user_id, username, email, is_verified)
    VALUES ('INSERT', NEW.user_id, NEW.username, NEW.email, NEW.is_verified);
END //

CREATE TRIGGER after_users_update
AFTER UPDATE ON users FOR EACH ROW
BEGIN
    INSERT INTO log_users (action, user_id, username, email, is_verified)
    VALUES ('UPDATE', NEW.user_id, NEW.username, NEW.email, NEW.is_verified);
END //

CREATE TRIGGER after_users_delete
AFTER DELETE ON users FOR EACH ROW
BEGIN
    INSERT INTO log_users (action, user_id, username, email, is_verified)
    VALUES ('DELETE', OLD.user_id, OLD.username, OLD.email, OLD.is_verified);
END //


-- SPECIES
CREATE TRIGGER after_species_insert
AFTER INSERT ON species FOR EACH ROW
BEGIN
    INSERT INTO log_species (action, species_id) VALUES ('INSERT', NEW.species_id);
END //

CREATE TRIGGER after_species_update
AFTER UPDATE ON species FOR EACH ROW
BEGIN
    INSERT INTO log_species (action, species_id) VALUES ('UPDATE', NEW.species_id);
END //

CREATE TRIGGER after_species_delete
AFTER DELETE ON species FOR EACH ROW
BEGIN
    INSERT INTO log_species (action, species_id) VALUES ('DELETE', OLD.species_id);
END //


-- SPECIES_COMMON_NAMES
CREATE TRIGGER after_species_common_names_insert
AFTER INSERT ON species_common_names FOR EACH ROW
BEGIN
    INSERT INTO log_species_common_names (action, id, species_id, common_name)
    VALUES ('INSERT', NEW.scn_id, NEW.species_id, NEW.common_name);
END //

CREATE TRIGGER after_species_common_names_update
AFTER UPDATE ON species_common_names FOR EACH ROW
BEGIN
    INSERT INTO log_species_common_names (action, id, species_id, common_name)
    VALUES ('UPDATE', NEW.scn_id, NEW.species_id, NEW.common_name);
END //

CREATE TRIGGER after_species_common_names_delete
AFTER DELETE ON species_common_names FOR EACH ROW
BEGIN
    INSERT INTO log_species_common_names (action, id, species_id, common_name)
    VALUES ('DELETE', OLD.scn_id, OLD.species_id, OLD.common_name);
END //


-- SPECIES_LATIN_NAMES
CREATE TRIGGER after_species_latin_names_insert
AFTER INSERT ON species_latin_names FOR EACH ROW
BEGIN
    INSERT INTO log_species_latin_names (action, id, species_id, latin_name)
    VALUES ('INSERT', NEW.sln_id, NEW.species_id, NEW.latin_name);
END //

CREATE TRIGGER after_species_latin_names_update
AFTER UPDATE ON species_latin_names FOR EACH ROW
BEGIN
    INSERT INTO log_species_latin_names (action, id, species_id, latin_name)
    VALUES ('UPDATE', NEW.sln_id, NEW.species_id, NEW.latin_name);
END //

CREATE TRIGGER after_species_latin_names_delete
AFTER DELETE ON species_latin_names FOR EACH ROW
BEGIN
    INSERT INTO log_species_latin_names (action, id, species_id, latin_name)
    VALUES ('DELETE', OLD.sln_id, OLD.species_id, OLD.latin_name);
END //


-- PETS
CREATE TRIGGER after_pets_insert
AFTER INSERT ON pets FOR EACH ROW
BEGIN
    INSERT INTO log_pets (action, pet_id, user_id, species_id, given_name, is_alive)
    VALUES ('INSERT', NEW.pet_id, NEW.user_id, NEW.species_id, NEW.given_name, NEW.is_alive);
END //

CREATE TRIGGER after_pets_update
AFTER UPDATE ON pets FOR EACH ROW
BEGIN
    INSERT INTO log_pets (action, pet_id, user_id, species_id, given_name, is_alive)
    VALUES ('UPDATE', NEW.pet_id, NEW.user_id, NEW.species_id, NEW.given_name, NEW.is_alive);
END //

CREATE TRIGGER after_pets_delete
AFTER DELETE ON pets FOR EACH ROW
BEGIN
    INSERT INTO log_pets (action, pet_id, user_id, species_id, given_name, is_alive)
    VALUES ('DELETE', OLD.pet_id, OLD.user_id, OLD.species_id, OLD.given_name, OLD.is_alive);
END //


-- MANUFACTURER
CREATE TRIGGER after_manufacturer_insert
AFTER INSERT ON manufacturer FOR EACH ROW
BEGIN
    INSERT INTO log_manufacturer (action, manufacturer_id, name)
    VALUES ('INSERT', NEW.manufacturer_id, NEW.name);
END //

CREATE TRIGGER after_manufacturer_update
AFTER UPDATE ON manufacturer FOR EACH ROW
BEGIN
    INSERT INTO log_manufacturer (action, manufacturer_id, name)
    VALUES ('UPDATE', NEW.manufacturer_id, NEW.name);
END //

CREATE TRIGGER after_manufacturer_delete
AFTER DELETE ON manufacturer FOR EACH ROW
BEGIN
    INSERT INTO log_manufacturer (action, manufacturer_id, name)
    VALUES ('DELETE', OLD.manufacturer_id, OLD.name);
END //


-- CATEGORY
CREATE TRIGGER after_category_insert
AFTER INSERT ON category FOR EACH ROW
BEGIN
    INSERT INTO log_category (action, category_id, name)
    VALUES ('INSERT', NEW.category_id, NEW.name);
END //

CREATE TRIGGER after_category_update
AFTER UPDATE ON category FOR EACH ROW
BEGIN
    INSERT INTO log_category (action, category_id, name)
    VALUES ('UPDATE', NEW.category_id, NEW.name);
END //

CREATE TRIGGER after_category_delete
AFTER DELETE ON category FOR EACH ROW
BEGIN
    INSERT INTO log_category (action, category_id, name)
    VALUES ('DELETE', OLD.category_id, OLD.name);
END //


-- PRODUCT
CREATE TRIGGER after_product_insert
AFTER INSERT ON product FOR EACH ROW
BEGIN
    INSERT INTO log_product (action, product_id, sku, name, buying_price, selling_price)
    VALUES ('INSERT', NEW.product_id, NEW.sku, NEW.name, NEW.buying_price, NEW.selling_price);
END //

CREATE TRIGGER after_product_update
AFTER UPDATE ON product FOR EACH ROW
BEGIN
    INSERT INTO log_product (action, product_id, sku, name, buying_price, selling_price)
    VALUES ('UPDATE', NEW.product_id, NEW.sku, NEW.name, NEW.buying_price, NEW.selling_price);
END //

CREATE TRIGGER after_product_delete
AFTER DELETE ON product FOR EACH ROW
BEGIN
    INSERT INTO log_product (action, product_id, sku, name, buying_price, selling_price)
    VALUES ('DELETE', OLD.product_id, OLD.sku, OLD.name, OLD.buying_price, OLD.selling_price);
END //


-- WAREHOUSES
CREATE TRIGGER after_warehouses_insert
AFTER INSERT ON warehouses FOR EACH ROW
BEGIN
    INSERT INTO log_warehouses (action, warehouse_id, name, city)
    VALUES ('INSERT', NEW.warehouse_id, NEW.name, NEW.city);
END //

CREATE TRIGGER after_warehouses_update
AFTER UPDATE ON warehouses FOR EACH ROW
BEGIN
    INSERT INTO log_warehouses (action, warehouse_id, name, city)
    VALUES ('UPDATE', NEW.warehouse_id, NEW.name, NEW.city);
END //

CREATE TRIGGER after_warehouses_delete
AFTER DELETE ON warehouses FOR EACH ROW
BEGIN
    INSERT INTO log_warehouses (action, warehouse_id, name, city)
    VALUES ('DELETE', OLD.warehouse_id, OLD.name, OLD.city);
END //


-- INVENTORY
CREATE TRIGGER after_inventory_insert
AFTER INSERT ON inventory FOR EACH ROW
BEGIN
    INSERT INTO log_inventory (action, warehouse_id, product_id, old_quantity, new_quantity)
    VALUES ('INSERT', NEW.warehouse_id, NEW.product_id, NULL, NEW.quantity);
END //

CREATE TRIGGER after_inventory_update
AFTER UPDATE ON inventory FOR EACH ROW
BEGIN
    INSERT INTO log_inventory (action, warehouse_id, product_id, old_quantity, new_quantity)
    VALUES ('UPDATE', NEW.warehouse_id, NEW.product_id, OLD.quantity, NEW.quantity);
END //

CREATE TRIGGER after_inventory_delete
AFTER DELETE ON inventory FOR EACH ROW
BEGIN
    INSERT INTO log_inventory (action, warehouse_id, product_id, old_quantity, new_quantity)
    VALUES ('DELETE', OLD.warehouse_id, OLD.product_id, OLD.quantity, NULL);
END //

-- ORDERS
CREATE TRIGGER after_orders_insert
AFTER INSERT ON orders
FOR EACH ROW
BEGIN
    INSERT INTO log_orders (action, order_id, user_id, warehouse_id, status, billing_address, delivery_address)
    VALUES ('INSERT', NEW.order_id, NEW.user_id, NEW.warehouse_id, NEW.status, NEW.billing_address, NEW.delivery_address);
END //

CREATE TRIGGER after_orders_update
AFTER UPDATE ON orders
FOR EACH ROW
BEGIN
    INSERT INTO log_orders (action, order_id, user_id, warehouse_id, status, billing_address, delivery_address)
    VALUES ('UPDATE', NEW.order_id, NEW.user_id, NEW.warehouse_id, NEW.status, NEW.billing_address, NEW.delivery_address);
END //

CREATE TRIGGER after_orders_delete
AFTER DELETE ON orders
FOR EACH ROW
BEGIN
    INSERT INTO log_orders (action, order_id, user_id, warehouse_id, status, billing_address, delivery_address)
    VALUES ('DELETE', OLD.order_id, OLD.user_id, OLD.warehouse_id, OLD.status, OLD.billing_address, OLD.delivery_address);
END //

-- ORDER_ITEMS

CREATE TRIGGER after_order_items_insert
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
    INSERT INTO log_order_items (action, order_id, product_id, quantity)
    VALUES ('INSERT', NEW.order_id, NEW.product_id, NEW.quantity);
END //

CREATE TRIGGER after_order_items_update
AFTER UPDATE ON order_items
FOR EACH ROW
BEGIN
    INSERT INTO log_order_items (action, order_id, product_id, quantity)
    VALUES ('UPDATE', NEW.order_id, NEW.product_id, NEW.quantity);
END //

CREATE TRIGGER after_order_items_delete
AFTER DELETE ON order_items
FOR EACH ROW
BEGIN
    INSERT INTO log_order_items (action, order_id, product_id, quantity)
    VALUES ('DELETE', OLD.order_id, OLD.product_id, OLD.quantity);
END //

-- MESSAGES
CREATE TRIGGER after_messages_insert
AFTER INSERT ON messages FOR EACH ROW
BEGIN
    INSERT INTO log_messages (action, message_id, sender_id, receiver_id)
    VALUES ('INSERT', NEW.message_id, NEW.sender_id, NEW.receiver_id);
END //

CREATE TRIGGER after_messages_update
AFTER UPDATE ON messages FOR EACH ROW
BEGIN
    INSERT INTO log_messages (action, message_id, sender_id, receiver_id)
    VALUES ('UPDATE', NEW.message_id, NEW.sender_id, NEW.receiver_id);
END //

CREATE TRIGGER after_messages_delete
AFTER DELETE ON messages FOR EACH ROW
BEGIN
    INSERT INTO log_messages (action, message_id, sender_id, receiver_id)
    VALUES ('DELETE', OLD.message_id, OLD.sender_id, OLD.receiver_id);
END //

DELIMITER ;
