import os
import sqlite3
from pathlib import Path

AUTH_DB_PATH = Path(
    os.environ.get(
        "AUTH_DB_PATH",
        str(Path(__file__).with_name("auth_users.db"))
    )
)


def get_auth_connection():
    AUTH_DB_PATH.parent.mkdir(parents=True, exist_ok=True)
    return sqlite3.connect(AUTH_DB_PATH)


def initialize_auth_database():
    with get_auth_connection() as conn:
        conn.execute("""
            CREATE TABLE IF NOT EXISTS app_users (
                user_id INTEGER PRIMARY KEY AUTOINCREMENT,
                username TEXT NOT NULL UNIQUE,
                password_hash TEXT NOT NULL,
                role TEXT NOT NULL CHECK (role IN ('admin', 'staff'))
            )
        """)



def prepare_auth_database():
    initialize_auth_database()

    from auth import hash_password

    demo_users = [
        ("demo_admin", "HospitalAdminDemo2026!", "admin"),
        ("demo_staff", "HospitalStaffDemo2026!", "staff"),
    ]

    with get_auth_connection() as conn:
        for username, password, role in demo_users:
            existing = conn.execute(
                "SELECT 1 FROM app_users WHERE username = ?",
                (username,),
            ).fetchone()

            if existing is None:
                conn.execute(
                    "INSERT INTO app_users (username, password_hash, role) VALUES (?, ?, ?)",
                    (username, hash_password(password), role),
                )
