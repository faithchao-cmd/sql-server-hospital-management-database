 with doctor_counts as
  (
  select specialization, count(years_exp) as doctor_counts
  from Doctors
  group by specialization
  )
  
  select specialization, doctor_counts
  from doctor_counts
  where doctor_counts >10;



with OutstandingPatients as
(
    select
        concat(p.f_name,' ',p.l_name) as Patients_name,
        b.total_amount,
        b.amount_paid,
        b.balance_due
    from billing b
	join Patients p
	on b.patient_id = p.patient_id
    where balance_due = 0
)

select *
from OutstandingPatients;



with DoctorAppointments as
(
    select
        doctor_id,
        count(*) as total_appointments
    from Appointments
    group by doctor_id
)

select *
from DoctorAppointments
where total_appointments > 2;



with AvailableRooms as
(
    select
        room_id,
        room_number,
        room_type
    from Rooms
    where status = 'Available'
)

select *
from AvailableRooms;