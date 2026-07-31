 create nonclustered index
ix_Patients_lastname
on Patients(l_name);

create nonclustered index
ix_appointments_doctorID
on appointments(doctor_id);

create nonclustered index
ix_billing_patientID
on billing(patient_id);

create nonclustered index
ix_admissions_patientID
on admissions(patient_id);

--rebilding an index
alter index ix_Patients_lastname
on Patients
REBUILD;

--reorganizing an index
alter index ix_Patients_lastname
on Patients
reorganize;

--disable an index
alter index ix_Patients_lastname
on Patients
Disable;

--drop index
drop ix_Patients_lastname
on Patients;