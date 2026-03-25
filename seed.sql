-- =========================
-- Insert sample rooms
-- =========================
INSERT INTO rooms (room_number, room_type, capacity, price_per_night, is_available)
VALUES
(101, 'single', 1, 50.00, TRUE),
(102, 'double', 2, 80.00, TRUE),
(201, 'suite', 4, 150.00, TRUE),
(202, 'double', 2, 90.00, TRUE);

-- =========================
-- Insert sample guests
-- =========================
INSERT INTO guests (name, national_id, country, email)
VALUES
('ahmad', '123456789', 'Syria', 'ahmad@gmail.com'),
('ali', '987654321', 'UAE', 'ali@gmail.com'),
('sara', '555666777', 'Egypt', 'sara@gmail.com');

-- =========================
-- Insert sample bookings
-- =========================
INSERT INTO bookings (guest_id, room_id, check_in_date, check_out_date, actual_check_out_date)
VALUES
(1, 1, '2026-04-01', '2026-04-05', NULL),
(1, 2, '2026-04-10', '2026-04-12', '2026-04-12'),

(2, 3, '2026-04-03', '2026-04-08', NULL),
(2, 4, '2026-04-15', '2026-04-18', NULL),

(3, 2, '2026-04-02', '2026-04-04', '2026-04-04'),
(3, 1, '2026-04-20', '2026-04-25', NULL);