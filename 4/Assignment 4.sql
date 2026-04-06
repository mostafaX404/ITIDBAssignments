--ASSIGNMENT 04
					--- Part 1 --- 


use ITI


--Retrieve a number of students who have a value in their age

select count(*)
from Student
where Student.St_Age is not null


--Display number of courses for each topic name 

select C.Crs_Name , COUNT(*)
from Course C
group by C.Crs_Name 


--Select Student first name and the data of his supervisor 

select S.St_Fname , Sup.*
from Student S , Student Sup
where S.St_super = Sup.St_Id


--Display student with the following Format (use isNull function)

select ISNULL(S.St_Id,00)As ID,
	   Concat (ISNULL(S.St_Fname,'No_Data') ,' ' , ISNULL(S.St_Lname,'No_Data')) As Fukk_Name,
	   ISNULL(D.Dept_Name,'No_Data') as Deparment_Name
	
from Student S,Department D
where S.Dept_Id = D.Dept_Id


--Select instructor name and his salary but if there is no salary display value ‘0000’ . “use one of Null Function” 


select ISNULL(I.Ins_Name , 'No_Data') , ISNULL(I.Salary , 0000 )
from Instructor I



--Select Supervisor first name and the count of students who supervises on them

select Sup.St_Fname , Count(S.St_Id)
from Student S, Student Sup 
where S.St_super = Sup.St_Id
Group by Sup.St_Fname




--Display max and min salary for instructors

Select MAX(I.Salary) as Max_Salary, MIN(I.Salary) as Min_Salary
from Instructor I



--Select Average Salary for instructors 
Select AVG(I.Salary) as AVG_Salary
from Instructor I





---- Part 2 -----

Use MyCompany

--For each project, list the project name and the total hours per week (for all employees) spent on that project.

select P.Pname, SUM(W.Hours)
from Project P,Works_for W 
where W.Pno = P.Pnumber
Group by P.Pname


--For each department, retrieve the department name and the maximum, minimum and average salary of its employees.

select D.Dname , MAX(E.Salary) As Max_Salary ,
	   Min(E.Salary) As Min_Salary, AVG(E.Salary) As AVG_Salary 
from Departments D , Employee E
where E.Dno = D.Dnum
Group by D.Dname


