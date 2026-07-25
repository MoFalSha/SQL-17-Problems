select makes.Make, count(*) as NumberOfModels
from Makes inner join MakeModels
on Makes.MakeID = MakeModels.MakeID
group by Makes.Make
having count(*) = (
select  Max(NumberOfModels) as MaxNumberOfModels
from
(
select count(*) as NumberOfModels
from Makes inner join MakeModels
on Makes.MakeID = MakeModels.MakeID 
group by Makes.MakeID
) R1
)
