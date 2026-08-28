 --simple select queries
select first_name , last_name ,specialization
 from Doctors;

 select f_name , l_name , gender
 from Patients
 where gender = 'F';

 select dep_name,location,floor_nop
 from Departments
 where location = 'Block A' and floor_nop ='Floor 2';

 SELECT medication_id , name
 from medications;

  select doctor_id,first_name,last_name,salary
  from Doctors
  where salary > 180000;

  select appointment_id ,appointment_date
  from appointments
  where appointment_date > '2025-01-01';

  SELECT *
FROM appointments
WHERE appointment_date > '2025-01-01';

select *
from nurses
where genger = 'M';

select * 
from nurses 
where salary > 65000
and shift = 'Morning';

select * 
from Doctors
where years_exp > 12
order by years_exp desc;

select f_name, l_name 
from Patients
where l_name like '%C%';

select distinct bloodtype
from Patients
EOF
echo "01 done";


