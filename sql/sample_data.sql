-- ============================================================
-- Football Ticket Booking System
-- Sample Data
-- ============================================================


-- ------------------------------------------------------------
-- Users
-- ------------------------------------------------------------

INSERT INTO users (user_id, full_name, email, role, phone_number) VALUES
(1, 'Tanvir Rahman', 'tanvir@mail.com', 'Football Fan',    '+8801711111111'),
(2, 'Asif Haque',    'asif@mail.com',   'Football Fan',    '+8801722222222'),
(3, 'Sajjad Rahman', 'sajjad@mail.com', 'Ticket Manager',  '+8801733333333'),
(4, 'Jannat Ara',    'jannat@mail.com', 'Football Fan',   null);


-- ------------------------------------------------------------
-- Matches
-- ------------------------------------------------------------

INSERT INTO matches (match_id, fixture, tournament_category, base_ticket_price, match_status) VALUES
(101, 'Real Madrid vs Barcelona',  'Champions League', 150.00, 'Available'),
(102, 'Man City vs Liverpool',     'Premier League',   120.00, 'Selling Fast'),
(103, 'Bayern Munich vs PSG',      'Champions League', 130.00, 'Available'),
(104, 'AC Milan vs Inter Milan',   'Serie A',           90.00, 'Sold Out'),
(105, 'Juventus vs Roma',          'Serie A',           80.00, 'Available');


-- ------------------------------------------------------------
-- Bookings
-- ------------------------------------------------------------

INSERT INTO bookings (booking_id, user_id, match_id, seat_number, payment_status, total_cost) VALUES
(501, 1, 101, 'A-12', 'Confirmed', 150.00),
(502, 1, 102, 'B-04', 'Confirmed', 120.00),
(503, 2, 101, 'A-13', 'Confirmed', 150.00),
(504, 2, 101,  NULL,   NULL,       150.00),
(505, 3, 102, 'C-20', 'Pending',   120.00);


-- ------------------------------------------------------------
-- Sync SERIAL sequences to avoid PK conflicts on future inserts
-- ------------------------------------------------------------

SELECT setval('users_user_id_seq',    (SELECT MAX(user_id)    FROM users));
SELECT setval('matches_match_id_seq', (SELECT MAX(match_id)   FROM matches));
SELECT setval('bookings_booking_id_seq', (SELECT MAX(booking_id) FROM bookings));