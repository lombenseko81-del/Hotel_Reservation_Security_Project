USE hotel_security_db;

-- 1. Guests table
CREATE TABLE guests (
    guest_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Rooms table
CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) UNIQUE NOT NULL,
    room_type VARCHAR(50) NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    status ENUM(
        'Available',
        'Occupied',
        'Cleaning',
        'Maintenance'
    ) DEFAULT 'Available'
);

-- 3. Reservations table
CREATE TABLE reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    guest_id INT NOT NULL,
    room_id INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    status ENUM(
        'Booked',
        'Checked-In',
        'Checked-Out',
        'Cancelled'
    ) DEFAULT 'Booked',

    CONSTRAINT fk_reservation_guest
        FOREIGN KEY (guest_id)
        REFERENCES guests(guest_id),

    CONSTRAINT fk_reservation_room
        FOREIGN KEY (room_id)
        REFERENCES rooms(room_id),

    CONSTRAINT chk_reservation_dates
        CHECK (check_out > check_in)
);

-- 4. Audit logs table
CREATE TABLE audit_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    db_username VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    record_type VARCHAR(50),
    record_id INT,
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- USE hotel_security_db;

-- SHOW TABLES;

-- DESCRIBE guests;
-- DESCRIBE rooms;
-- DESCRIBE reservations;
-- DESCRIBE audit_logs;