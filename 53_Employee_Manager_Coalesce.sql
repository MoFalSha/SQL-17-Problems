select E.Name,E.ManagerID,E.Salary, 
CASE
	When M.Name is Null then E.Name
	else M.Name
	end as ManagerName

from Employees as E left join Employees as M
on M.EmployeeID = E.ManagerID