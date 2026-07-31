  
		   --Upper and Lower
select upper (first_name) as Firstname, upper(last_name) as Surname , lower(specialization) as Specialization
from Doctors;

		   --Length
 select f_name ,len(l_name) as characterCount
 from Patients;

		   --replace
select first_name , last_name ,replace (email,'@hospital.com','@hospital.net')
from Doctors;

SELECT concat(first_name,' ',last_name) as names ,ROUND(salary,-3)
FROM Doctors;