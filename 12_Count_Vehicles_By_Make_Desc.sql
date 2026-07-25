select Makes.Make, NumberOfVehicles = count(*)
from VehicleDetails inner join  Makes
on VehicleDetails.MakeID = Makes.MakeID
group by Makes.make
order by NumberOfVehicles desc
