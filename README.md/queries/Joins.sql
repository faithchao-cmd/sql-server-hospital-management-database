  1. INNER JOIN — nurse names with their department name
SELECT first_name, last_name, shift, dep_name
FROM   Nurses
INNER JOIN Departments
  ON Nurses.department_id = Departments.department_id;


-- 2. INNER JOIN — doctors with their department name
-- Using table aliases (dep, d) keeps the query readable

SELECT d.first_name, d.last_name,
       d.specialization,
       dep.dep_name AS department
FROM   Doctors     d
JOIN   Departments dep ON d.department_id = dep.department_id
ORDER BY dep.dep_name, d.last_name;


-- 3. JOIN + GROUP BY + AVG — average doctor experience per dept

SELECT dep.dep_name        AS department,
       ROUND(AVG(d.years_exp), 1) AS avg_experience,
       COUNT(d.doctor_id)          AS doctor_count
FROM   Departments dep
JOIN   Doctors     d ON dep.department_id = d.department_id
GROUP BY dep.dep_name
ORDER BY avg_experience DESC;



-- 4. JOIN + HAVING — departments with rooms, availability check
-- HAVING filters the grouped result AFTER aggregation

SELECT dep.dep_name,
       COUNT(r.room_id) AS total_rooms,
       SUM(CASE WHEN r.status = 'Available' THEN 1 ELSE 0 END) AS available
FROM   Departments dep
JOIN   Rooms       r ON dep.department_id = r.department_id
GROUP BY dep.dep_name
HAVING COUNT(r.room_id) > 1
   AND SUM(CASE WHEN r.status = 'Available' THEN 1 ELSE 0 END) >= 1
ORDER BY total_rooms DESC;



SELECT CONCAT(p.f_name, ' ', p.l_name) AS patient,
       CONCAT(d.first_name, ' ', d.last_name) AS doctor,
       dep.dep_name                     AS department,
       a.appointment_date,
       a.status,
       a.reason
FROM   Appointments a
JOIN   Patients    p   ON a.patient_id    = p.patient_id
JOIN   Doctors     d   ON a.doctor_id     = d.doctor_id
JOIN   Departments dep ON d.department_id = dep.department_id
ORDER BY a.appointment_date;