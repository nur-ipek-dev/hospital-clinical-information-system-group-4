from auth_db import prepare_auth_database

import streamlit as st
from db import add_patient, get_all_patients, update_patient_phone, delete_patient
from login_ui import show_login
from users import can_access



st.set_page_config(
    page_title="Hospital Clinical Information System",
    page_icon="🏥",
    layout="wide"
)

from pathlib import Path

st.markdown(
    "<style>" + Path(__file__).with_name("style.css").read_text() + "</style>",
    unsafe_allow_html=True
)

st.markdown(
    """
    <div class="hero-block">
        <div class="hero-caption">HOSPITAL MANAGEMENT / PATIENT RECORDS</div>
        <div class="hero-title">Patient Management</div>
        <div class="hero-subtitle">Manage patient records in one place.</div>
    </div>
    """,
    unsafe_allow_html=True
)


prepare_auth_database()

if "authenticated_user" not in st.session_state:
    show_login()
    st.stop()


with st.sidebar:
    st.title("🏥 Hospital")
    st.caption("Clinical Information System")

    current_user = st.session_state["authenticated_user"]

    st.caption(f"Signed in as: {current_user['username']}")
    st.caption(f"Role: {current_user['role'].title()}")

    if st.button("Logout", use_container_width=True):
        st.session_state.pop("authenticated_user", None)
        st.rerun()

    st.divider()

    menu = st.radio(
        "Patient Management",
        (
            ["Add Patient", "View Patients", "Update Patient", "Delete Patient"]
            if st.session_state["authenticated_user"]["role"] == "admin"
            else ["View Patients"]
        )
    )

    st.divider()
    st.caption("CMPE341 Database Project")


if menu == "Add Patient":
    if not can_access(st.session_state["authenticated_user"]["role"], "add"):
        st.error("Access denied.")
        st.stop()

    st.subheader("Add New Patient")

    with st.form("add_patient_form", enter_to_submit=False):
        col1, col2 = st.columns(2, gap="medium")

        with col1:
            first_name = st.text_input("First Name")

            date_of_birth = st.date_input(
                "Date of Birth",
                value=None,
                min_value="1900-01-01"
            )

            phone = st.text_input(
                "Phone Number",
                placeholder="Enter phone number"
            )

            blood_type = st.selectbox(
                "Blood Type",
                ["Not specified", "A+", "A-", "B+", "B-",
                 "AB+", "AB-", "O+", "O-"]
            )

        with col2:
            last_name = st.text_input("Last Name")

            gender = st.selectbox(
                "Gender",
                ["Not specified", "Female", "Male", "Other"]
            )

            email = st.text_input(
                "Email",
                placeholder="Enter email address"
            )

            registration_date = st.date_input(
                "Registration Date",
                value="today"
            )

        address = st.text_area(
            "Address",
            placeholder="Enter home address",
            height=80
        )

        submitted = st.form_submit_button(
            "Add Patient",
            type="primary"
        )

    if submitted:
        if not first_name.strip() or not last_name.strip():
            st.error("First name and last name are required.")
        else:
            try:
                patient_id = add_patient(
                    first_name.strip(),
                    last_name.strip(),
                    date_of_birth,
                    gender,
                    phone.strip(),
                    email.strip(),
                    address.strip(),
                    blood_type,
                    registration_date
                )

                st.success(
                    f"Patient added successfully! Patient ID: {patient_id}"
                )

            except Exception:
                st.error("Patient could not be added. Please try again.")


    

if menu == "View Patients":
    if not can_access(st.session_state["authenticated_user"]["role"], "view"):
        st.error("Access denied.")
        st.stop()

    st.subheader("Patient Records")
    st.caption("View registered patients.")

    try:
        patients = get_all_patients()

        st.metric("Total Patients", len(patients))

        if patients:
            compact_patients = [
                {
                    "ID": p["patient_id"],
                    "First Name": p["first_name"],
                    "Last Name": p["last_name"],
                    "Gender": p["gender"],
                    "Phone": p["phone"],
                    "Blood Type": p["blood_type"]
                }
                for p in patients
            ]

            st.dataframe(
                compact_patients,
                use_container_width=True,
                hide_index=True,
                column_config={
                    "ID": st.column_config.NumberColumn(
                        "ID", width="small", format="%d"
                    ),
                    "First Name": st.column_config.TextColumn(
                        "First Name", width="small"
                    ),
                    "Last Name": st.column_config.TextColumn(
                        "Last Name", width="small"
                    ),
                    "Gender": st.column_config.TextColumn(
                        "Gender", width="small"
                    ),
                    "Phone": st.column_config.TextColumn(
                        "Phone", width="medium"
                    ),
                    "Blood Type": st.column_config.TextColumn(
                        "Blood Type", width="small"
                    )
                }
            )

            with st.expander("Show Full Patient Details"):
                st.dataframe(
                    patients,
                    use_container_width=True,
                    hide_index=True
                )
        else:
            st.info("No patients found.")

    except Exception:
        st.error("Patient records could not be loaded.")


if menu == "Update Patient":
    if not can_access(st.session_state["authenticated_user"]["role"], "update"):
        st.error("Access denied.")
        st.stop()

    st.subheader("Update Patient")
    st.caption("Change a patient's phone number.")

    with st.form("update_patient_form", enter_to_submit=False):
        col1, col2 = st.columns(2, gap="medium")

        with col1:
            patient_id = st.number_input(
                "Patient ID",
                min_value=1,
                step=1
            )

        with col2:
            new_phone = st.text_input(
                "New Phone Number",
                placeholder="Enter new phone number"
            )

        update_submitted = st.form_submit_button(
            "Save Changes",
            type="primary"
        )

    if update_submitted:
        if not new_phone.strip():
            st.error("Please enter a phone number.")
        else:
            try:
                updated = update_patient_phone(
                    int(patient_id),
                    new_phone.strip()
                )

                if updated:
                    st.success("Patient updated successfully!")
                else:
                    st.warning("Patient not found.")

            except Exception:
                st.error("Patient could not be updated.")


if menu == "Delete Patient":
    if not can_access(st.session_state["authenticated_user"]["role"], "delete"):
        st.error("Access denied.")
        st.stop()

    st.subheader("Delete Patient")
    st.caption("Remove a patient record after confirmation.")

    st.warning(
        "Deleting a patient will permanently remove the record."
    )

    with st.form("delete_patient_form", enter_to_submit=False):
        patient_id_to_delete = st.number_input(
            "Patient ID",
            min_value=1,
            step=1,
            key="delete_patient_id"
        )

        confirm_delete = st.checkbox(
            "I confirm that I want to delete this patient."
        )

        delete_submitted = st.form_submit_button(
            "Delete Patient"
        )

    if delete_submitted:
        if not confirm_delete:
            st.error("Please confirm the deletion.")
        else:
            try:
                deleted = delete_patient(
                    int(patient_id_to_delete)
                )

                if deleted:
                    st.success("Patient deleted successfully!")
                else:
                    st.warning("Patient not found.")

            except Exception:
                st.error("Patient could not be deleted.")
