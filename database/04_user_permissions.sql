USE hotel_security_db;

-- Remove previous project accounts if they exist.
-- This ensures a clean permissions setup.
DROP USER IF EXISTS 'hotel_admin'@'localhost';
DROP USER IF EXISTS 'hotel_receptionist'@'localhost';
DROP USER IF EXISTS 'hotel_housekeeper'@'localhost';

-- 1. Create database administrator
CREATE USER 'hotel_admin'@'localhost'
IDENTIFIED BY 'ADMIN_PASSWORD!';

-- 2. Create receptionist
CREATE USER 'hotel_receptionist'@'localhost'
IDENTIFIED BY 'RECEPTIONIST_PASSWORD!';

-- 3. Create housekeeper
CREATE USER 'hotel_housekeeper'@'localhost'
IDENTIFIED BY 'HOUSEKEEPER_PASSWORD!';


-- ADMIN PERMISSIONS
-- Full privileges within this project database only.
GRANT ALL PRIVILEGES
ON hotel_security_db.*
TO 'hotel_admin'@'localhost';


-- RECEPTIONIST PERMISSIONS
-- Can view, add and update guests.
GRANT SELECT, INSERT, UPDATE
ON hotel_security_db.guests
TO 'hotel_receptionist'@'localhost';

-- Can view, add and update reservations.
GRANT SELECT, INSERT, UPDATE
ON hotel_security_db.reservations
TO 'hotel_receptionist'@'localhost';

-- Can only view room information.
GRANT SELECT
ON hotel_security_db.rooms
TO 'hotel_receptionist'@'localhost';


-- HOUSEKEEPER PERMISSIONS
-- Can view room information.
GRANT SELECT
ON hotel_security_db.rooms
TO 'hotel_housekeeper'@'localhost';

-- Can only update the room status column.
GRANT UPDATE (status)
ON hotel_security_db.rooms
TO 'hotel_housekeeper'@'localhost';


-- Verify the permissions.
SHOW GRANTS FOR 'hotel_admin'@'localhost';
SHOW GRANTS FOR 'hotel_receptionist'@'localhost';
SHOW GRANTS FOR 'hotel_housekeeper'@'localhost';
