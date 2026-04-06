
-- assignment 03 --

						--- part 1 ---
create database music

use music


create table musican  (
Id int primary key identity(1,1) ,
MusicanName varchar(20) ,
Ph_number int ,
City varchar(20),
Street varchar(30)
)


create table Instrument (

InsName  varchar(20) primary key ,
InsKey int not null

)


create table Album (

id int primary key identity(1,1),
Tittle varchar(20) not null ,
AlbumDate Date ,
Mus_id int references musican(Id)

)

create table Song (

SongTitle varchar(20) not null primary key,
Author varchar(30) not null 

)


create table Album_song(
Album_id int references Album(id) ,
SongTitle varchar(20) references Song(SongTitle) primary Key

)


create  table Mus_song ( 

mus_id int references musican(Id),
Song_tittle varchar(20) references Song(SongTitle),
primary key (mus_id,Song_tittle)

)


create table Mus_instroment (
mus_id int references musican(Id),
Ins_name varchar(20) references Instrument(InsName)
primary key (mus_id,Ins_name)
)


						--- part 2 ---



use MyCompany


--	Display all the employees Data.

select * 
from Employee


--Display the employee First name, last name, Salary and Department number.

select Employee.Fname , Employee.Lname ,Employee.Salary , Employee.Dno
from Employee


--Display all the projects names, locations and the department which is responsible for it.

select P.Pname , P.Plocation , D.Dname , P.Dnum
from Project P , Departments D
where  D.Dnum = P.Dnum 


-- If you know that the company policy is to pay an annual commission 
-- for each employee with specific percent equals 10% 
-- of his/her annual salary .Display each employee full name 
-- and his annual commission in an ANNUAL COMM column (alias).

SELECT 
    CONCAT(E.Fname, ' ', E.Lname) AS full_name,
    E.Salary * 0.10 AS ANNUAL_COMM
FROM 
    Employee E;
	

--Display the employees Id, name who earns more than 1000 LE monthly.


select E.SSN , E.Fname , E.Salary
from Employee E
where Salary > 1000


--Display the employees Id, name who earns more than 10000 LE annually.

select E.SSN , E.Fname , E.Salary
from Employee E
where Salary*12 > 10000



-- Display the names and salaries of the female employees 

select CONCAT(E.Fname,' ',E.Lname) as FullName , E.Salary 
from Employee E
where Sex = 'F'


--Display each department id,
--name which is managed by a manager with id equals 968574.

select D.Dnum , D.Dname 
from Departments D
where MGRSSN = 968574



--Display the ids, names and locations of  the projects 
--which are controlled with department 10.

select P.Pnumber ,  P.Pname , CONCAT(P.City ,' ' , p.Plocation) as locations
from Project P , Departments D
where P.Dnum = 10


--Insert your personal data to the employee table as a new employee
--in department number 30, SSN = 102672, Superssn = 112233, salary=3000.


insert into Employee (Fname , Lname , SSN , Dno , Superssn , Salary)
values ('mostafa' , 'gamal', 102672 , 30 ,112233 , 13000 )


--Insert another employee with your friend's personal data as a new employee in department number 30,
--SSN = 102660, but don’t enter any value for salary or manager number to him.

insert into Employee(Fname,Lname,Dno,SSN)
values ('ali','ali',30,102660)



--Upgrade your salary by 20 % of its last value.



update Employee
set Salary =Salary +   Salary * 0.20
where SSN = 102672

						--- part 3 --

	

--Get all instructors Names without repetition

use ITI


select DISTINCT  Instructor.Ins_Name
from Instructor



--Display instructor Name and Department Name 
--Note: display all the instructors if they are attached to a department or not


select I.Ins_Name , D.Dept_Name 
from Instructor I , Department D 
where D.Dept_Id = I.Dept_Id



--Display student full name and the name of the course he is taking
--For only courses which have a grade  

select CONCAT(S.St_Fname,' ',S.St_Lname) , C.Crs_Name , SC.Grade
from Student s ,  Course C , Stud_Course SC
where SC.Crs_Id = C.Crs_Id and S.St_Id = SC.St_Id


-- Bounus


select @@VERSION
--it returns details about the SQL Server version, edition and other  information

 select @@SERVERNAME
 -- it returns  the name of the SQL Server instance.
 


 ---Part 4 ----

 use MyCompany

--Display the Department id, name and id and the name of its manager.

select D.Dname , D.Dname , Concat(E.Fname,' ',E.Lname) as ManagerName
from Departments D , Employee E
where E.SSN = D.MGRSSN

--Display the name of the departments and the name of the projects under its control.

select D.Dname , P.Pname
from Departments D , Project P 
where P.Dnum = D.Dnum


--Display the full data about all the dependence associated 
--with the name of the employee they depend on .

select D.ESSN ,Concat(E.Fname,' ',E.Lname) As EmployeeName ,D.Dependent_name ,D.Bdate ,D.Sex
from Dependent D , Employee E 
where E.SSN =  D.ESSN


--Display the Id, name and location of the projects in Cairo or Alex city.


select P.Pnumber , P.Pname , Concat(P.City ,' -- ' ,P.Plocation) as location
from Project P
where City In ('Cairo' , 'Alex')



--Display the Projects full data of the projects with a name starting with "a" letter.

select * 
from Project P 
where Pname like 'a%'


--display all the employees in department 30 whose salary from 1000 to 2000 LE monthly

select *
from Employee E , Works_for W
where E.SSN =  W.ESSn and E.Dno = 30 and Salary between 1000 and 2000



--Retrieve the names of all employees in department 10 who work more than or equal 10 hours per week on the "AL Rabwah" project.

select concat(E.Fname , ' ' , E.Lname ) as Employee_Name  , P.Pname , W.Hours
from Employee E, Works_for W , Project P
Where E.Dno = 10 and  E.SSN =  W.ESSn and W.Hours >= 10 and W.Pno = P.Pnumber and P.Pname = 'AL Rabwah'


--Find the names of the employees who were directly supervised by Kamel Mohamed.

select concat(E.Fname , ' ' , E.Lname ) as Employee_Name 
from Employee E ,Employee Sup
where E.Superssn = sup.SSN and sup.Fname = 'Kamel' and sup.Lname = 'Mohamed'



--Retrieve the names of all employees and the names of the projects they are working on, sorted by the project name.

select concat(E.Fname , ' ' , E.Lname ) as Employee_Name  , P.Pname
from Employee E , Project P   , Departments D
where E.Dno = D.Dnum and P.Dnum = D.Dnum
order by P.Pname



--For each project located in Cairo City , find the project number,
--the controlling department name ,the department manager last name ,address and birthdate.


select P.Pnumber , D.Dname ,  E.Lname , E.Address , E.Bdate
from Project P, Departments D , Employee E
where P.City in ('cairo') and P.Dnum = D.Dnum and D.MGRSSN = E.SSN 



--Display All Data of the managers

select * , D.Dname
From Employee E , Departments D 
where D.MGRSSN = E.SSN 


--Display All Employees data and the data of their dependents even if they have no dependents.


select * 
From Employee E , Dependent D 
where D.ESSN = E.SSN