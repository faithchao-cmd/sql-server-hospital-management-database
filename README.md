# 🏥 Hospital Management Database
### A Complete SQL Learning Project

> A fully designed and implemented relational database simulating a real-world hospital environment — built from scratch to practise and demonstrate core SQL skills from basic queries all the way through to analytic functions, access control, and schema management.

---

## Project Overview

This project was built as part of a structured SQL learning programme. The goal was to design a realistic, normalised database from the ground up — and then use it as a playground to practise every major SQL concept, from basic `SELECT` statements all the way through to window functions, subqueries, and user access control.

The database models a hospital with departments, doctors, patients, nurses, rooms, appointments, admissions, prescriptions, medical records, and lab tests. Every table was created by hand, populated with realistic mock data, and then queried in dozens of different ways to build genuine understanding — not just syntax memorisation.

**What makes this project different from a tutorial:**
- Every mistake was made and debugged in real time
- Queries were written, broken, fixed, and understood
- Concepts were applied across real related tables, not toy examples
- The data tells a coherent story — patients have appointments, doctors prescribe medications, rooms get occupied

---

## Database Schema

The database contains **11 interrelated tables** across four logical groups:

```
┌─────────────────────────────────────────────────────────────────┐
│                        DEPARTMENTS                              │
│                    (top of the hierarchy)                       │
└──────────┬──────────────┬───────────────┬────────────┬─────────┘
           │              │               │            │
        DOCTORS        NURSES          ROOMS      APPOINTMENTS
           │                              │            │
     ┌─────┼──────┐                  ADMISSIONS    PRESCRIPTIONS
     │     │      │                                    │
  MEDICAL  LAB   PRESCRIPTIONS ◄── MEDICATIONS ────────┘
  RECORDS TESTS
```

### Relationships Summary

| Table | Primary Key | Foreign Keys |
|---|---|---|
| Departments | department_id | head_doctor_id → Doctors |
| Doctors | doctor_id | department_id → Departments |
| Patients | patient_id | *(independent)* |
| Nurses | nurse_id | department_id → Departments |
| Rooms | room_id | department_id → Departments |
| Appointments | appointment_id | patient_id, doctor_id, department_id |
| Admissions | admission_id | patient_id, doctor_id, room_id |
| Medical Records | record_id | patient_id, doctor_id, appointment_id |
| Lab Tests | test_id | patient_id, doctor_id |
| Prescriptions | prescription_id | patient_id, doctor_id, appointment_id, medication_id |
| Medications | medication_id | *(independent)* |

---


---

### Prerequisites

- MySQL 8.0+ **or** Oracle Database 19c+ **or** SQL Server 2019+  
  *(Most queries are written in standard SQL with some MySQL-specific functions noted)*
- A SQL client — MySQL Workbench, DBeaver, SQL Server Management Studio, or similar

```

### SQL Topics Covered

This project was built to cover six core SQL areas systematically:

### 1. 🔤 Single-Row Functions
Transforming data one row at a time — string functions, date arithmetic, numeric rounding, and conditional formatting.

```sql
-- Format patient names and calculate age
SELECT CONCAT(f_name, ' ', l_name)           AS full_name,
       TIMESTAMPDIFF(YEAR, DOB, CURDATE())    AS age,
       UPPER(bloodtype)                        AS blood_type
FROM   Patients
ORDER BY age DESC;
```

### 2. 🔄 Conversion Functions & Conditional Expressions
`CASE WHEN`, `IF()`, `COALESCE()`, `NULLIF()`, `CAST()` — handling NULLs and writing if/else logic inside queries.

```sql
-- Classify patients by age group
SELECT f_name, l_name,
       CASE
         WHEN TIMESTAMPDIFF(YEAR, DOB, CURDATE()) < 18  THEN 'Child'
         WHEN TIMESTAMPDIFF(YEAR, DOB, CURDATE()) <= 60 THEN 'Adult'
         ELSE                                                 'Senior'
       END AS age_group
FROM   Patients;
```

### 3. 📊 Group Functions & Aggregation
`COUNT`, `SUM`, `AVG`, `MIN`, `MAX` — combined with `GROUP BY` and `HAVING` to produce summary statistics.

```sql
-- Room revenue potential by type
SELECT room_type,
       SUM(daily_rate * capacity) AS max_daily_revenue,
       COUNT(*)                   AS room_count
