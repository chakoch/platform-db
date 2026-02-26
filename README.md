# Group 5 — Pet Platform Database

**Course:** Databasutveckling och lagring  
**Team:** Adam, Angelica, Nenne, Reza & Sam

---

## Overview

This repository contains the database schema and tooling for the main production database of a next-generation online platform for pet owners.

The database is designed for **MariaDB 12**, normalized to **3NF**, and covers users, pets, a webshop, orders, warehouses, inventory, and social messaging. All tables are fully logged via triggers (VG requirement), and a Python script is provided for warehouse fulfillment checks (VG requirement).

---

## Requirements

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) must be installed
- Python 3.x (for the warehouse check script)
- Python packages: `mariadb`, `python-dotenv`

---

## Getting Started

**1. Clone the repository**
```bash
git clone <your-gitlab-repo-url>
cd database_group5
```

**2. Create your `.env` file**
```bash
touch .env
```
Copy and paste the following — no changes needed:
```
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=hemligt
DB_NAME=pet_platform
```

**3. Start the database**
```bash
docker compose up -d
```
Wait about 10 seconds while MariaDB starts and automatically runs all SQL files.

**4. Verify the setup**
```bash
docker exec -it pet_db mariadb -u root -phemligt pet_platform
```
```sql
SHOW TABLES;
EXIT;
```
You should see all tables including the log tables created by the trigger file.

**5. Test a view**
```sql
SELECT * FROM order_summary_view;
```

---

## Warehouse Fulfillment Check (VG)

A Python script is included to check whether a selected warehouse can fulfill all its current (non-fulfilled, non-cancelled) orders based on current inventory.

**Install dependencies:**
```bash
pip install mariadb python-dotenv
```

**Run the script:**
```bash
python warehouse_check.py
```

The script will list all available warehouses, prompt you to select one, and then print a detailed table showing each product's required quantity, stock on hand, and whether any items are missing.

---

## File Structure

```
├── docker-compose.yml          ← Spins up MariaDB 12 container
├── .env                        ← Local config (not tracked in Git)
├── .gitignore
├── warehouse_check.py          ← Python script for warehouse fulfillment check
└── init/                       ← SQL files executed automatically on startup
    ├── 01_users.sql            ← Users table
    ├── 02_pets.sql             ← Pets & species (supports multiple common/latin names)
    ├── 03_shop.sql             ← Products, categories & manufacturers
    ├── 04_warehouses.sql       ← Warehouses & inventory
    ├── 05_orders.sql           ← Orders & order items
    ├── 06_social.sql           ← Messaging / threads
    ├── 07_views.sql            ← Views (e.g. order_summary_view)
    └── 08_triggers.sql         ← Audit log tables & triggers for all tables
```

---

## Database Design Highlights

- **Users** — unique username and email with email verification flag; billing and delivery addresses for purchases.
- **Pets** — linked to users; supports multiple common names and multiple latin names per species (VG); includes name, date of birth, description, and alive/deceased status.
- **Shop** — products with SKU, name, manufacturer details, buying/selling price, description, and category.
- **Orders** — linked to users and warehouses; statuses: `awaiting`, `fulfilled`, `cancelled`; supports multiple products per order.
- **Warehouses** — one per major city; each holds an inventory of products.
- **Social** — user-to-user messaging with thread support (a message can reference a parent message).
- **Triggers** — every INSERT, UPDATE, and DELETE on every table is captured in a dedicated log table via triggers.

---

## Notes

- The `.env` file is **not** included in the repository — you must create it manually (see step 2 above).
- To reset the database, stop and remove the container along with its volume:
  ```bash
  docker compose down -v
  docker compose up -d
  ```

