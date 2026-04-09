select salary,job_id,department_name,substr(department_name,-4,2)
from employees
where (job_id=FI_ACCOUNT or job_id=PU_CLERK) and salary>5000;



select '<5k' type, count(*) count from employees
where salary < 5000
union
select '5k-10k' type, count(*) count from employees
where salary between 5000 and 10000
union
select '>10 k' type, count(*) count from employees
where salary > 10000
order by count desc;


select salary ,count(*),
case when salary <5000 then '<5k'
when salary between 5000 and 10000 then '5k-10k'
when salary >10000 then '>10k'
else 0
end
from employees;



select * from(
select job_id from employees)
pivot(
count(*) for job_id in ('AC_MGR','FI_ACCOUNT','IT_PROG'));

select * from locations;

select postal_code,
regexp_count(postal_code,'[0-9]')
from locations;

select postal_code,
regexp_count(postal_code,'[A-Za-z]')
from locations;


select * from employees
where regexp_like(last_name,'^[cd]','i') and salary>6000;



with dep_info as(
select first_name,
last_name,salary,department_id,avg(salary)over(partition by department_id) avg_sal from employees)
select first_name,last_name,salary,department_id,avg_sal from dep_info;


select country_id,
regexp_replace(listagg(street_address,'-') within group (order by street_address),'[A-Za-z]',' ') 
from locations
group by country_id;

select country_id,
regexp_replace(listagg(street_address,'-'),'[A-Za-z]',' ') 
from locations
group by country_id;

select * from employees;


select phone_number,regexp_substr(phone_number,'^[0-9]{3}')
from employees;

select phone_number,regexp_substr(phone_number,1,3)
from employees;


select street_address,regexp_instr(street_address,'[A-Z]',1,2)
from locations;


select regexp_replace(regexp_replace( '          Hello                World           ',' ',''),'Hello','Hello ') from dual;



select regexp_replac(trim('          Hello                World           '), '\s+', ' ') from dual;


select regexp_replace('Mobil: 050-55-45-44, Tel: 012-123-45-67, Unvan Nizami 235','[^0-9]','') from dual;


select regexp_replace('alansoden@gmail.com','@.*',' ') from dual;






create table test(
id number,
name varchar2(50)

);
insert into test values(1,'Ulka');
select * from test;



create table teachers (
id number primary key,
first_name varchar2(50) not null,
last_name varchar2(50),
subject varchar2(50)
);

select * from teachers;

insert into teachers values(201,'Aygun','Quliyeva','SQL');
insert into teachers values(202,'Lale','Pasayeva','EXCEL');
insert into teachers values(203,'Leyla','Memmedli','POWER BI');
insert into teachers values(204,'Togrul','Novruzov','STATİSTİKA');

create table TEACHERS_ADD_İNFO (
id number primary key,
full_name varchar2(50) not null,
salary  number,
start_date date default(sysdate),
end_date date,
address varchar2(100),
constraint id_yoxla foreign key(id) references teachers(id)
);

insert into TEACHERS_ADD_İNFO(id,full_name,salary) values( 201,'Aygun Quliyeva',1000);
insert into TEACHERS_ADD_İNFO(id,full_name,salary) values( 202,'Lale Pasayeva',1000);
insert into TEACHERS_ADD_İNFO(id,full_name,salary) values( 203,'Leyla Memmedli',1000);
insert into TEACHERS_ADD_İNFO(id,full_name,salary) values( 204,'Togrul Novruzov',1000);

select * from TEACHERS_ADD_İNFO;





SELECT t.subject,
       t.id,
       ti.full_name,
       ti.salary,
       ti.start_date,
       ti.end_date,
       ti.address
FROM teachers t
JOIN TEACHERS_ADD_İNFO ti
ON t.id = ti.id;

select * from employees;



create table job_table as (
select * from employees
where job_id='IT_PROG'
);

select * from job_table;


CREATE TABLE job_t AS
SELECT *
FROM employees
WHERE job_id = 'IT_PROG';




create table  employeess(
id number primary key,
first_name varchar2(30) not null,
salary number);

