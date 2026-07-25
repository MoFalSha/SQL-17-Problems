
select *
from
(
select Vehicle_Display_Name,Year,Age = YEAR(GetDate()) - Year
from VehicleDetails
) R1
where Age between 15 and 25