# 🐾 pet-platform-db

> A production-ready relational database for a pet owner platform — designed in MariaDB 12, normalized to 3NF, containerized with Docker, and fully audited via triggers.

---

## Overview

This project models the core backend database for a pet platform startup — covering the full lifecycle from user registration and pet profiles, to a webshop with multi-warehouse inventory, order fulfillment, and social messaging between users.

The schema is designed with data integrity and traceability in mind. Every single write operation across all tables — inserts, updates and deletes — is automatically captured in dedicated audit log tables through MariaDB triggers. This means you always have a full history of what changed, when, and what the values were.

A Python CLI tool is included that connects to the live database and analyses whether a specific warehouse has enough stock to fulfill all its pending orders — flagging any shortages per product.

---

## Tech Stack

![MariaDB](https://img.shields.io/badge/MariaDB-12-blue?logo=mariadb&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.x-3776AB?logo=python&logoColor=white)

- **Database:** MariaDB 12 (via Docker)
- **Normalization:** 3rd Normal Form (3NF)
- **Automation:** Docker Compose for instant setup
- **Scripting:** Python with `mariadb` + `python-dotenv`

---

## What the Database Models

**Users & authentication** — accounts with unique username and email, an email verification flag, plus separate billing and delivery addresses to support purchases.

**Pets & species** — pets are linked to their owner and a species. Each species supports multiple common names (e.g. "Golden Retriever") and multiple Latin names stored in separate tables — a deliberate 3NF design to avoid repeating groups. Pets have a name, date of birth, description, and an alive/deceased status flag.

**Webshop** — products with SKU, name, manufacturer, category, description, and both a buying price and a selling price. Categories and manufacturers live in their own tables to eliminate duplication.

**Warehouses & inventory** — each warehouse is city-based and holds its own inventory with quantity tracking per product. Orders are routed to a specific warehouse at the time of placement.

**Orders** — each order belongs to a user and a warehouse, and can contain multiple products with individual quantities. Orders carry a status: `awaiting`, `fulfilled`, or `cancelled`. The fulfillment tool works directly against this data.

**Social messaging** — users can send messages to each other. Each message can optionally reference a parent message, enabling threaded conversations.

**Audit logging via triggers** — every table has a paired `log_*` table. MariaDB triggers fire automatically on every INSERT, UPDATE and DELETE, recording the action type, timestamp, and affected values. Full traceability across the entire database with zero application-level code required.

---

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- Python 3.x
- Python packages: `mariadb`, `python-dotenv`

---

## Getting Started

**1. Clone the repository**
```bash
git clone https://github.com/chakoch/pet-platform-db.git
cd pet-platform-db
```

**2. Create your `.env` file**
```bash
touch .env
```
Paste the following content — no changes needed for local development:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=hemligt
DB_NAME=pet_platform
```

**3. Start the database**
```bash
docker compose up -d
```
Wait ~10 seconds. MariaDB will start and automatically execute all SQL init files.

**4. Verify setup**
```bash
docker exec -it pet_db mariadb -u root -phemligt pet_platform
```
```sql
SHOW TABLES;
EXIT;
```

**5. Test a view**
```sql
SELECT * FROM order_summary_view;
```

---

## Warehouse Fulfillment Tool

`warehouse_check.py` is a Python CLI script that connects directly to the MariaDB database and checks whether a chosen warehouse can fulfill all its currently pending orders.

**What it does:**

1. Queries the database and lists all available warehouses
2. Prompts you to select one by ID
3. Aggregates all products needed across every `awaiting` order for that warehouse
4. Compares the required quantities against current inventory stock
5. Prints a formatted table showing each product, how many are needed, how many are in stock, and whether there's a shortage
6. Gives a final verdict: all orders can be fulfilled, or a list of exactly what's missing and by how much

**Example output:**
```
=============================================
  Pet Platform — Warehouse Control
=============================================

 AVAILABLE WAREHOUSES
 1  Stockholm Warehouse (Stockholm)
 2  Gothenburg Warehouse (Gothenburg)

 CHOOSE WAREHOUSE (enter number): 1

 Checking: Stockholm Warehouse

  Product                          Needed   In Stock  Status
  ----------------------------------------------------------
  Premium Dog Food 5kg                 12         20  OK
  Cat Scratch Tower                     8          3  MISSING 5 pieces
  Hamster Cage Deluxe                   4          4  OK

  RESULT: All orders CANNOT be fulfilled.
  Missing products:
    - Cat Scratch Tower: 5 pieces missing
```

**Install dependencies:**
```bash
pip install mariadb python-dotenv
```

**Run:**
```bash
python warehouse_check.py
```

---

## File Structure

```
pet-platform-db/
├── docker-compose.yml          # Spins up MariaDB 12 container
├── .env                        # Local config — not tracked in Git
├── .gitignore
├── warehouse_check.py          # Python CLI for warehouse fulfillment check
└── init/                       # SQL files auto-executed on container start
    ├── 01_users.sql            # Users, addresses, email verification
    ├── 02_pets.sql             # Pets, species with common & latin names
    ├── 03_shop.sql             # Products, categories, manufacturers
    ├── 04_warehouses.sql       # Warehouses & inventory
    ├── 05_orders.sql           # Orders & order items
    ├── 06_social.sql           # Messaging threads
    ├── 07_views.sql            # Views (e.g. order_summary_view)
    └── 08_triggers.sql         # Audit log tables & triggers for all tables
```

---

## Database Reset

To wipe and restart the database from scratch:
```bash
docker compose down -v
docker compose up -d
```

---

## Notes

- The `.env` file is excluded from version control — create it manually before running (see step 2).
- SQL init files are executed in filename order by Docker's entrypoint — numbering ensures correct dependency order.


