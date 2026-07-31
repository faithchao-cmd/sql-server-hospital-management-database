 --created an alert table 
	create table Alert_log
	(
	alert_id int identity(1,1) primary key,
	medication_id int,
	stock_quantity decimal(10,2),
	alert_message varchar(200),
	alert_date datetime default getdate()
    );


	create trigger tr_LowMedicationStock
on medications
after update
as
begin
    insert into Alert_log
    (
        medication_id,
        stock_quantity,
        alert_message,
        alert_date
    )
    select
        medication_id,
        stock_quantity,
        'Medication stock has reached 200 units or below. Reorder immediately.',
        getdate()
    from inserted
    where stock_quantity <= 200;
end;

	create trigger tr_PatientAdmission
    on Admissions
    after insert
    as
    begin
    update Rooms
    set status = 'Occupied'
    where room_id in
    (
        select room_id
        from inserted
    );
   end;


    create trigger tr_NewMedicalRecord
   on medical_records
   after insert
   as
   begin
    update medical_records
    set record_date = getdate()
    where record_id in
    (
        select record_id
        from inserted
        where record_date is null
    );
   end;
