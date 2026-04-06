


--part 1 



--Create a view that displays the student's full name, course name 
--if the student has a grade more than 50.

use ITI


Go

create view StudentMoreThan50 as 
select S.St_Fname +' '+ S.St_Lname as FullName ,C.Crs_Name As CourseName , SC.Grade as Grade
 from Student S , Course C , Stud_Course SC
where SC.St_Id = S.St_Id and Sc.Crs_Id = C.Crs_Id and SC.Grade > 50 

Go


select * from dbo.StudentMoreThan50



--Create an Encrypted view that displays manager names and the topics they teach. 





--Create a view that will display Instructor Name, Department Name for the ‘SD’ or ‘Java’ Department “use Schema binding” and describe what is the meaning of Schema Binding

Go
create view Display1 

as
select I.Ins_Name , D.Dept_Name 
from Instructor I , Department D
where I.Dept_Id = D.Dept_Id and D.Dept_Name in ('SD','Java')


Go


select * from dbo.Display1




--Create a view “V1” that displays student data for students who live in Alex or Cairo. 
--Note: Prevent the users to run the following query 
--Update V1 set st_address=’tanta’
--Where st_address=’alex’;

Go
create view V1 
WITH SCHEMABINDING

as

select *
from Student S
where S.St_Address in('Alex','Cairo')



Go




--Create a view that will display the project name and the number of employees working on it. 
--(Use Company DB)


use MyCompany


Go
create view ProjectInfo
as

select P.Pname , Count(E.SSN) as Counte
from Employee E,Project P
where P.Dnum = E.Dno
group by Pname


GO


select * from ProjectInfo 



--Create a view named   “v_clerk” that will display employee Number ,project Number, the date of hiring of all the jobs of the type 'Clerk'.

GO

create view v_clerk
as

select E.SSN , W.Pno
from Employee E , Works_for W 
--where E.SSN = W.ESSn and 


go



use [SD32-Company]
--Create view named  “v_without_budget” that will display all the projects data without budget
go



go

create view v_without_budget2 
as

select P.ProjectName as ProjectName, P.ProjectNo as ProjectNumber 
from HR.Project P

go



select * from v_without_budget2


--Part2


--(((1)))


use ITI

go
create procedure PS_1 
as
begin
	select D.Dept_Name, Count(S.St_Id) as StudentNumber
	from Student S ,Department D 
	where D.Dept_Id = S.Dept_Id 
	group by D.Dept_Name
end

go

--procedure calling 
PS_1



--(((2)))


use MyCompany 

go

create procedure PS_2 
as

begin 



declare @num int ;

select @num = count (E.SSN)
from  Employee E , Works_for W
where  W.ESSn = E.SSN  and Pno = 100

if @num >= 3
begin
select 'The number of employees in the project 100 is 3 or more' as Resualt
end

else
begin

select 'The following employees work for the project 100 : ' + E.Fname +' '+E.Lname as Resualt
from Employee E , Works_for W
where W.ESSn = E.SSN  and Pno = 100 
end 

end 

go


--procedure calling 
PS_2



go
Create Procedure PS_32 @old_id int, @new_id int, @project_num int
as
begin

Update Works_for
Set ESSn = @new_id
where ESSn = @old_id and Pno = @project_num

end
go


--part 3 


--Create a stored procedure that calculates the sum of a given range of numbers

go
create procedure PS_41 @Start int , @End int , @Sum int output
as

begin 

set @Sum = 0 ;
declare @C int  ; 
set @C = @Start;

while @C <= @End
begin 
set @Sum = @Sum + @C;
Set @C = @C + 1 ; 
end

end

go




DECLARE @result INT;
EXEC PS_41 @Start = 1, @End = 10, @Sum = @result OUTPUT;
SELECT @result AS SumResult;



--Create a stored procedure that calculates the area of a circle given its radius

go
create or alter Procedure Calc_Circle_Area @Radius float ,@Area float Output
as
begin
 
set @Area = PI() * POWER(@Radius , 2)

end
go



declare @R float=0;
exec Calc_Circle_Area @Radius= 7 ,  @Area = @R Output
Select @R as Area




--Create a stored procedure that calculates the age category based on a person's age ( Note: IF Age < 18 then Category is Child and if  Age >= 18 AND Age < 60 then Category is Adult otherwise  Category is Senior)

go
create Procedure Age_Cat @Age int 
as

begin 

if @Age<9 
begin
select 'You are child !' as Category_age
end

else if @age > 9 and @Age<60
begin 
select 'You are Adult !' as Category_age
end

else 
begin 
select 'You are grand !' as Category_age
end
end 
go



Age_Cat 23



--Create a stored procedure that determines the maximum, minimum, and average of a given set of numbers ( Note : set of numbers as Numbers = '5, 10, 15, 20, 25')


go
create or alter procedure SP_00 @input varchar(max) 
as
begin 

declare @Mytable table(number int)


	insert into @Mytable (number)
	select Cast(value as int )
	from string_split(@input,',',1)

	select max(number) as maximun , min(number) as minimum ,Avg(CAST(number as float)) as avrage 
	from @Mytable

end
go

SP_00 '5,6,7'




--part 4 :


