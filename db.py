
import os
import psycopg


def get_connection():
    return psycopg.connect(
        host=os.environ.get("HOSPITAL_DB_HOST", "localhost"),
        port=int(os.environ.get("HOSPITAL_DB_PORT", "5433")),
        dbname=os.environ.get("HOSPITAL_DB_NAME", "hospital_interface_test"),
        user=os.environ.get("HOSPITAL_DB_USER", "admin"),
        password=os.environ["HOSPITAL_DB_PASSWORD"]
    )


def add_patient(first_name, last_name, date_of_birth,
                gender, phone, email, address,
                blood_type, registration_date):

    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                """
                INSERT INTO patient (
                    first_name, last_name, date_of_birth,
                    gender, phone, email, address,
                    blood_type, registration_date
                )
                VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
                RETURNING patient_id;
                """,
                (
                    first_name, last_name, date_of_birth,
                    gender, phone, email, address,
                    blood_type, registration_date
                )
            )

            patient_id = cur.fetchone()[0]

    return patient_id



def get_all_patients():
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                """
                SELECT patient_id, first_name, last_name,
                       date_of_birth, gender, phone, email,
                       address, blood_type, registration_date
                FROM patient
                ORDER BY patient_id;
                """
            )

            columns = [desc.name for desc in cur.description]
            rows = cur.fetchall()

    return [dict(zip(columns, row)) for row in rows]



def update_patient_phone(patient_id, new_phone):
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                """
                UPDATE patient
                SET phone = %s
                WHERE patient_id = %s
                RETURNING patient_id;
                """,
                (new_phone, patient_id)
            )

            updated_patient = cur.fetchone()

    return updated_patient is not None



def delete_patient(patient_id):
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                """
                DELETE FROM patient
                WHERE patient_id = %s
                RETURNING patient_id;
                """,
                (patient_id,)
            )

            deleted_patient = cur.fetchone()

    return deleted_patient is not None
