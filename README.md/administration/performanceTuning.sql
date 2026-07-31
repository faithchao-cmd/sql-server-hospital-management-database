 set statistics io on;
set statistics time on;

select *
from Patients 
where l_name = 'Cole';

set statistics io off;
set statistics time off;
