select Vehicle_Display_Name
from VehicleDetails
where Engine_CC = (select min(Engine_CC) as MinimumEnginceCC from VehicleDetails)