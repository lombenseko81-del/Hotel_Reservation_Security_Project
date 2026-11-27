
import mysql.connector
from mysql.connector import Error


def create_connection(username, password):
    try:
        connection = mysql.connector.connect(
            host="localhost",
            port=3306,
            user=username,
            password=password,
            database="hotel_security_db"
        )

        if connection.is_connected():
            print("\nDatabase connection successful.")
            return connection

    except Error as error:
        print("\nDatabase connection failed:", error)

    return None
