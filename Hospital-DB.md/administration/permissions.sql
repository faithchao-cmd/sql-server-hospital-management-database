-- 1.doctor permissions
-- doctor table: full access
grant select, insert, update, delete
on dbo.Doctors
to doctor_role;

-- nurse table: read only
grant select
on dbo.nurses
to doctor_role;

-- patient table: full access
grant select, insert, update, delete
on dbo.Patients
to doctor_role;

-- department table: read only
grant select
on dbo.Departments
to doctor_role;

-- appointment table: read only
grant select
on dbo.appointments
to doctor_role;

-- admissions table: read only
grant select
on dbo.admissions
to doctor_role;

-- rooms table: read only
grant select
on dbo.Rooms
to doctor_role;

-- lab table: read only
grant select
on dbo.lab_tests
to doctor_role;

-- medication table: read only
grant select,update
on dbo.medications
to doctor_role;

-- billing table: read only
grant select
on dbo.Billing
to doctor_role;

-- medical records: full access
grant select, insert, update, delete
on dbo.medical_records
to doctor_role;

-- staff table: no access
deny select, insert, update, delete
on dbo.staff
to doctor_role;

go


-- 2. nurse permissions
-- doctor table: read only
grant select
on dbo.Doctors
to nurse_role;

-- nurse table: full access
grant select, insert, update, delete
on dbo.nurses
to nurse_role;

-- patient table: full access
grant select, insert, update, delete
on dbo.Patients
to nurse_role;

-- department table: read only
grant select
on dbo.Departments
to nurse_role;

-- appointment table: read only
grant select
on dbo.appointments
to nurse_role;

-- admissions table: read only
grant select
on dbo.admissions
to nurse_role;

-- rooms table: read only
grant select
on dbo.Rooms
to nurse_role;

-- lab table: read only
grant select
on dbo.lab_tests
to nurse_role;

-- medication table: read only
grant select
on dbo.medications
to nurse_role;

-- billing table: read only
grant select
on dbo.Billing
to nurse_role;

-- medical records: full access
grant select, insert, update, delete
on dbo.medical_records
to nurse_role;

-- staff table: no access
deny select, insert, update, delete
on dbo.staff
to nurse_role;

go


-- 3. lab technician permissions
-- doctor table: read only
grant select
on dbo.Doctors
to lab_technician_role;

-- nurse table: no access
deny select, insert, update, delete
on dbo.nurse
to lab_technician_role;

-- patient table: read only
grant select
on dbo.Patients
to lab_technician_role;

-- department table: read only
grant select
on dbo.Departments
to lab_technician_role;

-- appointment table: no access
deny select, insert, update, delete
on dbo.appointments
to lab_technician_role;

-- admissions table: no access
deny select, insert, update, delete
on dbo.admissions
to lab_technician_role;

-- rooms table: read only
grant select
on dbo.Rooms
to lab_technician_role;

-- lab table: full access
grant select, insert, update, delete
on dbo.lab_tests
to lab_technician_role;

-- medication table: no access
deny select, insert, update, delete
on dbo.medications
to lab_technician_role;

-- billing table: no access
deny select, insert, update, delete
on dbo.Billing
to lab_technician_role;

-- medical records: read only
grant select
on dbo.medical_records
to lab_technician_role;

-- staff table: no access
deny select, insert, update, delete
on dbo.staff
to lab_technician_role;

go

-- 4. receptionist permissions
-- doctor table: read only
grant select
on dbo.Doctors
to receptionist_role;

-- nurse table: read only
grant select
on dbo.nurses
to receptionist_role;

-- patient table: full access
grant select, insert, update, delete
on dbo.Patients
to receptionist_role;

-- department table: full access
grant select, insert, update, delete
on dbo.Departments
to receptionist_role;

-- appointment table: full access
grant select, insert, update, delete
on dbo.appointments
to receptionist_role;

-- admissions table: full access
grant select, insert, update, delete
on dbo.admissions
to receptionist_role;

-- rooms table: read only
grant select
on dbo.Rooms
to receptionist_role;

-- lab table: read only
grant select
on dbo.lab_tests
to receptionist_role;

-- medication table: read only
grant select
on dbo.medications
to receptionist_role;

-- billing table: full access
grant select, insert, update, delete
on dbo.Billing
to receptionist_role;

-- medical records: full access
grant select, insert, update, delete
on dbo.medical_records
to receptionist_role;

-- receptionist is not being granted access
deny select, insert, update, delete
on dbo.staff
to receptionist_role;

go

-- 5. pharmacist permissions
-- doctor table: read only
grant select
on dbo.Doctors
to pharmacist_role;

-- nurse table: read only
grant select
on dbo.nurses
to pharmacist_role;

-- patient table: read only
grant select
on dbo.Patients
to pharmacist_role;

-- department table: read only
grant select
on dbo.Departments
to pharmacist_role;

-- appointment table: read only
grant select
on dbo.appointments
to pharmacist_role;

-- admissions table: read only
grant select
on dbo.admissions
to pharmacist_role;

-- rooms table: read only
grant select
on dbo.Rooms
to pharmacist_role;

-- lab table: read only
grant select
on dbo.lab_tests
to pharmacist_role;

-- medication table: full access
grant select, insert, update, delete
on dbo.medications
to pharmacist_role;

-- billing table: read only
grant select
on dbo.Billing
to pharmacist_role;

-- medical records: read only
grant select
on dbo.medical_records
to pharmacist_role;

-- staff table: no access
deny select, insert, update, delete
on dbo.staff
to pharmacist_role;

go
