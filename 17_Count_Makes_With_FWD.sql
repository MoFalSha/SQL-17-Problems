

select count(distinct makes.Make) as MakeWithFWD
from VehicleDetails inner join Makes
on VehicleDetails.MakeID = Makes.MakeID
inner join DriveTypes on VehicleDetails.DriveTypeID = DriveTypes.DriveTypeID
where DriveTypeName = 'FWD'