USE hotel_security_db;

/* DELETE FROM reservations
WHERE guest_id IN (
    SELECT guest_id
    FROM guests
    WHERE email IN (
        'admin_test@example.com',
        'HughMan@example.com'
    )
);  */

/*DELETE FROM guests
WHERE email IN (
    'application_test@example.com',
    'admin_test@example.com',
    'daniel.oconnor@example.com'
);*/

/* UPDATE rooms
SET status = 'Available'
WHERE room_number IN ('101', '102'); */

-- SELECT COUNT(*) AS total_guests FROM guests;

-- SELECT COUNT(*) AS total_rooms FROM rooms;

-- SELECT COUNT(*) AS total_reservations FROM reservations;

-- SELECT COUNT(*) AS total_audit_logs FROM audit_logs;
-- ___________________________________________________________________________________________________________________________________
/*START TRANSACTION;

DELETE FROM audit_logs;
DELETE FROM reservations;
DELETE FROM guests;
DELETE FROM rooms;

COMMIT;


/*ALTER TABLE guests AUTO_INCREMENT = 1;
ALTER TABLE rooms AUTO_INCREMENT = 1;
ALTER TABLE reservations AUTO_INCREMENT = 1;
ALTER TABLE audit_logs AUTO_INCREMENT = 1; */

-- SELECT COUNT(*) FROM guests;

-- SELECT COUNT(*) FROM rooms;

-- SELECT COUNT(*) FROM reservations;

-- SELECT COUNT(*) FROM audit_logs;