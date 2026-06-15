-- ============================================================
-- Football Ticket Booking System - Database Setup & Queries
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Create Custom ENUM Types
-- ------------------------------------------------------------
CREATE TYPE user_role AS ENUM (
    'Football Fan',
    'Ticket Manager'
);

CREATE TYPE match_status AS ENUM (
    'Available',
    'Selling Fast',
    'Sold Out',
    'Postponed'
);

CREATE TYPE payment_status AS ENUM (
    'Pending',
    'Confirmed',
    'Cancelled',
    'Refunded'
);

-- ------------------------------------------------------------
-- STEP 2: Create Core Database Tables
-- ------------------------------------------------------------

-- Table: users
CREATE TABLE users (
    user_id        SERIAL          PRIMARY KEY,
    full_name      VARCHAR(150)    NOT NULL,
    email          VARCHAR(255)    NOT NULL UNIQUE,
    role           user_role       NOT NULL,
    phone_number   VARCHAR(20)
);

-- Table: matches
CREATE TABLE matches (
    match_id            SERIAL          PRIMARY KEY,
    fixture             VARCHAR(255)    NOT NULL,
    tournament_category VARCHAR(150)    NOT NULL,
    base_ticket_price   DECIMAL(10, 2)  NOT NULL,
    match_status        match_status    NOT NULL DEFAULT 'Available'
);

-- Table: bookings
CREATE TABLE bookings (
    booking_id     SERIAL          PRIMARY KEY,
    user_id        INT             NOT NULL,
    match_id       INT             NOT NULL,            
    seat_number    VARCHAR(20),
    payment_status payment_status, 
    total_cost     DECIMAL(10, 2)  NOT NULL,

    CONSTRAINT fk_booking_user
        FOREIGN KEY (user_id)
        REFERENCES users (user_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_booking_match
        FOREIGN KEY (match_id)
        REFERENCES matches (match_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT uq_seat_per_match
        UNIQUE (match_id, seat_number)
);

-- ------------------------------------------------------------
-- STEP 3: Insert Sample Data Records
-- ------------------------------------------------------------

-- Seeding Users
INSERT INTO users (user_id, full_name, email, role, phone_number) VALUES
(1, 'Tanvir Rahman', 'tanvir@mail.com', 'Football Fan',    '+8801711111111'),
(2, 'Asif Haque',    'asif@mail.com',   'Football Fan',    '+8801722222222'),
(3, 'Sajjad Rahman', 'sajjad@mail.com', 'Ticket Manager',  '+8801733333333'),
(4, 'Jannat Ara',    'jannat@mail.com', 'Football Fan',   null);

-- Seeding Matches
INSERT INTO matches (match_id, fixture, tournament_category, base_ticket_price, match_status) VALUES
(101, 'Real Madrid vs Barcelona',  'Champions League', 150.00, 'Available'),
(102, 'Man City vs Liverpool',     'Premier League',   120.00, 'Selling Fast'),
(103, 'Bayern Munich vs PSG',      'Champions League', 130.00, 'Available'),
(104, 'AC Milan vs Inter Milan',   'Serie A',            90.00, 'Sold Out'),
(105, 'Juventus vs Roma',          'Serie A',            80.00, 'Available');

-- Seeding Bookings
INSERT INTO bookings (booking_id, user_id, match_id, seat_number, payment_status, total_cost) VALUES
(501, 1, 101, 'A-12', 'Confirmed', 150.00),
(502, 1, 102, 'B-04', 'Confirmed', 120.00),
(503, 2, 101, 'A-13', 'Confirmed', 150.00),
(504, 2, 101,  NULL,   NULL,       150.00),
(505, 3, 102, 'C-20', 'Pending',   120.00);

-- Sync SERIAL sequence counters to prevent Primary Key conflicts on future inserts
SELECT setval('users_user_id_seq',    (SELECT MAX(user_id)    FROM users));
SELECT setval('matches_match_id_seq', (SELECT MAX(match_id)   FROM matches));
SELECT setval('bookings_booking_id_seq', (SELECT MAX(booking_id) FROM bookings));

-- ------------------------------------------------------------
-- STEP 4: Analytical SQL Queries
-- ------------------------------------------------------------

-- Query 1: Retrieve all upcoming football matches belonging to the 'Champions League' where the match status is 'Available'.
SELECT match_id, fixture, base_ticket_price
FROM matches
WHERE tournament_category = 'Champions League'
  AND match_status = 'Available';

-- Query 2: Search for all users whose full names start with 'Tanvir' or contain the phrase 'Haque' (case-insensitive).
SELECT user_id, full_name, email
FROM users
WHERE full_name ILIKE 'Tanvir%' 
   OR full_name ILIKE '%Haque%';

-- Query 3: Retrieve all booking records where the payment status is missing (NULL), replacing the empty result with 'Action Required'.
SELECT booking_id, user_id, match_id, 
       COALESCE(payment_status::VARCHAR, 'Action Required') AS systematic_status
FROM bookings
WHERE payment_status IS NULL;

-- Query 4: Retrieve match booking details along with the User's full name and the scheduled Match fixture teams.
SELECT b.booking_id, u.full_name, m.fixture, b.total_cost
FROM bookings b
INNER JOIN users u ON b.user_id = u.user_id
INNER JOIN matches m ON b.match_id = m.match_id;

-- Query 5: Display a comprehensive list of all users and their booking IDs, ensuring that fans who have never bought a ticket are still listed.
SELECT u.user_id, u.full_name, b.booking_id
FROM users u
LEFT JOIN bookings b ON u.user_id = b.user_id;

-- Query 6: Find all ticket bookings where the total cost is strictly higher than the average cost of all ticket bookings.
SELECT booking_id, match_id, total_cost
FROM bookings
WHERE total_cost > (SELECT AVG(total_cost) FROM bookings);

-- Query 7: Retrieve the top 2 most expensive matches sorted by base ticket price, skipping the absolute highest premium match.
SELECT match_id, fixture, base_ticket_price
FROM matches
ORDER BY base_ticket_price DESC
LIMIT 2 OFFSET 1;