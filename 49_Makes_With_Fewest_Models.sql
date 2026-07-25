select makes.Make, count(*) as NumberOfModels
from Makes inner join MakeModels
on Makes.MakeID = MakeModels.MakeID
group by Makes.Make
having count(*) = (
select  Min(NumberOfModels) as MinNumberOfModels
from
(
select count(*) as NumberOfModels
from Makes inner join MakeModels
on Makes.MakeID = MakeModels.MakeID 
group by Makes.MakeID
) R1
)
