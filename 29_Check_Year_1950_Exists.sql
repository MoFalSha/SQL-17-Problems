select found = 1
where
exists (
select top 1 r='y' from VehicleDetails
where VehicleDetails.Year = 1950
) 
