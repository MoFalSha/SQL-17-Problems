
select *,
Cast ( NumberOfVehicles as float) / cast(TotalVehicles as float) as Perc

from
(
select Makes.Make,count(*) NumberOfVehicles
,(select count(*) from VehicleDetails) as TotalVehicles
from 
VehicleDetails inner join Makes on Makes.MakeID = VehicleDetails.MakeID
group by Makes.Make
)R1
order by NumberOfVehicles desc;