FROM   Rooms
GROUP BY room_type
HAVING SUM(daily_rate * capacity) > 5000
ORDER BY max_daily_revenue DESC;
```

### 4. 🔗 Multiple Tables — JOINs
`INNER JOIN`, `LEFT JOIN`, self-joins, and chaining multiple tables together.

```sql
-- Full appointment detail — 4 tables in one query
SELECT CONCAT(p.f_name, ' ', p.l_name)       AS patient,
       CONCAT(d.first_name, ' ', d.last_name) AS doctor,
       dep.dep_name                            AS department,
       a.appointment_date, a.status
FROM   Appointments a
JOIN   Patients     p   ON a.patient_id    = p.patient_id
JOIN   Doctors      d   ON a.doctor_id     = d.doctor_id
JOIN   Departments  dep ON d.department_id = dep.department_id
ORDER BY a.appointment_date;
```

### 5. 🪆 Subqueries
Scalar subqueries, `IN`, `NOT IN`, `EXISTS`, `NOT EXISTS`, correlated subqueries, and derived tables.

```sql
-- Patients who have appointments but NO medical record (data gap check)
SELECT f_name, l_name
FROM   Patients p
WHERE  EXISTS (
  SELECT 1 FROM Appointments a WHERE a.patient_id = p.patient_id
)
AND    NOT EXISTS (
  SELECT 1 FROM medical_records mr WHERE mr.patient_id = p.patient_id
);
```

### 6. ⊕ Set Operators
`UNION ALL` to combine results from multiple tables into one unified result set.

```sql
-- Combined staff directory
SELECT 'Doctor' AS role, first_name, last_name, salary FROM Doctors
UNION ALL
SELECT 'Nurse',           first_name, last_name, salary FROM Nurses
ORDER BY role, salary DESC;
```

### 7. 🪟 Window (Analytic) Functions
`ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, `NTILE()`, `LAG()`, `LEAD()`, `PERCENT_RANK()`, and running totals — all with `OVER()`, `PARTITION BY`, and `ORDER BY`.

```sql
-- Number each patient's appointments as visit 1, 2, 3...
SELECT patient_id,
       appointment_date,
       reason,
       ROW_NUMBER() OVER (
         PARTITION BY patient_id
         ORDER BY     appointment_date
       ) AS visit_number
FROM   Appointments;
```

### 8. 📦 CTEs — Common Table Expressions
The `WITH` clause for writing readable, modular multi-step queries.

```sql
-- Departments whose avg doctor salary exceeds the hospital average
WITH dept_avg AS (
  SELECT department_id,
         ROUND(AVG(salary), 0) AS avg_salary
  FROM   Doctors
  GROUP BY department_id
)
SELECT dep.dep_name, da.avg_salary
FROM   dept_avg      da
JOIN   Departments   dep ON da.department_id = dep.department_id
WHERE  da.avg_salary > (SELECT AVG(salary) FROM Doctors)
ORDER BY da.avg_salary DESC;
```

### 9. 🔐 User Access Control
`GRANT`, `REVOKE`, roles, system privileges, and object privileges.

```sql
-- Create a role and assign it
CREATE ROLE doctor_role;
GRANT SELECT, INSERT ON Patients     TO doctor_role;
GRANT SELECT, INSERT ON Appointments TO doctor_role;
GRANT doctor_role TO dr_james;
```

### 10. 🏗 Schema Management
`ALTER TABLE`, constraints, indexes, sequences, synonyms, and views.

```sql
-- Add a column, create an index, build a sequence
ALTER TABLE Patients ADD email VARCHAR(200);
CREATE INDEX idx_pat_lname ON Patients(l_name);
CREATE SEQUENCE patient_id_seq START WITH 1021 INCREMENT BY 1;
```

### 11. 📚 Data Dictionary Views
Querying Oracle's `USER_TABLES`, `USER_CONSTRAINTS`, `USER_INDEXES`, `USER_VIEWS`, `USER_SEQUENCES`, and `ALL_` / `DBA_` equivalents.

