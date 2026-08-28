 Select room_type,
       Count(*) as total_rooms,
       sum(case when status='Occupied' then 1 else 0 end) as occupied,
       round(
         sum(case when status='Occupied' then 1.0 else 0 end)
         / nullif(count(*), 0) * 100
       , 1) as occupancy_pct
from rooms
group by room_type
order by occupancy_pct desc;


 select bloodtype  ,count(*) as nop_BT
   from Patients
   where DOB < '1980-01-01'
   group by bloodtype 
   having count(*)> 1
   ORDER BY nop_BT desc;


with doctor_counts as
  (
  select specialization, count(years_exp) as doctor_counts
  from Doctors
  group by specialization
  )
  select specialization, doctor_counts
  from doctor_counts
  where doctor_counts >10;
