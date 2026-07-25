select Makes.Make,NumberOfVehicles = count(*)
from VehicleDetails inner join Makes
on Makes.MakeID = VehicleDetails.MakeID
where VehicleDetails.Year between 1950 and 2000
group by Makes.Make
having count(*) > 12000
order by NumberOfVehicles desc