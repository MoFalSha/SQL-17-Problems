select  Max(NumberOfModels) as MaxNumberOfModels
from
(
select count(*) as NumberOfModels
from Makes inner join MakeModels
on Makes.MakeID = MakeModels.MakeID 
group by makes.Make
) R1
