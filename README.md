# Hospital Clinical Information System

## About the Project

This project is a simple web-based hospital information system developed for the CMPE341 Database Design and Management course.

The system uses PostgreSQL for hospital data and Streamlit for the web interface.

## Main Features

- Username and password login
- Secure password hashing with Argon2
- Two user roles: Admin and Staff
- View patient records
- Add, update, and delete patient records
- PostgreSQL database with 10 tables
- Fictional sample data for testing

## Technologies

- Python
- Streamlit
- PostgreSQL 17
- Psycopg
- SQLite for application user accounts
- Argon2
- Docker Compose

## How to Run

You need Docker Desktop installed and running.

1. Clone this GitHub repository.
2. Open a terminal in the project folder.
3. Run:

```bash
docker compose up
```

After the application starts, open:

http://localhost:8503

The database and sample records are created automatically when the PostgreSQL data volume is empty.

## Demo Accounts

These accounts are only for the local project demonstration.

### Admin

Username: `demo_admin`

Password: `HospitalAdminDemo2026!`

Permissions: Add, View, Update, and Delete patients.

### Staff

Username: `demo_staff`

Password: `HospitalStaffDemo2026!`

Permissions: View patients only.

## Database

The PostgreSQL database contains 10 tables:

1. PATIENT
2. DEPARTMENT
3. DOCTOR
4. APPOINTMENT
5. MEDICAL_RECORD
6. DIAGNOSIS
7. PRESCRIPTION
8. MEDICATION
9. PRESCRIPTION_ITEM
10. LAB_TEST

The application includes three fictional sample records for each table.

## Important Note

This is an educational demonstration project. All sample patient information is fictional.

The default database and demo account passwords are for local testing only. Do not use them for a real hospital system or a public production server.
