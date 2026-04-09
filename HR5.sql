--1
select employee_id,
count(*)
from employees
group by employee_id
having count(*)>1;

--2

select nvl(to_char(department_id), 'Cəm') dep_id,
       count(*) as say
from employees
group by rollup(department_id);

--3
select nvl(to_char(hire_date, 'Month'), 'Cəm') AS ay,
        count(*) as isci_sayi
from employees
group by rollup(to_char(hire_date, 'Month'));

select * from employees;


select salary,job_id,department_name,substr(d.department_name,-4,2) iki_herf
from employees e inner join departments d
on e.department_id=d.department_id
where (e.job_id like '%FI_ACCOUNT%' or e.job_id like '%PU_CLERK%') and e.salary>5000;

select * from locations;

select hire_date,add_months(e.hire_date,3*12+2)+10 netice
from employees e inner join departments d
on e.department_id=d.department_id
join locations l
on d.location_id =l.location_id
where l.city like '%Oxford%' and e.salary>7500;


select first_name,last_name,substr(first_name,1,1) || substr(last_name,1,1)
from employees
where lower(substr(first_name,1,1) || substr(last_name,1,1)) like '%ab%';

select first_name,e.salary,e.department_id,d.department_name
from employees e inner join departments d
on e.department_id=d.department_id
where e.salary>10000
order by e.salary desc;


select first_name,last_name,e.salary,j.job_id,j.job_title
from employees e inner join jobs j
on e.job_id=j.job_id;

select * from employees;

select d.department_name,count(*)
from employees e inner join departments d
on e.department_id=d.department_id
group by d.department_name
having count(*)>=5
order by count(*) desc;

select * from locations;

select first_name|| ' ' || last_name,e.salary,d.department_name,l.city,l.street_address
from employees e inner join departments d 
on e.department_id=d.department_id inner join locations l
on d.location_id=l.location_id
where (l.city like '%Seattle%' or l.city like '%Oxford%') and salary>10000;

select l.city,count(*)
from employees e inner join departments d 
on e.department_id=d.department_id inner join locations l
on d.location_id=l.location_id
group by l.city
order by count(*) desc;

select first_name,last_name,e.salary,d.department_name,l.city,c.country_name
from employees e inner join departments d
on e.department_id=d.department_id inner join
locations l on d.location_id=l.location_id inner join countries c
on c.country_id=l.country_id
where salary>12000;



select  c.country_name,sum(salary),round(avg(salary),2),count(*)
from employees e inner join departments d
on e.department_id=d.department_id inner join
locations l on d.location_id=l.location_id inner join countries c
on c.country_id=l.country_id
group by c.country_name
order by count(*) desc;


select first_name,d.department_name
from employees e right join departments d
on e.department_id=d.department_id;

select first_name,d.department_name
from employees e,departments d
where e.department_id(+)=d.department_id;


select e.first_name ||' '|| e.last_name emp_name,
m.first_name||' '|| m.last_name mng_name
 from employees e inner join employees m
 on m.employee_id=e.manager_id;
 
 
select
    e.first_name||' '|| e.last_name emp_name,
    m.first_name||' '|| m.last_name mng_name
from employees e inner join employees m
on m.employee_id = e.manager_id;


select first_name,d.department_name
from employees e full outer join departments d
on e.department_id=d.department_id;


select  c.country_name,c.region_id,r.region_name
from countries c inner join regions r
on c.region_id=r.region_id
;



select first_name,last_name,d.department_id,l.city
from employees e inner join departments d 
on e.department_id=d.department_id inner join locations l 
on d.location_id=l.location_id
where email in (
'AKHOO','SBAIDA','STOBIAS','GHIMURO','KCOLMENA','MWEISS','AFRIPP',
'PKAUFLIN','SVOLLMAN','KMOURGOS','JNAYER','IMIKKILI','JLANDRY',
'SMARKLE','LBISSOT','MATKINSO','JAMRLOW','TJOLSON','JMALLIN',
'PHALL','COLSEN','NCAMBRAU','OTUVAULT','JKING','PSULLY',
'AMCEWEN','LSMITH','LDORAN','SSEWALL','CVISHNEY','DGREENE',
'MMARVINS','TFOX','WSMITH','EBATES','SKUMAR','EABEL',
'AHUTTON','JTAYLOR','JLIVINGS','KGRANT','CJOHNSON','WTAYLOR',
'JFLEAUR','MSULLIVA','GGEONI','NSARCHAN','ABULL','DOCONNEL',
'DGRANT','JWHALEN','MHARTSTE','PFAY','SMAVRIS','HBAER','SHIGGINS'
);


