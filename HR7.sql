--1
select first_name|| ' ' || last_name,to_char(hire_date,'dd month,yyyy'),nvl(commission_pct,0),
to_char(salary,'99999.00') from employees
where department_id=&dep_id;
--2
select sum(len),avg(len),max(len),min(len) from(
select length(first_name||last_name) len from employees);
--3
select country_name,lpad(country_name,20,'-') yeni,
substr(lpad(country_name,20,'-'),1,10) yeni2
from countries;
--4
select country_name,count(*) say,avg(salary) from employees e inner join departments d
on e.department_id=d.department_id inner join locations l on d.location_id=l.location_id inner join 
countries c on l.country_id=c.country_id
group by country_name;

--5
with dep_info as(
select department_id,avg(salary) avg_sal from employees
group by department_id)
select first_name,last_name,salary,e.department_id,avg_sal, 
rank() over(partition by e.department_id order by salary desc) sira,
case 
when salary> avg_sal then 'Boyukdur'
when salary< avg_sal then 'Kicikdir'
else 'Beraberdir'
end muqayise
from employees e inner join dep_info d
on d.department_id=e.department_id
;
--6
select d.department_id,department_name from employees e 
right join departments d 
on e.department_id=d.department_id
where e.employee_id is null;
--7
select l.country_id,l.street_address,
length(regexp_replace(l.street_address,'[^A-Za-z]','',1,0,'i'))
from locations l join locations o
on l.country_id=o.country_id;
--8
select email,substr(email,1,length(first_name)) as ad,
substr(email,length(first_name)+1,length(last_name)) as soyad from(
select first_name,last_name,replace(lower(first_name || last_name),' ','') || '@gmail.com' as email from employees);
--9
select e.*,months_between(sysdate,hire_date)/12 as staj from employees e
where mod(employee_id,2)=0 and months_between(sysdate,hire_date)/12 > 20;
--10
select first_name,last_name,salary,department_name from(
select first_name,last_name,salary,department_name,
dense_rank() over(order by salary desc) rn from employees e inner join departments d
on e.department_id=d.department_id)
where rn=22;



select concat(first_name,last_name) full_name,
length(replace (first_name||last_name,' ',''))
from employees;

select first_name,salary,
row_number() over(order by salary desc)
from employees
fetch first 5 rows only;


SELECT *
FROM (
    SELECT * 
    FROM employees
    ORDER BY salary DESC
)
WHERE ROWNUM <= 5;

select department_id,sum(salary)
from employees
group by department_id;


select e.department_id,d.department_name,first_name,salary
from employees e inner join departments d
on e.department_id=d.department_id;


select * from employees
where salary> (select avg(salary) from employees);

select first_name,salary,
dense_rank() over(order by salary desc)
from employees;




--1
explain plan for
select e.*,city,country_name from employees e inner join departments d
on e.department_id=d.department_id inner join locations l
on l.location_id=d.location_id inner join countries c
on l.country_id=c.country_id
where hire_date >= date '2005-01-01' and hire_date < date '2006-01-01';

create index idx_emp_hire_date
on employees(hire_date);

select * from table(dbms_xplan.display);
--2
alter table students_info
add  gender varchar2(30);

create bitmap index idx_emp_gender
on students_info(gender);
--3
select * from user_ind_columns
where upper(table_name)='EMPLOYEES';

select * from user_indexes
where upper(table_name)='EMPLOYEES';
--4
drop index EMP_DEPARTMENT_IX;
drop index EMP_MANAGER_IX;
drop index EMP_JOB_IX;
drop index EMP_NAME_IX;
drop index IDX_EMP_HIRE_DATE;
Alter table employees
drop constraint EMP_EMAIL_UK;
Alter table employees
drop constraint EMP_EMP_ID_PK;
--5
--B
--6
--C
--7
create index idx_emp_upper_last_name
on employees(upper(last_name));
--8
create sequence sq_hr
start with 100
increment by 1;
--9
create sequence sq_temp
start with 1
increment by 10;
--10
create sequence sq_test
  start with 1000
  increment by -10
  minvalue 0
  maxvalue 1000;

--11
insert into students
select max(id) +1,
'Nermin',
'Hesenova',
'nerminhesenova@gmail.com',
null
from students;

insert into students
select max(id) +1,
'Banu',
'Ismayilova',
'bamuismayilova@gmail.com',
null
from students;


insert into students
values(sq_hr.nextval,'Zehra','Abdullayeva','zehraabdullayeva@gmail.com',null);

insert into students
values(sq_hr.nextval,'Sevda','Pasayeva','sevdapasayeva@gmail.com',null);

insert into students
values(sq_hr.nextval,'Ferid','Abbasova','feridabbasov@gmail.com',null);

insert into students
values(sq_hr.nextval,'Elnur','Rzayev','elnuerzayev@gmail.com',null);

insert into students
values(sq_hr.nextval,'Esmira','Qurbanova','esmiraqurbanova@gmail.com',null);

insert into students
values(sq_hr.nextval,'Sevil','Javadova','seviljavadova@gmail.com',null);

insert into students
values(sq_hr.nextval,'Rufet','Ehmedli','rufetehmedli@gmail.com',null);

insert into students
values(sq_hr.nextval,'Samir','Ramazanov','samirramazanov@gmail.com',null);

--12
alter sequence sq_test
minvalue 0
maxvalue 1100
cycle;
--13
--A,C,D
--14
--10,8,6,4,2,0,10,8,6,4,2,0...













