 create function fn_CalculateAge
  (
  @DateOfBirth date
  )
  returns int
  as 
  begin
   return datediff(year,@DateOfBirth,getdate());
   end;

--Test 
   select 
   patient_id,
   f_name,
   l_name,
   dbo.fn_CalculateAge(DOB) as Age
   from Patients;


   create function fn_OutstandingBalance
   (
   @ConsultationFee decimal(10,2),
   @RoomCharges decimal(10,2),
   @MedicationFee decimal(10,2),
   @LabTestFee decimal(10,2),
   @SurgeryCost decimal(10,2),
   @InsuranceCovered decimal(10,2),
   @AmountPaid decimal(10,2)
   )
   returns decimal(10,2)
   as 
   begin
   return coalesce(@ConsultationFee,0)
          + coalesce(@RoomCharges,0)
		  + coalesce(@MedicationFee,0)
		  + coalesce(@LabTestFee,0)
		  + coalesce(@SurgeryCost,0)
		  - coalesce(@InsuranceCovered,0)
		  - coalesce(@AmountPaid,0)
   end;

--Test 
   select dbo.fn_OutstandingBalance
   ( 2000,
    3000,
    4000,
	4000,
    0,
    6000,
	2000
	) as outstanding_balance