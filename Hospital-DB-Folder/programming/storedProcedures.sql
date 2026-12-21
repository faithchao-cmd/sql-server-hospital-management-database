 create procedure
usp_SearchPatient
 @First_name varchar(50)
 as
 begin
 select patient_id,f_name,l_name,address
 from Patients
 where f_name = @First_name
 end;

 sp_helptext 'usp_SearchPatient';


 create procedure
 usp_DoctorsAppointments
 @Doctors_ID int 
 as
 begin 
 select concat(p.f_name,' ',p.l_name) as Patients_name,a.appointment_date,a.appointment_time
 from appointments a
 join Patients p
 on a.patient_id = p.patient_id
 join Doctors d
 on a.doctor_id = d.doctor_id
 where @Doctors_ID = d.doctor_id
 end;


 create procedure
 usp_RegisterPatient
 @PatientID int,
 @First_Name varchar(50),
 @Last_Name varchar(50),
 @Gender char,
 @DOB date,
 @Bloodtype varchar(5),
 @Address varchar(50),
 @Insurance_Provider varchar(50),
 @Registration_Date date
 as
 begin
 insert into Patients 
 (patient_id,
  f_name,
  l_name,
  gender,
  DOB,
  bloodtype,
  address,
  insurance_provider,
  registration_date
 )
 values
 (   @PatientID,
      @First_Name ,
       @Last_Name ,
	   @Gender ,
	   @DOB ,
	   @Bloodtype,
	   @Address ,
	   @Insurance_Provider ,
	   @Registration_Date 
	   )
 end;

 exec usp_RegisterPatient  
  '1021',
  'John',
  'Ngele',
  'M',
  '1985-09-22',
  'A+',
  'Teressa street B',
  'Blue Whale',
  '2025-01-18';

 create procedure
 usp_AvailableRooms
 @RoomID int 
  as 
 begin
 select *
 from Rooms
 where room_id = @RoomID
 end;

 create procedure
 usp_CancelAppointment
 @AppointmentID int
 as 
 begin 
 update appointments
 set status = 'Cancelled'
 where appointment_id = @AppointmentID;
 end;

 exec usp_CancelAppointment 1 ;
  
 create procedure usp_ProcessPayment
    @billing_id int,
    @payment decimal(10,2)
as
begin
    begin try
        begin transaction

        update billing
        set amount_paid = amount_paid + @payment,
            balance_due = balance_due - @payment
        where bill_id = @billing_id;
        commit transaction;

        print 'payment processed successfully.';

    end try
    begin catch
        rollback transaction;

        print error_message();

    end catch

end;