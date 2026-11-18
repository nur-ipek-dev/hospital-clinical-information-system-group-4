-- Sample data for DEPARTMENT and DOCTOR
-- All records are fictional.

INSERT INTO public.department (
    department_name, location, phone, description
)
VALUES
(
    'Cardiology', 'Building A - Floor 2',
    '03120001001', 'Heart and cardiovascular care'
),
(
    'Neurology', 'Building B - Floor 1',
    '03120001002', 'Brain and nervous system care'
),
(
    'Orthopedics', 'Building A - Floor 3',
    '03120001003', 'Bone and joint care'
);

INSERT INTO public.doctor (
    first_name, last_name, specialization,
    phone, email, department_id, employment_date
)
VALUES
(
    'Olivia', 'Taylor', 'Cardiology',
    '03120002001', 'olivia.taylor@example.com',
    (SELECT department_id FROM public.department
     WHERE department_name = 'Cardiology'),
    '2021-06-15'
),
(
    'James', 'Anderson', 'Neurology',
    '03120002002', 'james.anderson@example.com',
    (SELECT department_id FROM public.department
     WHERE department_name = 'Neurology'),
    '2020-09-01'
),
(
    'Mia', 'Thomas', 'Orthopedics',
    '03120002003', 'mia.thomas@example.com',
    (SELECT department_id FROM public.department
     WHERE department_name = 'Orthopedics'),
    '2022-03-10'
);
