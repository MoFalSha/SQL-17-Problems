
select Makes.Make,TotalNumberOfDoors = sum(numdoors)
from VehicleDetails
inner join Makes on VehicleDetails.MakeID = Makes.MakeID
group by Makes.Make
having Makes.Make = 'Ford'
