select Vehicle_Display_Name,Year,Age = YEAR(GetDate()) - Year
from VehicleDetails
order by Age desc