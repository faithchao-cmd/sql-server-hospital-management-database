 SELECT first_name, last_name,
       salary,
       ROUND(
           PERCENT_RANK() OVER (ORDER BY salary) * 100
       , 1) AS salary_percentile
FROM   Doctors
ORDER BY salary DESC;


SELECT first_name, last_name,
       hire_date,
       LAG(hire_date, 1) OVER (
           ORDER BY hire_date
       ) AS prev_hire_date,
       DATEDIFF(
           DAY,
           LAG(hire_date, 1) OVER (ORDER BY hire_date),
           hire_date
       ) AS days_between_hires
FROM   Doctors
ORDER BY hire_date;



SELECT patient_id,
       appointment_date,
       reason,
       status,
       ROW_NUMBER() OVER (
           PARTITION BY patient_id
           ORDER BY     appointment_date
       ) AS visit_number
FROM   Appointments
ORDER BY patient_id, appointment_date;