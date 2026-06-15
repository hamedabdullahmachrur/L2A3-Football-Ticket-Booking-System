-- ============================================================
-- Football Ticket Booking System
-- PostgreSQL Schema 
-- ============================================================

-- ------------------------------------------------------------
-- ENUM Types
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
-- Table: users
-- ------------------------------------------------------------

CREATE TABLE users (
    user_id        SERIAL          PRIMARY KEY,
    full_name      VARCHAR(150)    NOT NULL,
    email          VARCHAR(255)    NOT NULL UNIQUE,
    role           user_role       NOT NULL,
    phone_number   VARCHAR(20)
);

-- ------------------------------------------------------------
-- Table: matches
-- ------------------------------------------------------------

CREATE TABLE matches (
    match_id            SERIAL          PRIMARY KEY,
    fixture             VARCHAR(255)    NOT NULL,
    tournament_category VARCHAR(150)    NOT NULL,
    base_ticket_price   DECIMAL(10, 2)  NOT NULL,
    match_status        match_status    NOT NULL DEFAULT 'Available'
);

-- ------------------------------------------------------------
-- Table: bookings
-- ------------------------------------------------------------

CREATE TABLE bookings (
    booking_id     SERIAL          PRIMARY KEY,
    user_id        INT             NOT NULL,
    match_id       INT NOT NULL,            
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