-- DATABASE CREATION
create database company_db
use company_db
-- TABLE CREATION
create table employees( employee_id int primary key, first_name varchar(50), last_name varchar(50), email varchar(100), gender char (1), department varchar(500), job_title varchar(100), salary int, bonus int,hire_date date, manager_id int, city varchar(50), performance int , is_active tinyint)
-- GENERAL SELECTION FILTERING
select * from employees
select count(*) from employees
select first_name , last_name from employees where gender like "%F"
select employee_id from employees where salary>1500000
select * from employees where gender like"%F" and performance =4
select * from employees where regexp_like (city,'^[h b c]',"i")
select * from employees where regexp_like (city,'[aeiou]$',"i")
select city from employees where regexp_like (city,'[d]$',"i")
-- AGGREGATE FUNCzTIONS
select sum(salary) as total_salary from employees where salary > (select avg(salary) from employees)
select Avg(salary) from employees
select * from employees where salary > (select avg(salary) from employees)
select sum(salary) as totalsalary from employees where salary > (select avg(salary) from employees)
select * from employees where regexp_like(first_name,'^[aeiou]',"i") or manager_id=1 
select * from employees where gender like "F"  group by (select salary from employees where salary > 3500000)
select distinct count(first_name) from employees
-- USE OF ORDER BY FUNCTIONS
select * from employees order by salary desc
select * from employees order by department asc
-- USE OF ORDER BY FUNCTIONS WITH TWO VALUES
select * from employees
select first_name,department from employees order by department asc ,first_name asc
-- USE OF AGGREGATE FUNCTIONS
select sum(salary) as totalsalary from employees
select avg(performance) as averageperformance from employees where manager_id=1
select max(bonus) as maximum from employees
select * from employees where department="Engineering" and salary > 1000000
select * from employees where salary >=1500000
select * from employees where department="Engineering" or "Sales"
select * from employees where not department ="Engineering"
-- USE OF AND OR NOT
Select * from employees where department="Engineering" and salary >1000000
select * from employees where department="engineering" or "sales"
select * from employees where not department="engineering" 
-- USE OF GROUPBY FUNCTIONS
select count(employee_id),gender from employees group by gender
select * from employees
select department,count(employee_id)as total from employees group by department 
select count(employee_id), city from employees group by city
select avg(salary) ,department from employees group by department
select round(avg(salary)) ,department from employees group by department
select sum(bonus),department from employees group by department
select max(salary),department from employees group by department
select max(salary),department from employees group by department
select count(gender),gender from employees group by gender
select department ,sum(bonus) from employees group by department
select gender,count(gender) from employees group by gender
-- USE OF DISTINCT
select distinct(department) as department from employees
select distinct(department),sum(bonus)  from employees group by department
select distinct department, city from employees
select department ,count(*) as total_employees from employees group by department  having count(*)>5
select department ,count(*) as total_employees from employees group by department  having count(*)<5
-- USE OF FUNCTION OR
select * from employees  
select * from employees where city in ("mumbai","Delhi")
select * from employees where city in ("mumbai","Delhi") order by city
select * from employees where city in ("mumbai","Delhi") order by first_name desc
-- USE OF NULL VALUES
select employee_id,email from employees where regexp_like (email,'^[aeiou]','i') order by email asc
select * from employees where manager_id is null
select * from employees where is_active is not null
select * from employees where is_active is  null
-- USE OF UPDATE COMMANDS
Select * from employees
update  employees set performance =5 where employee_id=2
update employees set is_active = case when employee_id=3 then 0 when employee_id=6 then 0 end where employee_id in (3,6)
-- USE OF CASE STATEMENTS
Select * from employees
select first_name ,salary,case when salary>=2000000 then "high salary" when salary >=1000000 then "medium salary" else "low salary"  end as salary_category from employees
select max(salary) from employees where salary < (select max(salary) from employees )
select department,count(*) from employees group by department
select department,count(*) from employees where department="HR"
select department,max(salary) from employees where salary < max(salary) from employees group by department
select employee_id,manager_id from employees where manager_id=2
select sum(bonus),department from employees group by department
select department,max(salary) from employees group by department
select department,count(*) from employees group by department having count(*) > 5
-- USE OF LIKE COMMAND
select * from employees where first_name like "%a"
select * from employees where hire_date like"____-01-__"
select performance,count(*)from employees where performance >3 group by performance
-- USE OF DATE FUNCTIONS
select first_name,last_name,hire_date from employees order by hire_date asc
select * from employees where hire_date like"%05"
select * from employees where year(hire_date)=2023
select * from employees where hire_date between "2023-01-01" and "2023-12-31"
view tables 
show tables
describe employees excel sheet
describe employees
drop table `employees excel sheet`
select * from employees excel sheet
-- JOINS
Select first_name,last_name from employees outer join a.employees
-- INTERVIEW QUESTION PREPARATIONS
select * from employees
select count(*)as total_employees from employees
select count(*) from employees where department="Engineering"
select employee_id from employees where salary > 10000
select * from employees where city="Delhi"
select * from employees order by salary desc
select * from employees order by salary desc limit 5
select count(*),department from employees group by department
select department,count(*) as total from employees group by department having count(*)>5
select max(salary) as salary from employees where salary < (select max(salary) from employees)
select first_name,last_name,salary from employees where salary >(select avg(salary) from employees)
select department,max(salary) as salary from employees group by department
select department ,avg(salary) from employees group by department having avg(salary) > 100000
select * from employees where hire_date like "2023-%"
select * from employees where hire_date between '2023-01-01' and '2023-12-31'
select employee_id, first_name, second_name, salary, bonus, salary + bonus as total consumption from employees
select * from employees where manager_id is null
select gender,count(*) from employees group by gender 
select * from employees where performance > 3
select distinct salary from employees order by salary desc limit 1 offset 2
select department,sum(bonus) from employees group by department
select  email ,count(*) as duplicate_count from employees group by email having count(*)>1
select employee_id,salary from employees where salary > (select avg(salary) from employees)
-- ADDING ANOTHER TABLE AS FOREIGN TABLE
create table departments(department_id int primary key,department_name varchar(30),head_employee_id int, location varchar(30),annual_budget bigint);
alter table departments add column employee_count int
select * from departments
select * from departments where location="Bangalore"
select * from departments order by annual_budget 
select max(annual_budget)from departments
select sum(annual_budget) as total from departments
select department ,count(*) from employees group by department 
select department , avg(salary) from employees group by department
select department,count(*) as total from employees group by department having count(*)>5
select department,max(salary) as maximum from employees group by department
select * from employees inner join departments on employees.department=departments.department_name
select * from employees left join departments on employees.department=departments.department_name
select * from employees
select employee_id ,first_name,last_name from employees right join departments on employees.department=departments.department_name
select department,sum(salary) as total from employees join departments group by employees.department
-- RANKING EMPLOYEES BASED ON SALARY
select first_name,department,salary, dense_rank() over (partition by department order by salary desc) as salary_rank from employees
select first_name,department,salary, rank() over(partition by department order by salary desc) as employee_rank from employees
select first_name,department,salary, rank() over( order by salary desc) as employee_rank from employees
select first_name,department,salary,lag(salary) over(partition by department order by salary desc) as previous_salary from employees
select employee_id,first_name,department,salary,lead(department) over(partition by department order by employee_id desc)as next_department from employees
-- ALL INTERVIEW BASED QUESTIONS
-- BASIC SQL FUNCTION QUESTIONS
select * from employees
select * from departments
select * from employees where salary > 50000
select * from employees where department="HR"
select * from employees where gender ="F"
select * from employees where salary between 100000 and 200000 
select * from employees order by salary desc
select * from employees where first_name like "a%"
select distinct department from employees
select * from employees order by salary desc limit 5
-- AGGREGATE  FUNCTIONS
select count(*) from employees
select count( distinct(department)) as total_departments from employees
select avg(salary)from employees
select max(salary) from employees
select department, max(salary) as highest from employees group by department
select sum(salary) as annualbudget from employees
select department,sum(salary) as annual_budget from employees group by department limit 1
select department, count(*) from employees group by department
select sum(bonus) as total_bonus from employees
-- USE OF GROUPBY AND HAVING FUNCTIONS
select department,count(*) as total_employee from employees group by department
select department,avg(salary) as average from employees group by department
select department,max(salary) from employees group by department
select department,count(*) from employees group by department having count(*)>1
select department,avg(salary) from employees  group by department having avg(salary)>50000
select job_title,count(*) from employees group by job_title 
select e.first_name,d.department_name from employees e inner join departments d on e.department=d.department_name
select e.first_name,e.salary,d.department_name from employees e inner join departments d on e.department=d.department_name
select e.first_name,d.department_name from employees e inner join departments d on e.department=d.department_name where d.location='Bangalore'
select d.department_id ,e.first_name from departments d left join employees e on d.department_name=e.department
select d.department_name from departments d left join employees e on d.department_name=e.department
select d.department_name,e.first_name,e.last_name from departments d inner join employees e on d.head_employee_id=e.employee_id
select d.department_name,coalesce(sum(e.salary),0)as total-salary from departments d left join employees e on d.department_name=e.department group by d.department_name
select d.department_name,d.annual_budget,count(e.employee_id) as total_employee from departments d left join employees e  on d.department_name=e.department group by d.department_id
select e.first_name ,e.salary,e.department from employees e inner join departments d on e.department=d.department_name where e.salary >(select avg(e2.salary) from employees e2 where e2.department=e.department
select d.department_name,e.first_name,e.last_name ,e.email from departments d inner join employees e on d.head_employee_id=e.employee_id 
select e.first_name,d.annual_budget,d.department_name from employees e inner join departments d on e.department=d.department_name
select d.department_name,sum(e.salary) from departments d inner join employees e on e.department=d.department_name group by e.department order by e.department limit 2
select d.department_name,d.annual_budget,sum(e.salary) as total_salary from departments d inner join employees e on e.department=d.department_name group by d.department_name,d.department_id,d.annual_budget having sum(e.salary) > d.annual_budget *0.5
select first_name from employees where hire_date like"2023%"
select * from employees where hire_date like"2022%"
select first_name,hire_date,year(hire_date) as hire_year from employees
select employee_id,upper(first_name) as upper_case from employees
select first_name,char_length(email) as email_length from employees order by email limit 4
select year(hire_date) as hire_year,count(employee_id) as total_employee from employees group by year(hire_date) order by hire_year
