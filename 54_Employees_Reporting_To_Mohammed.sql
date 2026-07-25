select Employees.Name,  Employees.Salary,Employees.ManagerID, Managers.Name
from Employees inner join Employees as Managers
on Managers.EmployeeID = Employees.ManagerID
where Managers.Name = 'Mohammed'