```sql
-- See all constraints on the Appointments table
SELECT constraint_name, constraint_type, status
FROM   USER_CONSTRAINTS
WHERE  table_name = 'APPOINTMENTS';
```

---

## Sample Queries

### Find currently admitted patients
```sql
SELECT CONCAT(p.f_name, ' ', p.l_name) AS patient,
       adm.diagnosis,
       adm.condition,
       adm.admission_date,
       r.room_number, r.room_type
FROM   Admissions adm
JOIN   Patients   p ON adm.patient_id = p.patient_id
JOIN   Rooms      r ON adm.room_id    = r.room_id
WHERE  adm.discharge_date IS NULL
ORDER BY adm.admission_date;
```

### Doctor performance summary
```sql
WITH appt_stats AS (
  SELECT doctor_id,
         COUNT(*)  AS total_appointments,
         SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END) AS completed
  FROM   Appointments
  GROUP BY doctor_id
)
SELECT CONCAT(d.first_name, ' ', d.last_name) AS doctor,
       d.specialization,
       COALESCE(a.total_appointments, 0)        AS appointments,
       COALESCE(a.completed, 0)                 AS completed
FROM   Doctors      d
LEFT JOIN appt_stats a ON d.doctor_id = a.doctor_id
ORDER BY appointments DESC;
```

### Room occupancy by department
```sql
SELECT dep.dep_name,
       COUNT(r.room_id)                                          AS total_rooms,
       SUM(CASE WHEN r.status = 'Occupied' THEN 1 ELSE 0 END)  AS occupied,
       ROUND(
         SUM(CASE WHEN r.status = 'Occupied' THEN 1.0 ELSE 0 END)
         * 100 / NULLIF(COUNT(r.room_id), 0)
       , 0)                                                       AS occupancy_pct
FROM   Departments dep
LEFT JOIN Rooms    r ON dep.department_id = r.department_id
GROUP BY dep.dep_name
ORDER BY occupancy_pct DESC;
```

## Key Learnings

Working through this project reinforced the following concepts in a practical, hands-on way:

**SQL Execution Order matters**  
SQL does not run in the order it is written. The actual order is `FROM → JOIN → WHERE → GROUP BY → HAVING → SELECT → ORDER BY`. Understanding this explains why you cannot use a `SELECT` alias in `WHERE`, and why `HAVING` (not `WHERE`) must be used to filter aggregated values.

**NULL is not zero and not empty**  
`NULL` means unknown. Any comparison or arithmetic with `NULL` returns `NULL`. `NOT IN` silently breaks when the subquery contains a `NULL` — always add `WHERE column IS NOT NULL` inside `NOT IN`, or switch to `NOT EXISTS`.

**EXISTS vs IN — know when each fits**  
`IN` compares against a list of values. `EXISTS` checks whether rows exist — it stops at the first match and is NULL-safe. For large tables, `EXISTS` is generally faster. `NOT EXISTS` is always preferred over `NOT IN` when working across tables.

**JOINs and subqueries are not competing tools**  
A `JOIN` is used when you need columns from another table in your output. A subquery in `WHERE` is used when you need a value from another table only for filtering — not to display. Sometimes a subquery contains its own `JOIN` — the join lives inside the subquery.

**Window functions vs GROUP BY**  
`GROUP BY` collapses rows. Window functions (`OVER()`) do not — they compute values across rows while keeping every row intact. You cannot do "each row compared against its group average" with `GROUP BY` alone. That is exactly what `PARTITION BY` inside a window function solves.

**Data integrity through constraints**  
`PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `CHECK`, and `UNIQUE` constraints enforce rules at the database level — not in the application. Disabling constraints during bulk loads and re-enabling them afterwards is standard practice, not a shortcut.

---

## Technologies Used

| Tool | Purpose |
| MySQL / SQL Server | Database engine used for development |
| MySQL Workbench / SSMS | SQL client for writing and running queries |
| SQL (DDL + DML + DCL) | Creating, populating, and querying the database |
| Oracle SQL dialect | Used for data dictionary views, sequences, DUAL, and analytic functions |
| Git / GitHub | Version control and project storage |

---

*Hospital Management Database — SQL Portfolio Project*  
*Built for learning. Documented for sharing.*
