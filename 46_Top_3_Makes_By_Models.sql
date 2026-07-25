select top 3 makes.Make,count(*) as NumberOfModels
from Makes inner join MakeModels
on Makes.MakeID = MakeModels.MakeID 
group by makes.Make
order by NumberOfModels desc