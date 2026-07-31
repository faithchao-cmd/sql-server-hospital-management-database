 -- run in master
 create login doctor_login
with password = 'Doctor2026';

create login nurse_login
with password = 'Nurse2026';

create login receptionist_login
with password = 'Receptionist2026';

create login pharmacist_login
with password = 'Pharmacist2026';

create login lab_login
with password = 'Lab2026';

-- in hospital database
create user doctor_user
for login doctor_login;

create user nurse_user
for login nurse_login;

create user receptionist_user
for login receptionist_login;

create user pharmacist_user
for login pharmacist_login;

create user lab_user
for login lab_login;