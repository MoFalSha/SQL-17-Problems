select E.Name,E.ManagerID,E.Salary, M.Name as ManagerName

from Employees as E left join Employees as M
on M.EmployeeID = E.ManagerID