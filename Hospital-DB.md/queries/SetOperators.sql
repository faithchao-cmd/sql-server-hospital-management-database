 SELECT 
    combined_staff.department_id,
    SUM(combined_staff.salary) AS total_department_payroll,
    AVG(combined_staff.salary) AS average_salary
FROM (
    SELECT department_id, salary 
    FROM Doctors
    
    UNION ALL 
    
    SELECT department_id, salary 
    FROM Nurses
) AS combined_staff
GROUP BY combined_staff.department_id
ORDER BY total_department_payroll DESC;


SELECT 'Doctor' AS role,
       first_name,
       last_name,
       salary
FROM   Doctors
UNION ALL
SELECT 'Nurse',
       first_name,
       last_name,
       salary
FROM   Nurses
ORDER BY role, salary DESC;



SELECT patient_id,
       appointment_date AS activity_date,
       'Appointment'    AS activity_type,
       status           AS detail
FROM   Appointments
UNION ALL
SELECT patient_id,
       admission_date,
       'Admission',
       diagnosis
FROM   Admissions
UNION ALL
SELECT patient_id,
       test_date,
       'Lab Test',
       test_name
FROM   Lab_Tests
ORDER BY patient_id, activity_date;
