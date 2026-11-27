USE hotel_security_db;

-- Log guest insertions
CREATE TRIGGER audit_guest_insert
AFTER INSERT ON guests
FOR EACH ROW
INSERT INTO audit_logs
(db_username, action, record_type, record_id)
VALUES
(USER(), 'INSERT', 'guests', NEW.guest_id);


-- Log guest updates
CREATE TRIGGER audit_guest_update
AFTER UPDATE ON guests
FOR EACH ROW
INSERT INTO audit_logs
(db_username, action, record_type, record_id)
VALUES
(USER(), 'UPDATE', 'guests', NEW.guest_id);


-- Log guest deletions
CREATE TRIGGER audit_guest_delete
AFTER DELETE ON guests
FOR EACH ROW
INSERT INTO audit_logs
(db_username, action, record_type, record_id)
VALUES
(USER(), 'DELETE', 'guests', OLD.guest_id);


-- Log room updates
CREATE TRIGGER audit_room_update
AFTER UPDATE ON rooms
FOR EACH ROW
INSERT INTO audit_logs
(db_username, action, record_type, record_id)
VALUES
(USER(), 'UPDATE', 'rooms', NEW.room_id);


-- Log reservation insertions
CREATE TRIGGER audit_reservation_insert
AFTER INSERT ON reservations
FOR EACH ROW
INSERT INTO audit_logs
(db_username, action, record_type, record_id)
VALUES
(USER(), 'INSERT', 'reservations', NEW.reservation_id);

-- SHOW TRIGGERS FROM hotel_security_db;

USE hotel_security_db;

/*SELECT *
FROM audit_logs
ORDER BY log_id DESC;*/

/*SELECT *
FROM audit_logs
WHERE record_type = 'guests'
ORDER BY log_id DESC; */

/*USE hotel_security_db;

SELECT guest_id, full_name, email
FROM guests
ORDER BY guest_id;*/

