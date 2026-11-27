USE hotel_security_db;

-- 1. Insert four guests
INSERT INTO guests (full_name, email, phone)
VALUES
('John Banda', 'john@example.com', '0977000001'),
('Mary Phiri', 'mary@example.com', '0977000002'),
('Peter Zulu', 'peter@example.com', '0977000003'),
('Grace Mwansa', 'grace@example.com', '0977000004');

-- 2. Insert five hotel rooms
INSERT INTO rooms
(room_number, room_type, price_per_night, status)
VALUES
('101', 'Single', 450.00, 'Available'),
('102', 'Double', 650.00, 'Available'),
('103', 'Suite', 1200.00, 'Available'),
('104', 'Single', 450.00, 'Cleaning'),
('105', 'Double', 650.00, 'Maintenance');

-- 3. Insert three reservations
INSERT INTO reservations
(guest_id, room_id, check_in, check_out, status)
VALUES
(1, 1, '2026-12-01', '2026-12-04', 'Booked'),
(2, 2, '2026-12-05', '2026-12-08', 'Booked'),
(3, 3, '2026-12-10', '2026-12-13', 'Booked');


/* USE hotel_security_db;

SELECT * FROM guests;
SELECT * FROM rooms;
SELECT * FROM reservations;
SELECT * FROM audit_logs;  */