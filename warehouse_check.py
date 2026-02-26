import os
import mariadb
from dotenv import load_dotenv

load_dotenv()


def get_connection():
    return mariadb.connect(
        host=os.getenv("DB_HOST", "127.0.0.1"),
        user=os.getenv("DB_USER", "root"),
        password=os.getenv("DB_PASSWORD"),
        database=os.getenv("DB_NAME", "pet_platform"),
        port=int(os.getenv("DB_PORT", 3306))
    )

def choose_warehouse(cursor):
    cursor.execute("SELECT warehouse_id, name, city FROM warehouses ORDER BY warehouse_id")
    warehouses = cursor.fetchall()

    print ("\n AVAILABLE WAREHOUSES ")
    for w in warehouses:
        print(f" {w[0]} {w[1]} ({w[2]})")

    while True:
        try:
            choice = int(input("\n CHOOSE WAREHOUSE (enter number): "))
            ids = [w[0] for w in warehouses]
            if choice in ids:
                name = next(w[1] for w in warehouses if w[0] == choice)
                return choice, name
            else:
                print("Invalid selection, please try again.")
        except ValueError:
            print("Enter a number.")

def check_warehouse(warehouse_id, warehouse_name, cursor):
    print(f"\n Checking: {warehouse_name}")

    cursor.execute("""
        SELECT
            order_items.product_id,
            product.name AS product_name,
            SUM(order_items.quantity) AS total_needed
        FROM orders
        JOIN order_items ON orders.order_id = order_items.order_id
        JOIN product ON order_items.product_id = product.product_id
        WHERE orders.warehouse_id = ?
        AND orders.status = 'awaiting'
        GROUP BY order_items.product_id, product_name
    """, (warehouse_id,))
    needed = cursor.fetchall()

  # Hämta aktuellt lager
    cursor.execute("""
        SELECT product_id, quantity FROM inventory WHERE warehouse_id = ?
    """, (warehouse_id,))
    inventory = {row[0]: row[1] for row in cursor.fetchall()}

    missing = []

    print(f"\n  {'Product':<28} {'Needed':>8} {'In Stock':>8}  Status")
    print("  " + "-" * 58)

    for product_id, product_name, total_needed in needed:
        in_stock = inventory.get(product_id, 0)
        shortage = total_needed - in_stock

        if shortage > 0:
            status = f"MISSING {shortage} pieces"
            missing.append((product_name, shortage))
        else:
            status = "OK"

        print(f"  {product_name:<28} {total_needed:>8} {in_stock:>8}  {status}")

    print()
    if missing:
        print("  RESULT: All orders CANNOT be fulfilled.")
        print("  Missing products:")
        for product_name, shortage in missing:
            print(f"    - {product_name}: {shortage} pieces missing")
    else:
        print("  RESULT: All orders can be fulfilled with current stock!")

def main():
    print("=" * 45)
    print("  Pet Platform — Warehouse Controll")
    print("=" * 45)

    try:
        conn = get_connection()
        cursor = conn.cursor()
        warehouse_id, warehouse_name = choose_warehouse(cursor)
        check_warehouse(warehouse_id, warehouse_name, cursor)
        cursor.close()
        conn.close()

    except mariadb.Error as e:
        print(f"\nDatabase Error: {e}")
        print("Check that the database is running and that the .env is correct.")

if __name__ == "__main__":
    main()