select
first_name,last_name,salary,
case when
mod(salary,200)=0 then 200
when mod(salary,500)=0 then 500
when mod(salary,1000)=0 then 1000
else 0
end maas
from employees;


select 
first_name,last_name,salary kohne_maaas,
case when salary < avg_sal then salary*1.1
else salary
end artim
from(
select first_name,last_name,salary,
avg(salary) over(partition by department_id) avg_sal
from employees);

with dep_sal as(
select first_name,last_name,salary,
avg(salary) over(partition by department_id) avg_sal
from employees)
select first_name,last_name,salary kohne_maas,
case when salary < avg_sal then salary*1.1
else salary
end artim from dep_sal;

select first_name,last_name,salary,
department_id
from employees e
where salary =(select max(salary) from employees where);

SELECT first_name,
       last_name,
       salary,
       department_id
FROM (
    SELECT first_name,
           last_name,
           salary,
           department_id,
           MAX(salary) OVER (PARTITION BY department_id) AS max_sal
    FROM employees
)
WHERE salary = max_sal;


SELECT first_name,
       last_name,
       department_id,
       salary
FROM employees e
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE department_id = e.department_id
);

select first_name,last_name,salary,department_id
from( select first_name,last_name,department_id,salary,
max(salary) over(partition by department_id) max_sal from employees)
where salary=max_sal;


select first_name,last_name,salary,
row_number() over(order by salary) sira
from employees;


select first_name,department_id,
row_number() over(order by department_id desc) sira
from employees;


select * from(
select first_name,last_name,salary,
row_number() over(order by salary desc) sira
from employees)
where sira=15;

select * from (
select first_name,salary,
row_number() over(order by salary desc) sira
from employees)
where sira between 5 and 10;


select * from (
select
    first_name,
    last_name,
    salary,
    ntile(4) over(order by salary desc) sira
from employees)
where sira between 5 and 10;


SELECT first_name,
       salary,
       NTILE(4) OVER (ORDER BY salary DESC) AS quartile
FROM employees;


SELECT first_name,
       last_name,
       salary,
       NTILE(10) OVER (ORDER BY salary DESC) AS salary_group
FROM employees
WHERE NTILE(10) OVER (ORDER BY salary DESC) BETWEEN 5 AND 10;


select * from(
select first_name,salary,
ntile(40) over(order by employee_id) sira
from employees)
where sira between 20 and 40;


select first_name,department_id,sum(salary) over(partition by department_id order by salary desc)
from employees;






SELECT e1.first_name,
       e1.last_name,
       e1.department_id,
       e1.salary,
       (
           SELECT COUNT(*)
           FROM employees e2
           WHERE e2.department_id = e1.department_id
             AND e2.salary >= e1.salary
       ) AS salary_rank
FROM employees e1
ORDER BY e1.department_id, salary_rank;


select 1 from dual where 1 not in(1,null);


select first_name,salary,department_id,
row_number() over(partition by department_id order by salary desc) sira
from employees;




select
    first_name,
    last_name,
    salary,
    job_id,
    row_number() over(partition by job_id order by salary) sira
from employees;


select first_name,last_name,salary,
sum(salary) over(order by salary) kum_cem
from employees;


select first_name,last_name,salary,department_id,
row_number() over(partition by department_id order by salary desc)sira,
avg(salary) over(partition by department_id) ort_maas
from employees;


select * from (
select first_name,last_name,salary,department_id,
max(salary) over(partition by department_id)max_sal,
min(salary) over(partition by department_id)min_sal,
sum(salary) over(partition by department_id)sum_sal
from employees)
where sum_sal >=100000;

select case when
commission_pct is not null then 'Yes commission'
else 'Not commission'
end commission,
count(*) say
from employees
group by commission_pct;

with dep as(

select case when
commission_pct is not null then 'Yes commission'
else 'Not commission'
end commission,
count(*) say
from employees)
select * from dep
group by dep;








