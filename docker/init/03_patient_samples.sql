INSERT INTO public.patient (
    first_name, last_name, date_of_birth,
    gender, phone, email, address,
    blood_type, registration_date
)
VALUES
(
    'Emma', 'Wilson', '1998-04-12',
    'Female', '5551234567', 'emma.wilson@example.com',
    'Example Street 15', 'A+', '2026-11-18'
),
(
    'Daniel', 'Brown', '1987-09-23',
    'Male', '5552345678', 'daniel.brown@example.com',
    'Example Street 24', 'O+', '2026-11-18'
),
(
    'Sophia', 'Miller', '2000-02-14',
    'Female', '5553456789', 'sophia.miller@example.com',
    'Example Street 36', 'B+', '2026-11-18'
);
