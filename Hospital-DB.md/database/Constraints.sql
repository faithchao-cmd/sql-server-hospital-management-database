 -- Departments → Doctors (head doctor)
ALTER TABLE Departments
ADD CONSTRAINT fk_dept_head_doctor
FOREIGN KEY (head_doctor_id) REFERENCES Doctors(doctor_id);

-- Doctors → Departments
ALTER TABLE Doctors
ADD CONSTRAINT fk_doctors_dept
FOREIGN KEY (department_id) REFERENCES Departments(department_id);

-- Nurses → Departments
ALTER TABLE Nurses
ADD CONSTRAINT fk_nurses_dept
FOREIGN KEY (department_id) REFERENCES Departments(department_id);

-- Rooms → Departments
ALTER TABLE Rooms
ADD CONSTRAINT fk_rooms_dept
FOREIGN KEY (department_id) REFERENCES Departments(department_id);

-- Appointments → Patients, Doctors, Departments
ALTER TABLE Appointments
ADD CONSTRAINT fk_appt_patient
FOREIGN KEY (patient_id) REFERENCES Patients(patient_id);

ALTER TABLE Appointments
ADD CONSTRAINT fk_appt_doctor
FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id);

ALTER TABLE Appointments
ADD CONSTRAINT fk_appt_dept
FOREIGN KEY (department_id) REFERENCES Departments(department_id);

-- Admissions → Patients, Doctors, Rooms
ALTER TABLE Admissions
ADD CONSTRAINT fk_adm_patient
FOREIGN KEY (patient_id) REFERENCES Patients(patient_id);

ALTER TABLE Admissions
ADD CONSTRAINT fk_adm_doctor
FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id);

ALTER TABLE Admissions
ADD CONSTRAINT fk_adm_room
FOREIGN KEY (room_id) REFERENCES Rooms(room_id);

-- Medical_Records → Patients, Doctors, Appointments
ALTER TABLE Medical_Records
ADD CONSTRAINT fk_mr_patient
FOREIGN KEY (patient_id) REFERENCES Patients(patient_id);

ALTER TABLE Medical_Records
ADD CONSTRAINT fk_mr_doctor
FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id);

ALTER TABLE Medical_Records
ADD CONSTRAINT fk_mr_appointment
FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id);

-- Lab_Tests → Patients, Doctors
ALTER TABLE Lab_Tests
ADD CONSTRAINT fk_lt_patient
FOREIGN KEY (patient_id) REFERENCES Patients(patient_id);

ALTER TABLE Lab_Tests
ADD CONSTRAINT fk_lt_doctor
FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id);

-- Prescriptions → Patients, Doctors, Appointments, Medications
ALTER TABLE Prescriptions
ADD CONSTRAINT fk_pr_patient
FOREIGN KEY (patient_id) REFERENCES Patients(patient_id);

ALTER TABLE Prescriptions
ADD CONSTRAINT fk_pr_doctor
FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id);

ALTER TABLE Prescriptions
ADD CONSTRAINT fk_pr_appointment
FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id);

ALTER TABLE Prescriptions
ADD CONSTRAINT fk_pr_medication
FOREIGN KEY (medication_id) REFERENCES Medications(medication_id);

-- Doctors
ALTER TABLE Doctors MODIFY first_name    VARCHAR(50)   NOT NULL;
ALTER TABLE Doctors MODIFY last_name     VARCHAR(50)   NOT NULL;
ALTER TABLE Doctors MODIFY specialization VARCHAR(100) NOT NULL;
ALTER TABLE Doctors MODIFY hire_date     DATE          NOT NULL;
ALTER TABLE Doctors MODIFY salary        DECIMAL(10,2) NOT NULL;

-- Patients
ALTER TABLE Patients MODIFY f_name            VARCHAR(50) NOT NULL;
ALTER TABLE Patients MODIFY l_name            VARCHAR(50) NOT NULL;
ALTER TABLE Patients MODIFY registration_date DATE        NOT NULL;

-- Appointments
ALTER TABLE Appointments MODIFY appointment_date DATE        NOT NULL;
ALTER TABLE Appointments MODIFY status           VARCHAR(20) NOT NULL;

-- Admissions
ALTER TABLE Admissions MODIFY admission_date DATE         NOT NULL;
ALTER TABLE Admissions MODIFY diagnosis      VARCHAR(200) NOT NULL;

-- Medications
ALTER TABLE Medications MODIFY name           VARCHAR(100)  NOT NULL;
ALTER TABLE Medications MODIFY stock_quantity INT           NOT NULL;
ALTER TABLE Medications MODIFY unit_price     DECIMAL(8,2)  NOT NULL;

-- Doctor email must be unique
ALTER TABLE Doctors
ADD CONSTRAINT uq_doctors_email
UNIQUE (email);

-- Nurse email must be unique
ALTER TABLE Nurses
ADD CONSTRAINT uq_nurses_email
UNIQUE (email);

-- Room number must be unique
ALTER TABLE Rooms
ADD CONSTRAINT uq_rooms_number
UNIQUE (room_number);

-- Medication name must be unique
ALTER TABLE Medications
ADD CONSTRAINT uq_medications_name
UNIQUE (name);