# 🏨 Hotel Booking System

A relational database project built using **MySQL** to manage hotel operations including rooms, guests, and bookings.

---

## 📌 Overview

This system is designed to simulate a real-world hotel booking workflow.
It manages room availability, guest information, and booking operations with accurate tracking of check-in and check-out dates.

---

## 🗂️ Project Structure

* `schema.sql` → Database structure (tables and relationships)
* `seed.sql` → Sample data for testing
* `queries.sql` → Core SQL queries
* `README.md` → Project documentation

---

## 🧱 Database Design

### 1. rooms

Stores room details:

* `id` (Primary Key)
* `room_number` (Unique)
* `room_type` (single, double, suite)
* `capacity`
* `price_per_night`
* `is_available`

---

### 2. guests

Stores guest information:

* `id` (Primary Key)
* `name`
* `national_id` (Unique)
* `country`
* `email` (Unique)
* `is_active`
* `created_at`

---

### 3. bookings

Stores booking records:

* `id` (Primary Key)
* `guest_id` (Foreign Key → guests.id)
* `room_id` (Foreign Key → rooms.id)
* `check_in_date`
* `check_out_date`
* `actual_check_out_date`
* `created_at`

---

## 🔑 Key Features

* Clean relational database design
* One-to-many relationships between guests and bookings
* One-to-many relationships between rooms and bookings
* Tracks expected vs actual check-out dates
* Supports real-world scenarios such as late check-outs

---

## 📊 Key Queries

### 1. Booking Details

Displays full booking information including guest name and room number.

---

### 2. Currently Booked Rooms

Shows rooms that are currently occupied:

```sql
WHERE actual_check_out_date IS NULL
```

---

### 3. Most Active Guest

Identifies the guest with the highest number of bookings.

---

### 4. Most Booked Room

Finds the room that has been booked the most.

---

### 5. Overdue Check-outs

Detects guests who should have checked out but have not:

```sql
WHERE check_out_date < CURRENT_DATE
AND actual_check_out_date IS NULL
```

---

## 🚀 How to Run

1. Run `schema.sql` to create the database and tables
2. Run `seed.sql` to insert sample data
3. Execute queries from `queries.sql`

---

## 🎯 Learning Outcomes

* Designing relational databases
* Working with primary and foreign keys
* Writing real-world SQL queries
* Using joins, filtering, grouping, and aggregation
* Thinking like a backend developer

---

## 🛠️ Technologies Used

* MySQL
* SQL

---

## 📌 Author

* ahmad-dev77

---
