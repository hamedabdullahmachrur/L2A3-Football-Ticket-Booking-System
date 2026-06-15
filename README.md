# Football Ticket Booking System - Database Project

An intermediate-to-advanced PostgreSQL database system designed to handle football fans purchasing tickets, tournament match logistics, and transaction receipts.

## 📌 Project Structure
```text
L2B7A3/
├── ERD/
│   └── football-ticket-booking-erd.png    # Entity Relationship Diagram (Image)
├── sql/
│   ├── schema.sql                         # Database Schema (Tables & ENUMs)
│   ├── sample_data.sql                    # Sample Data Inserts & Sequence Sync
│   └── QUERY.sql                          # Solved SQL Assignment Queries
└── README.md                              # Project Documentation
```

---

## 🗺️ Entity Relationship Diagram (ERD)
The ERD models a real-world ticket reservation workflow with strict referential integrity.
- **One to Many:** One User → Many Bookings (A single football fan can buy tickets for multiple matches).
- **Many to One:** Many Bookings → One Match (A single high-profile match can have thousands of bookings).
- **Logical One to One:** Each unique row in the booking table maps exactly one user to one match for a specific reserved seating choice (`uq_seat_per_match`).

🔗 **Live ERD Shareable Link:** [View on Google Drive](https://drive.google.com/file/d/1Z6adYtvej8aXRxWc4i8SnF7_lZ3K_d47/view?usp=drive_link) *(Ensure link permissions are set to 'Anyone with the link can view')*

---

## 🛠️ Database Schema Architecture (`schema.sql`)
The database contains custom `ENUM` types for role permissions, match statuses, and payment workflows to maintain high data integrity.

### 1. Custom ENUM Types
- `user_role`: `'Football Fan'`, `'Ticket Manager'`
- `match_status`: `'Available'`, `'Selling Fast'`, `'Sold Out'`, `'Postponed'`
- `payment_status`: `'Pending'`, `'Confirmed'`, `'Cancelled'`, `'Refunded'`

### 2. Core Tables
- **`users`**: Tracks platform administrators and customers. Includes handling for optional contact numbers (`NULL` phone numbers allowed).
- **`matches`**: Catalogs match fixtures, tournaments, and base seat configurations.
- **`bookings`**: Connects fans to fixtures. Implements composite unique indexing to prevent double-booking a single seat per match (`UNIQUE(match_id, seat_number)`).

---

## 💾 Sample Data Injection (`sample_data.sql`)
Populates the database with real-world scenarios, including active users, diverse tournaments (Champions League, Premier League, Serie A), and pending/null payment statuses. 

*Includes post-insertion sequence syncing (`setval`) to automatically align internal `SERIAL` counters with manual Primary Key values, preventing sequence conflict issues on future row updates.*

---

## 🔍 Solved Analytics Queries (`QUERY.sql`)
The assignment requires 7 key retrieval queries testing advanced relational algebra features:

1. **Query 1:** Filters matches belonging to the 'Champions League' with 'Available' status.
2. **Query 2:** Pattern matching using `ILIKE` for case-insensitive character searches.
3. **Query 3:** Uses `IS NULL` filters and `COALESCE` with typecasting to format missing payment responses to `'Action Required'`.
4. **Query 4:** Combines `users`, `matches`, and `bookings` utilizing standard multi-table `INNER JOIN` operations.
5. **Query 6:** Multi-table `LEFT JOIN` ensuring users with zero reservation logs are preserved as `NULL`.
6. **Query 6:** Correlated/Independent scalar subquery evaluation isolating orders strictly costlier than the running `AVG(total_cost)`.
7. **Query 7:** High-to-low data ranking with pagination filters (`LIMIT 2 OFFSET 1`) to skip topmost premium outliers.

---

## 🚀 Execution Instructions
To setup and test this project locally, execute the script commands inside your PostgreSQL `psql` interactive client terminal or query tool in the following sequence:

```sql
-- Step 1: Initialize Database Tables & Schemas
\i L2B7A3/sql/schema.sql

-- Step 2: Seed Sample Operational Records
\i L2B7A3/sql/sample_data.sql

-- Step 3: Execute Target Analytical Queries
\i L2B7A3/sql/QUERY.sql
```