insert into employeess(id,salary) values(1,5000);


create table students(

id number primary key,
name varchar2(30)
);

insert into students values(null,'Ali');


create table testt(
id number,
email varchar2(50) unique

);

insert into testt values (1,null);
insert into testt values (2,null);

select * from testt;




--Yekun
--1
select first_name,salary,'Employee ' || first_name || q'['s salary is ]' || salary || ' EUR'
from employees;
--2
select first_name as "Əməkdaş adı",salary as "Əməkdaşın maaşı"
from employees;
--3
select first_name,salary from employees
where salary between 5000 and 25000
order by salary desc
fetch first 25 rows only;
--4
select first_name  from employees
where commission_pct is not null and regexp_like(first_name,'^[A-E]');
--5
select department_id,last_name from employees
where department_id in (50,80,90) and (last_name like 'A%' or last_name like '%a');
--6
select * from employees
where salary<20000
order by salary desc
offset 5 rows;
--7
select * from employees
where salary >7000 and (department_id=50 or department_id=60 or department_id=80);
--8
select first_name,last_name,commission_pct,phone_number,department_name,replace(phone_number,'.','-')
from employees e inner join departments d 
on e.department_id=d.department_id
order by commission_pct nulls first;
--9
select first_name,last_name,salary,
rank() over(order by salary desc)
from employees;

select first_name,last_name,salary,
dense_rank() over(order by salary desc)
from employees;
--10
select * from locations;

select * from departments;

select first_name,salary,e.department_id,department_name,city
from employees e inner join departments d
on e.department_id=d.department_id inner join locations l
on d.location_id=l.location_id 
where salary>10000 and city='Oxford';
--11
select first_name,last_name,rn
from ( select first_name,last_name,
row_number() over(order by employee_id) rn from employees)
where rn between 20 and 40;
--12

select * from (select first_name,last_name,salary ,row_number() over(order by salary desc) rn from employees)
where rn=5;
--13
select * from (select first_name,last_name,salary,
rank() over(order by salary desc) rn from employees)
where rn=5;
--14
select *  from employees
where mod(employee_id,2)=0 and lower(first_name) like '%a_' and manager_id in (145,146,147)
order by salary desc;
--15
select * from employees
where regexp_like(first_name,'^..a') and regexp_like(last_name,'y..$');

--16

select
    department_id,
    count(*) say
from employees
group by rollup(department_id);


select
    department_id,
    job_id,
    count(*) say,
    sum(salary) cem_maas
from employees
group by rollup(department_id, job_id);



select
    manager_id,
    listagg(first_name, ',') within group(order by salary desc) emp_name
from employees
group by manager_id;








drop table students;




create table students (
id number primary key,
first_name varchar2(30) not null,
last_name varchar2(30),
email varchar2(50),
start_date date,
address varchar2(50)
);

select * from students;

Alter table students
add constraint email_uq unique (email);


Alter table students
add constraint email_yoxla check (email like '%@%');


Alter table students
add constraint boyuk_herf check (regexp_like(first_name,'^[A-Z]'));



Alter table students
drop constraint boyuk_herf;


Alter table students
add constraint boyuk_herf check (regexp_like(first_name,'^[:upper:]'));

ALTER TABLE students
DROP CONSTRAINT BOYUK_HERF;

ALTER TABLE students
ADD CONSTRAINT BOYUK_HERF
CHECK (REGEXP_LIKE(first_name, '^[A-Z]'));


