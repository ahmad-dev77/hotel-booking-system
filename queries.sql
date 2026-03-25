-- =========================================
-- 1. Booking Details
-- Shows guest name, room number, and booking dates
-- =========================================
SELECT
g.name AS guest_name,
r.room_number,
b.check_in_date,
b.check_out_date,
b.actual_check_out_date
FROM bookings b
LEFT JOIN guests g ON b.guest_id = g.id
LEFT JOIN rooms r ON b.room_id = r.id
ORDER BY g.name;

-- =========================================
-- 2. Currently Booked Rooms
-- Shows rooms that are still occupied
-- =========================================
SELECT
g.name AS guest_name,
r.room_number,
b.check_in_date,
b.check_out_date
FROM bookings b
LEFT JOIN guests g ON b.guest_id = g.id
LEFT JOIN rooms r ON b.room_id = r.id
WHERE b.actual_check_out_date IS NULL
ORDER BY g.name;

-- =========================================
-- 3. Most Active Guest
-- Guest with the highest number of bookings
-- =========================================
SELECT
g.name AS guest_name,
COUNT(*) AS booking_count
FROM bookings b
LEFT JOIN guests g ON b.guest_id = g.id
GROUP BY g.name
ORDER BY booking_count DESC
LIMIT 1;

-- =========================================
-- 4. Most Booked Room
-- Room with the highest number of bookings
-- =========================================
SELECT
r.room_number,
COUNT(*) AS booking_count
FROM bookings b
LEFT JOIN rooms r ON b.room_id = r.id
GROUP BY r.room_number
ORDER BY booking_count DESC
LIMIT 1;

-- =========================================
-- 5. Overdue Check-outs
-- Guests who should have checked out but did not
-- =========================================
SELECT
g.name AS guest_name,
r.room_number,
b.check_in_date,
b.check_out_date
FROM bookings b
LEFT JOIN guests g ON b.guest_id = g.id
LEFT JOIN rooms r ON b.room_id = r.id
WHERE b.check_out_date < CURRENT_DATE
AND b.actual_check_out_date IS NULL
ORDER BY b.check_out_date;