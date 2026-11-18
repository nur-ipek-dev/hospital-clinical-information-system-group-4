-- Fictional laboratory test data for demonstration only.

INSERT INTO public.lab_test (
    medical_record_id, test_name, test_date,
    test_result, reference_range, test_status
)
VALUES
(
    (SELECT mr.medical_record_id
     FROM public.medical_record mr
     JOIN public.appointment a
       ON mr.appointment_id = a.appointment_id
     JOIN public.patient p
       ON a.patient_id = p.patient_id
     WHERE p.email = 'emma.wilson@example.com'),
    'Demo Blood Test',
    '2026-11-20',
    'Demo Result A',
    'Demo Reference A',
    'Completed'
),
(
    (SELECT mr.medical_record_id
     FROM public.medical_record mr
     JOIN public.appointment a
       ON mr.appointment_id = a.appointment_id
     JOIN public.patient p
       ON a.patient_id = p.patient_id
     WHERE p.email = 'daniel.brown@example.com'),
    'Demo Neurology Test',
    '2026-11-20',
    'Demo Result B',
    'Demo Reference B',
    'Completed'
),
(
    (SELECT mr.medical_record_id
     FROM public.medical_record mr
     JOIN public.appointment a
       ON mr.appointment_id = a.appointment_id
     JOIN public.patient p
       ON a.patient_id = p.patient_id
     WHERE p.email = 'sophia.miller@example.com'),
    'Demo Orthopedic Test',
    '2026-11-21',
    'Demo Result C',
    'Demo Reference C',
    'Completed'
);