insert into students values
(1,'Ulker','Abdullazade','ulkerabdullazade@gmail.com',to_date('10-03-2025','dd-mm-yyyy'),'Ataturk prospekti');
insert into students values
(2,'Togrul','Novruzov','togrulnovruzov@gmail.com',to_date('11-05-2024','dd-mm-yyyy'),'9 mkr');
insert into students values
(3,'Sedef','Ehmedli','sedefehmedli@gmail.com',to_date('06-04-2025','dd-mm-yyyy'),'20 yanvar');
insert into students values
(4,'Gunel','Aliyeva','gunelaliyeva@gmail.com',to_date('15-03-2026','dd-mm-yyyy'),'Gunesli');
insert into students values
(5,'Aynur','Axundzade','aynuraxundzade@gmail.com',to_date('22-08-2024','dd-mm-yyyy'),'Hezi Aslanov');
insert into students values
(6,'Sevil','Memmedli','sevilmemmedli@gmail.com',to_date('16-01-2026','dd-mm-yyyy'),'Neftciler');
insert into students values
(7,'Banu','Quliyeva','banuquliyeva@gmail.com',to_date('20-07-2025','dd-mm-yyyy'),'Ehmedli');
insert into students values
(8,'Fidan','Memmedova','fidanmemmedova@gmail.com',to_date('09-11-2025','dd-mm-yyyy'),'Genclik');
insert into students values
(9,'Rena','Abbasova','renaabbasova@gmail.com',to_date('05-09-2025','dd-mm-yyyy'),'8 mkr');
insert into students values
(10,'Murad','Ibrahimov','muradibrahimov@gmail.com',to_date('27-07-2025','dd-mm-yyyy'),'28 may');





create table students_info(
id number not null,
full_name varchar2(60),
subject varchar2(30) not null,
teacher_id number,
score number,
mobile_phone varchar2(30),
constraint f_id foreign key (id) references students (id)
);

select * from students_info;



rollback;

select * from students;


insert into students_info (id, full_name, subject, teacher_id, score, mobile_phone)
select id,
       first_name || ' ' || last_name full_name,
       'Math', 101, null, null
from students;

insert into students_info (id, full_name, subject, teacher_id, score, mobile_phone)
select id,
       first_name || ' ' || last_name full_name,
       'Physics', 102, null, null
from students;

insert into students_info (id, full_name, subject, teacher_id, score, mobile_phone)
select id,
       first_name || ' ' || last_name full_name,
       'Biology', 103, null, null
from students;



ALter table students_info add constraint score_yoxla check(score between 0 and 100);


update students_info
set score = 95
where full_name = 'Ulker Abdullazade'
  and subject = 'Math';

update students_info
set score = 80
where full_name = 'Murad Ibrahimov'
  and subject = 'Math';
  
update students_info
set score = 78
where full_name = 'Banu Quliyeva'
  and subject = 'Physics';
  
  
 select * from teachers_add_info; 
Alter table students
drop column address;
   
Alter table teachers_add_info
drop column address;


create table address(
id number primary key,
address1 varchar2(50),
address2 varchar2(50),
address3 varchar2(50)
);
  
  
  select * from teachers
;

insert into address(id,address1,address2,address3)
select id,address,null,null from students;

insert into address(id,address1,address2,address3)
select id,address,null,null from teachers;


INSERT INTO address (id, address1, address2, address3)
SELECT id,
       address AS address1,
       NULL ,
       NULL
FROM students
WHERE address IS NOT NULL;

rollback;


select * from TEACHERS_ADD_İNFO;

Alter table TEACHERS_ADD_İNFO
drop column end_date;

create table teachers_history (
id number primary key,
first_name varchar2(30),
last_name varchar2(30),
subject varchar2(30),
start_date date,
end_date date,
reason varchar2(50)
);

select * from teachers_history;
insert into teachers_history
values(1,'Sevil','Memmedova','Excel',to_date('12-05-2025','dd-mm-yyyy'),to_date('30-09-2025','dd-mm-yyyy'),'Transfer olundu');
insert into teachers_history
values(2,'Banu','Aliyeva','Sql',to_date('03-03-2024','dd-mm-yyyy'),null,null);
insert into teachers_history
values(3,'Sara','Quliyeva','Power bi',to_date('22-01-2026','dd-mm-yyyy'),to_date('30-09-2025','dd-mm-yyyy'),'Kontrakt legv olundu');
insert into teachers_history
values(4,'Fidan','Ehmedli','Math',to_date('16-02-2025','dd-mm-yyyy'),null,null);



select * from students;

