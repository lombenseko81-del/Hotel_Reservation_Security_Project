
from getpass import getpass
from mysql.connector import Error
from db_connection import create_connection


def view_records(connection, table):
    allowed_tables = {
        "guests",
        "rooms",
        "reservations",
        "audit_logs"
    }

    if table not in allowed_tables:
        print("\nAccess to this table is not configured.")
        return

    cursor = connection.cursor(dictionary=True)

    try:
        query = f"SELECT * FROM `{table}`"
        cursor.execute(query)
        records = cursor.fetchall()

        if not records:
            print("\nNo records found.")
            return

        print(f"\n--- {table.upper()} ---")

        for record in records:
            print(record)

    except Error as error:
        print("\nOperation failed:", error)

    finally:
        cursor.close()
        
def add_guest(connection):
    name = input("Guest full name: ")
    email = input("Guest email: ")
    phone = input("Guest phone: ")

    cursor = connection.cursor()

    try:
        query = """
            INSERT INTO guests (full_name, email, phone)
            VALUES (%s, %s, %s)
        """

        cursor.execute(query, (name, email, phone))
        connection.commit()

        print("\nGuest added successfully.")

    except Error as error:
        connection.rollback()
        print("\nCould not add guest:", error)

    finally:
        cursor.close()


def add_reservation(connection):
    try:
        guest_id = int(input("Guest ID: "))
        room_id = int(input("Room ID: "))
        check_in = input("Check-in date (YYYY-MM-DD): ")
        check_out = input("Check-out date (YYYY-MM-DD): ")

        cursor = connection.cursor()

        query = """
            INSERT INTO reservations
            (guest_id, room_id, check_in, check_out, status)
            VALUES (%s, %s, %s, %s, 'Booked')
        """

        cursor.execute(
            query,
            (guest_id, room_id, check_in, check_out)
        )

        connection.commit()
        print("\nReservation created successfully.")

    except ValueError:
        print("\nPlease enter valid numeric IDs.")

    except Error as error:
        connection.rollback()
        print("\nCould not create reservation:", error)

    finally:
        if 'cursor' in locals():
            cursor.close()


def update_room_status(connection):
    try:
        room_id = int(input("Room ID: "))

        print("\nAvailable statuses:")
        print("1. Available")
        print("2. Occupied")
        print("3. Cleaning")
        print("4. Maintenance")

        statuses = {
            "1": "Available",
            "2": "Occupied",
            "3": "Cleaning",
            "4": "Maintenance"
        }

        choice = input("Select status: ")

        if choice not in statuses:
            print("\nInvalid status selection.")
            return

        cursor = connection.cursor()

        query = """
            UPDATE rooms
            SET status = %s
            WHERE room_id = %s
        """

        cursor.execute(query, (statuses[choice], room_id))
        connection.commit()

        if cursor.rowcount:
            print("\nRoom status updated successfully.")
        else:
            print("\nRoom not found or status unchanged.")

    except ValueError:
        print("\nPlease enter a valid room ID.")

    except Error as error:
        connection.rollback()
        print("\nCould not update room:", error)

    finally:
        if 'cursor' in locals():
            cursor.close()


def receptionist_menu(connection):
    while True:
        print("\n========== RECEPTIONIST MENU ==========")
        print("1. View Guests")
        print("2. Add Guest")
        print("3. View Rooms")
        print("4. View Reservations")
        print("5. Add Reservation")
        print("6. Exit")

        choice = input("\nSelect an option: ")

        if choice == "1":
            view_records(connection, "guests")
        elif choice == "2":
            add_guest(connection)
        elif choice == "3":
            view_records(connection, "rooms")
        elif choice == "4":
            view_records(connection, "reservations")
        elif choice == "5":
            add_reservation(connection)
        elif choice == "6":
            break
        else:
            print("\nInvalid selection.")


def housekeeper_menu(connection):
    while True:
        print("\n========== HOUSEKEEPER MENU ==========")
        print("1. View Rooms")
        print("2. Update Room Status")
        print("3. Exit")

        choice = input("\nSelect an option: ")

        if choice == "1":
            view_records(connection, "rooms")
        elif choice == "2":
            update_room_status(connection)
        elif choice == "3":
            break
        else:
            print("\nInvalid selection.")


def admin_menu(connection):
    while True:
        print("\n========== ADMINISTRATOR MENU ==========")
        print("1. View Guests")
        print("2. View Rooms")
        print("3. View Reservations")
        print("4. View Audit Logs")
        print("5. Add Guest")
        print("6. Add Reservation")
        print("7. Update Room Status")
        print("8. Exit")

        choice = input("\nSelect an option: ")

        if choice == "1":
            view_records(connection, "guests")
        elif choice == "2":
            view_records(connection, "rooms")
        elif choice == "3":
            view_records(connection, "reservations")
        elif choice == "4":
            view_records(connection, "audit_logs")
        elif choice == "5":
            add_guest(connection)
        elif choice == "6":
            add_reservation(connection)
        elif choice == "7":
            update_room_status(connection)
        elif choice == "8":
            break
        else:
            print("\nInvalid selection.")


def main():
    print("======================================")
    print("   HOTEL RESERVATION MANAGEMENT")
    print("======================================")

    username = input("MySQL username: ")
    password = getpass("MySQL password: ")

    connection = create_connection(username, password)

    if connection is None:
        return

    cursor = connection.cursor()

    try:
        cursor.execute("SELECT CURRENT_USER()")
        authenticated_user = cursor.fetchone()[0]

        expected_users = {
            "hotel_admin": "hotel_admin@localhost",
            "hotel_receptionist": "hotel_receptionist@localhost",
            "hotel_housekeeper": "hotel_housekeeper@localhost"
        }

        if expected_users.get(username) != authenticated_user:
            print("\nAuthenticated account does not match.")
            connection.close()
            return

    finally:
        cursor.close()

    try:
        if username == "hotel_receptionist":
            receptionist_menu(connection)

        elif username == "hotel_housekeeper":
            housekeeper_menu(connection)

        elif username == "hotel_admin":
            admin_menu(connection)

        else:
            print("\nThis account has no application menu configured.")

    finally:
        connection.close()
        print("\nDatabase connection closed.")
        print("Thank you for using the hotel system.")


if __name__ == "__main__":
    main()
