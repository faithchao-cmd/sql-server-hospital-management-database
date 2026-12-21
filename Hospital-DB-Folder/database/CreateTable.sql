create table Patients
(
patient_id int primary key ,
f_name varchar(50),
l_name varchar(50),
gender char (1),
DOB date,
bloodtype varchar(5),
address varchar(50),
insurance_provider varchar(50),
registration_date date
);

CREATE TABLE Doctors 
(
doctor_id INT PRIMARY KEY,
first_name varchar(50),
last_name varchar(50),
gender char(1),
specialization varchar(100),
department_id int,
phone_no varchar(20),
email varchar (100),
hire_date date,
salary decimal(10,2),
years_exp int
);

create table nurses 
( nurse_id        INT PRIMARY KEY,
    first_name      VARCHAR(50),
    last_name       VARCHAR(50),
    gender          CHAR(1),
    department_id   INT,
    phone           VARCHAR(20),
    email           VARCHAR(100),
    hire_date       DATE,
    salary          DECIMAL(10,2),
    shift           VARCHAR(10)  
	);

CREATE TABLE Departments
(
department_id INT PRIMARY KEY,
dep_name varchar(100),
location varchar(100),
phone_nop varchar(20),
head_doctor_id int
);

CREATE TABLE appointments (
    appointment_id  INT PRIMARY KEY,
    patient_id      INT,
    doctor_id       INT,
    department_id   INT,
    appointment_date DATE,
    appointment_time TIME,
    reason          VARCHAR(200),
    status          VARCHAR(20),  -- Scheduled, Completed, Cancelled, No-Show
    notes           VARCHAR(300)
);

create table Rooms
   (
   room_id         INT PRIMARY KEY,
    room_number     VARCHAR(10),
    room_type       VARCHAR(50), 
    department_id   INT,
    floor           INT,
    capacity        INT,
    daily_rate      DECIMAL(8,2),
    status          VARCHAR(20)  
   );

CREATE TABLE admissions (
    admission_id    INT PRIMARY KEY,
    patient_id      INT,
    doctor_id       INT,
    room_id         INT,
    admission_date  DATE,
    discharge_date  DATE,          -- NULL if still admitted
    diagnosis       VARCHAR(200),
    condition       VARCHAR(20),   -- Stable, Critical, Fair, Good
    discharge_notes VARCHAR(300)
);

CREATE TABLE medications (
    medication_id   INT PRIMARY KEY,
    name            VARCHAR(100),
    category        VARCHAR(100),
    unit            VARCHAR(20),
    stock_quantity  INT,
    unit_price      DECIMAL(8,2),
    manufacturer    VARCHAR(100)
);

CREATE TABLE medical_records (
    record_id       INT PRIMARY KEY,
    patient_id      INT,
    doctor_id       INT,
    appointment_id  INT,
    record_date     DATE,
    chief_complaint VARCHAR(200),
    diagnosis       VARCHAR(200),
    treatment       VARCHAR(300),
    bp_systolic     INT,
    bp_diastolic    INT,
    heart_rate      INT,
    temperature     DECIMAL(4,1),
    weight_kg       DECIMAL(5,1),
    height_cm       DECIMAL(5,1),
    notes           VARCHAR(300)
);

 CREATE TABLE staff (
    staff_id        INT PRIMARY KEY,
    first_name      VARCHAR(50),
    last_name       VARCHAR(50),
    role            VARCHAR(100),
    department_id   INT,
    phone           VARCHAR(20),
    email           VARCHAR(100),
    hire_date       DATE,
    salary          DECIMAL(10,2),
    shift           VARCHAR(10)
);

CREATE TABLE billing (
    bill_id         INT PRIMARY KEY,
    patient_id      INT,
    admission_id    INT,
    appointment_id  INT,
    bill_date       DATE,
    consultation_fee DECIMAL(10,2),
    room_charges    DECIMAL(10,2),
    medication_cost DECIMAL(10,2),
    lab_test_cost   DECIMAL(10,2),
    surgery_cost    DECIMAL(10,2),
    total_amount    DECIMAL(10,2),
    insurance_covered DECIMAL(10,2),
    amount_paid     DECIMAL(10,2),
    balance_due     DECIMAL(10,2),
    payment_status  VARCHAR(20),  -- Paid, Partial, Insurance Pending
    payment_method  VARCHAR(50)
);
 
 CREATE TABLE lab_tests (
    test_id         INT PRIMARY KEY,
    patient_id      INT,
    doctor_id       INT,
    test_name       VARCHAR(100),
    test_date       DATE,
    result          VARCHAR(200),
    normal_range    VARCHAR(100),
    status          VARCHAR(20),  -- Pending, Completed, Abnormal
    lab_technician  VARCHAR(100),
    notes           VARCHAR(200)
);

create table Alert_log
	(
	alert_id int identity(1,1) primary key,
	medication_id int,
	stock_quantity decimal(10,2),
	alert_message varchar(200),
	alert_date datetime default getdate()
    );