insert into students 
values(11,'Sara','Babayeva','sarababayeva@gmail.com',to_date('21-01-2024','dd-mm-yyyy'));
insert into students 
values(12,'Vusale','Huseynova','vusalahuseynova@gmail.com',to_date('01-02-2024','dd-mm-yyyy'));
insert into students 
values(13,'Ali','Abbasov','aliabbasov@gmail.com',to_date('11-08-2025','dd-mm-yyyy'));

savepoint s1;

insert into students 
values(14,'Leyla','Ismayilova','leylaismayilova@gmail.com',to_date('10-04-2024','dd-mm-yyyy'));
insert into students 
values(15,'Sevda','Hajiyeva','sevdahajieva@gmail.com',to_date('25-05-2024','dd-mm-yyyy'));
insert into students 
values(16,'Aysel','Mehdiyeva','ayselmehdiyeva@gmail.com',to_date('09-11-2024','dd-mm-yyyy'));
insert into students 
values(17,'Gunay','Memmedli','gunaymemmedli@gmail.com',to_date('21-05-2024','dd-mm-yyyy'));
insert into students 
values(18,'Ferid','Hesenov','feridhesenov@gmail.com',to_date('13-03-2024','dd-mm-yyyy'));
insert into students 
values(19,'Zeyneb','Quliyeva','zeynabquliyeva@gmail.com',to_date('23-01-2025','dd-mm-yyyy'));
insert into students 
values(20,'Sebine','Rzayeva','sabinarzayeva@gmail.com',to_date('26-01-2024','dd-mm-yyyy'));

rollback to s1;

commit;








insert into students_info
values(1,'Sara Babayeva','Sql',104,90,'050-334-77-88');
rollback;
insert into students_info
values(2,'Vusale Huseynova','Excel',105,91,'051-234-76-88');
insert into students_info
values(3,'Ali Abbasov','Power bi',106,89,'051-254-71-48');
insert into students_info
values(4,'Leyla Ismayilova','Excel',107,86,'055-434-76-88');
insert into students_info
values(5,'Sevda Hajiyeva','Sql',108,99,'051-333-96-81');
insert into students_info
values(6,'Aysel Mehdiyeva','Power bi',109,92,'051-667-26-28');

savepoint s1;

rollback to s1;
insert into students_info
values(7,'Gunay Memmedli','Excel',110,85,'050-554-56-90');
insert into students_info
values(8,'Ferid Hesenov','Power bi',111,78,'051-774-86-47');
insert into students_info
values(9,'Zeyneb Quliyeva','Sql',112,96,'050-884-00-11');
insert into students_info
values(10,'Sebine Rzayeva','Excel',113,100,'051-993-56-66');

commit;

rollback;




select * from students;

savepoint before_changes;

update students
set email='banuquliyeva03@gmail.com'
where id=7;

update students 
set last_name = 'Qasimova'
where id=6;

rollback to before_changes;

update students
set last_name = 'Babayev'
where id=10;

commit;


select * from students_info;

savepoint s2;

update students_info
set score = 100
where id =1;

update students_info
set subject = 'Power bi'
where id = 9;

update students_info
set score = 99
where id=3;

rollback to s2;


commit;


select * from students;
select * from students_info;




delete from students
where id=1;

delete from students
where id = 10;

delete from students
where id=8;

savepoint s4;

rollback to s4;
commit;

savepoint s3;

delete from students_info
where id =10;

delete from students_info
where id=1;

delete from students_info
where id=8;

rollback to s3;
commit;

select * from employees
;
select * from departments;
select * from locations;
select * from regions;
select * from countries;



create table emp_5000 as(
select e.first_name,e.last_name,e.salary,l.city,c.country_name
from employees e inner join departments d
on e.department_id=d.department_id
inner join locations l on l.location_id=d.location_id
inner join countries c on c.country_id=l.country_id
where l.city = 'Seattle' and e.salary>5000);

select * from emp_5000;

create view v_emp_5000 as(
select e.first_name,e.last_name,e.salary,l.city,c.country_name
from employees e inner join departments d
on e.department_id=d.department_id
inner join locations l on l.location_id=d.location_id
inner join countries c on c.country_id=l.country_id
where l.city = 'Seattle' and e.salary>5000);

select * from v_emp_5000;

