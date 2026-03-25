-- Create Database
CREATE DATABASE hotel_booking_system;
USE hotel_booking_system;

-- =========================
-- Table: rooms
-- Stores hotel room details
-- =========================
CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY, -- unique room ID
    room_number INT UNIQUE NOT NULL,   -- visible room number (e.g., 101, 102)
    room_type VARCHAR(50) NOT NULL,    -- type of room (single, double, suite)
    capacity INT NOT NULL,             -- maximum number of guests
    price_per_night DECIMAL(10,2) NOT NULL, -- cost per night
    is_available BOOLEAN DEFAULT TRUE  -- availability status
);

-- =========================
-- Table: guests
-- Stores guest information
-- =========================
CREATE TABLE guests (
    id INT AUTO_INCREMENT PRIMARY KEY, -- unique guest ID
    name VARCHAR(100) NOT NULL,        -- guest name
    national_id VARCHAR(50) UNIQUE NOT NULL, -- government ID
    country VARCHAR(50) NOT NULL,      -- guest country
    email VARCHAR(100) UNIQUE NOT NULL, -- email address
    is_active BOOLEAN DEFAULT TRUE,    -- active account status
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- account creation time
);

-- =========================
-- Table: bookings
-- Stores booking records
-- =========================
CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY, -- unique booking ID
    guest_id INT NOT NULL,             -- reference to guest
    room_id INT NOT NULL,              -- reference to room
    check_in_date DATE NOT NULL,       -- check-in date
    check_out_date DATE NOT NULL,      -- expected check-out date
    actual_check_out_date DATE,        -- actual check-out date (NULL if still staying)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, -- booking creation time

    FOREIGN KEY (guest_id) REFERENCES guests(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);