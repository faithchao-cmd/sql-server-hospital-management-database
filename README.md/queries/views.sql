 CREATE VIEW HighEarningDoctors AS
SELECT doctor_id, first_name,last_name, Salary 
FROM Doctors
WHERE Salary > 150000;


CREATE VIEW HighEarningNurses AS 
SELECT nurse_id ,first_name ,last_name ,salary
FROM nurses
WHERE salary > 65000;

select *
from dbo.HighEarningNurses;

select *
from dbo.HighEarningDoctors;

drop view dbo.HighEarningNurses;
drop view dbo.HighEarningDoctors;

create view vw_PatientDirectory
as
select
patient_id, f_name,l_name,address
from Patients;

select * 
from vw_PatientDirectory;

create view vw_DoctorAppointments
as 
select concat(p.f_name,' ',p.l_name) as Patients_name,concat(d.first_name,' ',d.last_name)as doctors_name ,a.appointment_date,a.appointment_time
from appointments a
join Doctors d
on a.doctor_id = d.doctor_id
join Patients p
on a.patient_id = p .patient_id;



create view vw_BillingSummary
as
select concat(p.f_name,' ', p.l_name) as name,b.total_amount,b.insurance_covered,b.amount_paid,b.balance_due,b.payment_status
from billing b
join Patients p
on b.patient_id = p.patient_id;

create view vw_currentAdmissions
as
select concat(p.f_name,' ', p.l_name) as name ,a.room_id,a.admission_date,a.discharge_date
from admissions a
join Patients p
on a.patient_id = p.patient_id;

select * 
from vw_DoctorAppointments;

select * 
from vw_BillingSummary;

select *
from vw_currentAdmissions;
