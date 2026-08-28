  grant select on Patients to doctor_role;
 grant update on medical_records to doctor_role;
 deny delete on patients to doctor_role;
 grant select,update on appointments to doctor_role;
 grant select,insert,update on medical_records to doctor_role;
 grant select,insert,update on admissions to doctor_role;
 grant select on medications to doctor_role;
 deny  delete on medical_records to doctor_role;
 deny delete on admissions to doctor_role;
 deny delete on medications to doctor_role;
 


 grant select on Patients to nurse_role
 grant select,update on appointments to nurse_role;
 grant select,insert,update on medical_records to nurse_role;
 grant select,insert,update on admissions to nurse_role;
 grant select on medications to nurse_role;
 deny delete on medical_records to nurse_role;
 deny delete on admissions to nurse_role;
 deny delete on medications to nurse_role;
 deny delete on Patients to nurse_role;

 GRANT SELECT ON Patients TO pharmacist_role;
GRANT SELECT, UPDATE ON medications TO pharmacist_role;
GRANT SELECT ON medical_records TO pharmacist_role;

DENY DELETE ON medications TO pharmacist_role;
DENY UPDATE ON Patients TO pharmacist_role;

GRANT SELECT, INSERT, UPDATE ON Patients TO receptionist_role;
GRANT SELECT, INSERT, UPDATE ON appointments TO receptionist_role;
GRANT SELECT ON Rooms TO receptionist_role;
GRANT SELECT ON staff TO receptionist_role;

DENY DELETE ON Patients TO receptionist_role;
DENY UPDATE ON medical_records TO receptionist_role;
DENY SELECT ON billing TO receptionist_role;
GRANT SELECT, INSERT, UPDATE ON billing TO receptionist_role;
DENY DELETE ON billing TO receptionist_role;


GRANT SELECT ON Patients TO lab_role;
GRANT SELECT ON medical_records TO lab_role;
GRANT SELECT, INSERT, UPDATE ON lab_tests TO lab_role;
DENY DELETE ON lab_tests TO lab_role;