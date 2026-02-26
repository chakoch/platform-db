CREATE OR REPLACE VIEW order_summary_view AS
SELECT
  orders.order_id,
  orders.order_date,
  orders.status,
  users.username,
  users.email,
  warehouses.name AS warehouse_name,
  warehouses.city AS warehouse_city
FROM orders
JOIN users ON orders.user_id = users.user_id
JOIN warehouses ON orders.warehouse_id = warehouses.warehouse_id
;
