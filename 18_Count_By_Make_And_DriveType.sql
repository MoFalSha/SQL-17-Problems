

select Makes.Make,DriveTypes.DriveTypeName, count(*) as Total
from VehicleDetails inner join Makes
on VehicleDetails.MakeID = Makes.MakeID
inner join DriveTypes on VehicleDetails.DriveTypeID = DriveTypes.DriveTypeID
group by Makes.Make,DriveTypes.DriveTypeName
order by Make asc, Total desc