from auth import hash_password, verify_password

VALID_ROLES = ("admin", "staff")


def is_valid_role(role):
    return role in VALID_ROLES


def create_user(username, password, role):
    from auth_db import get_auth_connection

    username = username.strip()

    if not username:
        raise ValueError("Username cannot be empty.")

    if not password:
        raise ValueError("Password cannot be empty.")

    if not is_valid_role(role):
        raise ValueError("Invalid user role.")

    password_hash = hash_password(password)

    with get_auth_connection() as conn:
        conn.execute(
            """
            INSERT INTO app_users (username, password_hash, role)
            VALUES (?, ?, ?)
            """,
            (username, password_hash, role)
        )

    return True


def authenticate_user(username, password):
    from auth_db import get_auth_connection

    username = username.strip()

    if not username or not password:
        return None

    with get_auth_connection() as conn:
        user = conn.execute(
            """
            SELECT username, password_hash, role
            FROM app_users
            WHERE username = ?
            """,
            (username,)
        ).fetchone()

    if user is None:
        return None

    saved_username, password_hash, role = user

    if not is_valid_role(role):
        return None

    if not verify_password(password_hash, password):
        return None

    return {
        "username": saved_username,
        "role": role
    }


ROLE_PERMISSIONS = {
    "admin": {"add", "view", "update", "delete"},
    "staff": {"view"},
}


def can_access(role, operation):
    return operation in ROLE_PERMISSIONS.get(role, set())
