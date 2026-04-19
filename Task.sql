--part1
--create a table Employees with columns: Id, FirstName, LastName, Salary.
create table Employees (
 Id int ,
 FirstName varchar(20),
 LastName varchar(20), 
 Salary decimal
)


--1- Create a stored procedure named GetAllEmployees that selects all rows from Employees.
go
create procedure sp_GetAllEmployees 
as
begin 
	select *
	from Employees
end


--2- Create a stored procedure GetHighSalaryEmployees with one input parameter @MinSalary which Select all employees with Salary > @MinSalary
go
create procedure sp_GetHighSalaryEmployees (@MinSalary decimal)
as
begin
	select *
	from Employees
	where Salary > @MinSalary
end


--3- Create AddEmployee SP with @FirstName, @LastName, @Salary which Insert a new row into Employees. 
go
create procedure sp_AddEmployee  (@FirstName varchar(20), @LastName varchar(20), @Salary decimal )
as
begin
	insert into Employees(FirstName,LastName,Salary)
	values (@FirstName, @LastName , @Salary)
end



--part2
Create  table EmployeeLog(
Id int primary key identity, 
EmployeeId int, 
Action varchar(20), 
ActionDate datetime2
)
go
create trigger trigger_1
on Employees
after insert 
as 
begin 
	insert into EmployeeLog(EmployeeId,Action,ActionDate)
	select Id, 'added' , getdate()
	from inserted
end
