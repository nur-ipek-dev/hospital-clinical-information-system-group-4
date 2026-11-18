import streamlit as st
from users import authenticate_user


def show_login():
    st.subheader("User Login")
    st.caption("Sign in to access the hospital system.")

    with st.form("login_form", enter_to_submit=False):
        username = st.text_input("Username")
        password = st.text_input(
            "Password",
            type="password"
        )
        submitted = st.form_submit_button(
            "Login",
            type="primary"
        )

    if submitted:
        user = authenticate_user(username, password)

        if user is None:
            st.error("Invalid username or password.")
        else:
            st.session_state["authenticated_user"] = user
            st.rerun()
