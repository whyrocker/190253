use company_2025;
create  table CLIENT as select * from company_2025.CLIENT;
create  table `ORDER` as select * from company_2025.`ORDER`;
create  table EMPLOYEE as select * from company_2025.EMPLOYEE;

select avg(pensja) as srednia_pensja from employee;
select JOB_POSITION_ID, avg(pensja) as srednia_pensja,count(*) as liczba_pracownikow from employee group by JOB_POSITION_ID;
select DEPARTMENT_ID, avg(year(curdate()) - year (birth_date)) as sredni_wiek from employee group by DEPARTMENT_ID;


select department_id, sum(pensja) as laczna_pensja from employee group by department_id order by laczna_pensja desc;
select JOB_POSITION_ID, avg(pensja) as srednia_pensja from employee group by job_position_id having count(*) >=3 and avg (pensja) > 3000;
select department_id, count(distinct pensja) as liczba_roznych_pensji from employee group by department_id having count(*) >4 order by liczba_roznych_pensji asc;


create table department as select*from company_2025.DEPARTMENT;
create table job_position as select* from company_2025.job_position;
select DEPARTMENT_NAME as nazwa_departamentu, count(e.employee_id) as liczba_pracownikow from department d left join employee e on d.department_id = e.department_id group by d.department_id,department_name;
select DEPARTMENT_NAME as nazwa_departamentu, group_concat(concat(e.first_name,' ',e.last_name) order by e.last_namke separator', ') as pracownocy from department d left join employee e on d.department_id = e.department_id group by d.department_id,department_name;


select last_name,JOB_POSITION_ID as nazwa_stanowiska from employee natural join JOB_POSITION jb where year(birth_date) between 1990 and 1999;
select first_name,last_name from employee join job_position jb on e.JOB_POSITION_ID= jp.JOB_POSITION_ID where POSITION_NAME = 'magazynier' order by birth_date desc limit 5;
select c1.short_name as klient_1, c2.short_name as klient_2 from client c1 join client c2 on c2.client_id - c1.client_id=5;


select  POSITION_NAME as stanowisko, avg(e.pensja) as srednia_pensja from employee e join JOB_POSITION JP on e.JOB_POSITION_ID=jp.JOB_POSITION_ID join department d on e.department_id = d.department_id where department_name not in ('it', 'hr') group by jp.job_position_id, jp.name having count(*) >3;







