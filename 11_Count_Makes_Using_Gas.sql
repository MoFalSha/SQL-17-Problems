
select count(*) as TotalMakesRunsGas
from
(
select distinct makes.Make , FuelTypes.FuelTypeName 
from VehicleDetails inner join Makes
on VehicleDetails.MakeID = makes.MakeID
inner join FuelTypes on VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID
where FuelTypeName = N'GAS'
) R1