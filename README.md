\# Hotel Reservation and Management System



\## 1. Project Overview



The Hotel Reservation and Management System is a database security prototype developed for BIT-3360 Advanced Database Systems.



The project demonstrates how database security can protect hotel information through MySQL authentication, role-based access control, parameterized SQL queries and audit logging.



\## 2. Technologies Used



\- MySQL Server – Database management and security.

\- DBeaver Community Edition – Database administration and testing.

\- Python 3 – Command-line application.

\- MySQL Connector/Python – Python-to-MySQL connectivity.



\## 3. Project Structure



```text

Hotel-Reservation-Security-System/

│

├── database/

│   ├── 01\_create\_database.sql

│   ├── 02\_create\_tables.sql

│   ├── 03\_sample\_data.sql

│   ├── 04\_user\_permissions.sql

│   └── 05\_audit\_triggers.sql

│

├── python\_cli/

│   ├── main.py

│   ├── db\_connection.py

│   ├── requirements.txt

│   └── README.md

│

└── README.md

```



\## 4. Database Setup



1\. Install MySQL Server and DBeaver.

2\. Connect to MySQL using an administrator account.

3\. Execute the SQL scripts in the `database` folder in numerical order.

4\. Before executing `04\_user\_permissions.sql`, replace its password placeholders with locally chosen passwords.

5\. Execute the user permissions script using a MySQL administrator account.



\## 5. Python Setup



Install Python 3 and open a terminal inside the `python\_cli` folder.



Install the required dependency:



```bash

python -m pip install -r requirements.txt

```



Start the application:



```bash

python main.py

```



Log in using one of the configured MySQL accounts.



\## 6. User Roles and Permissions



\### Administrator

\- View guests, rooms, reservations and audit logs.

\- Register guests.

\- Create reservations.

\- Update room statuses.

\- Manage the database within the project database.



\### Receptionist

\- View guests, rooms and reservations.

\- Register guests.

\- Create reservations.

\- Cannot access audit logs or perform unauthorized operations.



\### Housekeeper

\- View room information.

\- Update room statuses.

\- Cannot access guest or reservation records.



\## 7. Security Features



\- MySQL user authentication.

\- Role-based access control through database privileges.

\- Parameterized SQL queries to help prevent SQL injection.

\- Audit logging through MySQL triggers.

\- Foreign-key constraints.

\- Input validation and error handling.

\- Verification of the authenticated MySQL account in Python.



\## 8. Testing



The prototype was tested using separate administrator, receptionist and housekeeper accounts.



Testing covered:

\- Authorized and unauthorized database operations.

\- Guest registration.

\- Reservation creation.

\- Room status updates.

\- Audit log generation.

\- Parameterized query execution.



\## 9. Security Notice



Database passwords must be configured locally. Never publish actual passwords, private credentials or unredacted connection details in the repository.

