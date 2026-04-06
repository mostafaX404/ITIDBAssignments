

---- part 1 


use ITI


--Write a query to select the highest two salaries in Each Department for instructors who have salaries. “using one of Ranking Functions”

select *
from (select  I.Ins_Name,  D.Dept_Name , ROW_NUMBER() over (partition by  D.Dept_Id order by I.Salary Desc) as RN
from Department D , Instructor I
where I.Dept_Id = D.Dept_Id) as new 
where new.RN = 1



-- Write a query to select a random  student from each department.  “using one of Ranking Functions”


select new.St_Id  , new.St_Fname , new.Dept_Id
from (
select * , ROW_NUMBER() over (partition by Dept_Id order by NEWID()) as RN 
from Student S 
)As new
where RN = 1 and new.Dept_Id is not null




---- part 2

use AdventureWorks2012


--Display the SalesOrderID, ShipDate of the SalesOrderHearder table (Sales schema)
--to designate SalesOrders that occurred within the period ‘7/28/2002’ and ‘7/29/2014’


select SalesOrderID , ShipDate
from Sales.SalesOrderHeader S
where S.DueDate between '7/28/2002' and '7/29/2014'



--Display only Products(Production schema) with a StandardCost below $110.00 (show ProductID, Name only)

select P.ProductID , p.Name
from Production.Product P
where P.StandardCost < 110



--Display ProductID, Name if its weight is unknown

select P.ProductID , P.Name
from Production.Product P 
where P.Weight is null


--Display all Products with a Silver, Black, or Red Color

select * 
from Production.Product P
where Color in ('Silver','Black','Red')


--Display any Product with a Name starting with the letter B

select * 
from Production.Product P
where P.Name like 'B%'


UPDATE Production.ProductDescription
SET Description = 'Chromoly steel_High of defects'
WHERE ProductDescriptionID = 3


--Then write a query that displays any Product description with underscore value in its description

select *
from Production.ProductDescription P
where P.Description like '%[_]%'


--Display the Employees HireDate (note no repeated values are allowed)

select DISTINCT  E.HireDate
from HumanResources.Employee E



--Display the Product Name and its ListPrice within the values of 100 and 120 the list should have the following format "The [product name] is only! [List price]" (the list will be sorted according to its ListPrice value)
 select  Concat ('The ' , P.Name ,' is ' ,' only! ' ,P.ListPrice) as ProductInfo
 from Production.Product P
 where P.ListPrice between 100 and 120



 --  part 3

 use ITI

 Go

 create function TheMonthNameOfDate(@InputDate Date)
 returns varchar(20)
 as 
 begin 
 declare @MonthName varchar(max);
 select @MonthName = DATENAME(MONTH,@InputDate)
 return @MonthName;
 end ;
 GO


 Select dbo.TheMonthNameOfDate('2024-03-11T14:57:57.7272011+02:00')



--Create a multi-statements table-valued function that takes 2 integers and returns the values between them.

GO
create Function ValuseBetween (@Start int , @End int )
returns @T table(vals int)
with Encryption
 as 
begin 

declare @Current int ;
set @Current = @Start


while @Current < @End

	begin

	insert into @T (vals)
	values(@Current);

	set @Current = @Current + 1 

	end

	return

end

Go

select * from  dbo.ValuseBetween(1,5)


--Create a table-valued function that takes Student No and returns Department Name with Student full name.

GO

create function StudentInfo (@Std_Id int) 
returns table As return (
 
 select concat(S.St_Fname,' ',S.St_Lname) as StudentFullName , D.Dept_Name
 from Student S , Department D
 where S.St_Id = @Std_Id and  S.Dept_Id = D.Dept_Id

 )




GO


select * from dbo.StudentInfo(1)



--4.	Create a scalar function that takes Student ID and returns a message to user 
--a.	If first name and Last name are null then display 'First name & last name are null'
--b.	If First name is null then display 'first name is null'
--c.	If Last name is null then display 'last name is null'
--d.	Else display 'First name & last name are not null'

go
create function UserMessage (@id int)
returns varchar(max)

begin 

	declare @Fname varchar(20)
	declare @Lname varchar(20)
	declare @out varchar(max)

	set @Fname =  (select S.St_Fname
					from Student S
					where S.St_Id = @id
				)

	set @Lname =  (select S.St_Lname
					from Student S
					where S.St_Id = @id
				)

	if @Fname is null and @Lname is null
		set @out = 'First name & last name are null'
	else if @Fname is null and @Lname is not null
		set @out = 'first name is null'
	else if @Fname is not null and @Lname is  null
		set @out = 'last name is null'
	else if @Fname is not null and @Lname is not null
		set @out = 'First name & last name are not null'

		return @out;
end 



go


select dbo.UserMessage(1111)

use iti

--Create a function that takes an integer which represents the format of the Manager hiring date and displays department name, Manager Name and hiring date with this format. 
 Go
create function Show (@input int)
returns @t table (Dep_Name varchar(20), ManName varchar (20), HirDate Date)
With Encryption
as

begin 
	
	select  @t = select * 
	from Department D
	where D.Manager_hiredate  = @input

return ; 

end 

Go