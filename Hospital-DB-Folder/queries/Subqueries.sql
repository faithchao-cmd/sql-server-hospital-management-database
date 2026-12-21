SELECT first_name, last_name,
       shift, salary
FROM   Nurses
WHERE  salary > (
    SELECT AVG(salary)
    FROM   Nurses
)
ORDER BY salary DESC;


SELECT f_name, l_name,
       insurance_provider,
       address
FROM   Patients
WHERE  patient_id IN (
    SELECT patient_id
    FROM   Prescriptions
    WHERE  refills_allowed > 3
      AND  patient_id IS NOT NULL
)
ORDER BY l_name;


 with doctor_counts as
  (
  select specialization, count(years_exp) as doctor_counts
  from Doctors
  group by specialization
  )
  select specialization, doctor_counts
  from doctor_counts
  where doctor_counts >10;

 
 select dep_name
from Departments dep
where department_id in (
           select 2 ,
           case when salary between 0 and  160000 then 'low salary'
		    when salary between 160000 and 200000 then 'Average salary'
			else 'high salary'
			end as total_salary
			from Doctors d
			where d.department_id = dep.department_id)
 order by dep_name;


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


