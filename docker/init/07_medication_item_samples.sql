-- Fictional sample data for database testing only.

INSERT INTO public.medication (
    medication_name, active_ingredient,
    dosage_form, manufacturer, description
)
VALUES
(
    'Demo Medication A', 'Demo Ingredient A',
    'Tablet', 'Demo Pharma',
    'Fictional medication for database testing'
),
(
    'Demo Medication B', 'Demo Ingredient B',
    'Capsule', 'Demo Pharma',
    'Fictional medication for database testing'
),
(
    'Demo Medication C', 'Demo Ingredient C',
    'Liquid', 'Demo Pharma',
    'Fictional medication for database testing'
);

INSERT INTO public.prescription_item (
    prescription_id, medication_id,
    dosage, frequency, duration_days
)
VALUES
(
    (SELECT pr.prescription_id
     FROM public.prescription pr
     JOIN public.medical_record mr
       ON pr.medical_record_id = mr.medical_record_id
     JOIN public.appointment a
       ON mr.appointment_id = a.appointment_id
     JOIN public.patient p
       ON a.patient_id = p.patient_id
     WHERE p.email = 'emma.wilson@example.com'),
    (SELECT medication_id FROM public.medication
     WHERE medication_name = 'Demo Medication A'),
    'Demo only', 'Demo only', 1
),
(
    (SELECT pr.prescription_id
     FROM public.prescription pr
     JOIN public.medical_record mr
       ON pr.medical_record_id = mr.medical_record_id
     JOIN public.appointment a
       ON mr.appointment_id = a.appointment_id
     JOIN public.patient p
       ON a.patient_id = p.patient_id
     WHERE p.email = 'daniel.brown@example.com'),
    (SELECT medication_id FROM public.medication
     WHERE medication_name = 'Demo Medication B'),
    'Demo only', 'Demo only', 1
),
(
    (SELECT pr.prescription_id
     FROM public.prescription pr
     JOIN public.medical_record mr
       ON pr.medical_record_id = mr.medical_record_id
     JOIN public.appointment a
       ON mr.appointment_id = a.appointment_id
     JOIN public.patient p
       ON a.patient_id = p.patient_id
     WHERE p.email = 'sophia.miller@example.com'),
    (SELECT medication_id FROM public.medication
     WHERE medication_name = 'Demo Medication C'),
    'Demo only', 'Demo only', 1
);
