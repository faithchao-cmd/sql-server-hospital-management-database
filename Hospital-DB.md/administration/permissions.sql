-- 1.doctor permissions
-- doctor table: full access
grant select, insert, update, delete
on dbo.doctor
to doctor_role;

-- nurse table: read only
grant select
on dbo.nurse
to doctor_role;

-- patient table: full access
grant select, insert, update, delete
on dbo.patient
to doctor_role;

-- department table: read only
grant select
on dbo.department
to doctor_role;

-- appointment table: read only
grant select
on dbo.appointment
to doctor_role;

-- admissions table: read only
grant select
on dbo.admissions
to doctor_role;

-- rooms table: read only
grant select
on dbo.rooms
to doctor_role;

-- lab table: read only
grant select
on dbo.lab
to doctor_role;

-- medication table: read only
grant select
on dbo.medication
to doctor_role;

-- doctor should only update prescription-related information
-- change prescription to your actual column name
grant update (prescription)
on dbo.medication
to doctor_role;

-- billing table: read only
grant select
on dbo.billing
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
on dbo.doctor
to nurse_role;

-- nurse table: full access
grant select, insert, update, delete
on dbo.nurse
to nurse_role;

-- patient table: full access
grant select, insert, update, delete
on dbo.patient
to nurse_role;

-- department table: read only
grant select
on dbo.department
to nurse_role;

-- appointment table: read only
grant select
on dbo.appointment
to nurse_role;

-- admissions table: read only
grant select
on dbo.admissions
to nurse_role;

-- rooms table: read only
grant select
on dbo.rooms
to nurse_role;

-- lab table: read only
grant select
on dbo.lab
to nurse_role;

-- medication table: read only
grant select
on dbo.medication
to nurse_role;

-- billing table: read only
grant select
on dbo.billing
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
on dbo.doctor
to lab_technician_role;

-- nurse table: no access
deny select, insert, update, delete
on dbo.nurse
to lab_technician_role;

-- patient table: read only
grant select
on dbo.patient
to lab_technician_role;

-- department table: read only
grant select
on dbo.department
to lab_technician_role;

-- appointment table: no access
deny select, insert, update, delete
on dbo.appointment
to lab_technician_role;

-- admissions table: no access
deny select, insert, update, delete
on dbo.admissions
to lab_technician_role;

-- rooms table: read only
grant select
on dbo.rooms
to lab_technician_role;

-- lab table: full access
grant select, insert, update, delete
on dbo.lab
to lab_technician_role;

-- medication table: no access
deny select, insert, update, delete
on dbo.medication
to lab_technician_role;

-- billing table: no access
deny select, insert, update, delete
on dbo.billing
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
on dbo.doctor
to receptionist_role;

-- nurse table: read only
grant select
on dbo.nurse
to receptionist_role;

-- patient table: full access
grant select, insert, update, delete
on dbo.patient
to receptionist_role;

-- department table: full access
grant select, insert, update, delete
on dbo.department
to receptionist_role;

-- appointment table: full access
grant select, insert, update, delete
on dbo.appointment
to receptionist_role;

-- admissions table: full access
grant select, insert, update, delete
on dbo.admissions
to receptionist_role;

-- rooms table: read only
grant select
on dbo.rooms
to receptionist_role;

-- lab table: read only
grant select
on dbo.lab
to receptionist_role;

-- medication table: read only
grant select
on dbo.medication
to receptionist_role;

-- billing table: full access
grant select, insert, update, delete
on dbo.billing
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
on dbo.doctor
to pharmacist_role;

-- nurse table: read only
grant select
on dbo.nurse
to pharmacist_role;

-- patient table: read only
grant select
on dbo.patient
to pharmacist_role;

-- department table: read only
grant select
on dbo.department
to pharmacist_role;

-- appointment table: read only
grant select
on dbo.appointment
to pharmacist_role;

-- admissions table: read only
grant select
on dbo.admissions
to pharmacist_role;

-- rooms table: read only
grant select
on dbo.rooms
to pharmacist_role;

-- lab table: read only
grant select
on dbo.lab
to pharmacist_role;

-- medication table: full access
grant select, insert, update, delete
on dbo.medication
to pharmacist_role;

-- billing table: read only
grant select
on dbo.billing
to pharmacist_role;

-- medical records: read only
grant select
on dbo.medical_records
to pharmacist_role;

-- staff table: no access
deny select, insert, update, delete
on dbo.staff
to pharmacist_role;
