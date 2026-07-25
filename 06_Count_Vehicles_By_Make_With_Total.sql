select Makes.Make,count(*) NumberOfVehicles
,(select count(*) from VehicleDetails) as TotalVehicles
from 
VehicleDetails inner join Makes on Makes.MakeID = VehicleDetails.MakeID
group by Makes.Make
order by NumberOfVehicles desc;