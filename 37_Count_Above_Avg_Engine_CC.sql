
select count(*) as NumberOfVehiclesAboveAverageEngineCC
from
(
Select VehicleDetails.Vehicle_Display_Name from VehicleDetails
where Engine_CC > ( select  Avg(Engine_CC) as AverageEngineCC  from VehicleDetails )
)R1