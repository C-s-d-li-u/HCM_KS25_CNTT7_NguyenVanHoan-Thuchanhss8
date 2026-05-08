create database companydb;
 use companydb;
 
 create table department (
    dept_id int primary key auto_increment not null,
    dept_name varchar(100) not null,
    location varchar(100)
);

create table employee (
    emp_id int primary key auto_increment not null,
    emp_name varchar(100) not null,
    gender int default 1,
    birth_date date,
    salary decimal(10,2),
    dept_id int,

    constraint fk_employee_department
    foreign key (dept_id)
    references department(dept_id)
    on update cascade
);

create table project (
    project_id int primary key auto_increment not null,
    project_name varchar(150) not null,
    emp_id int,
    start_date date default (current_date),
    end_date date,

    constraint fk_project_employee
    foreign key (emp_id)
    references employee(emp_id)
);

alter table employee 
add email varchar(100) unique;

alter table project 
modify column project_name varchar(200);

alter table project
add constraint chk_project_dates
check (end_date >= start_date or end_date is null);

insert into department(dept_id, dept_name, location)
values
(1, 'it', 'ha noi'),
(2, 'hr', 'hcm'),
(3, 'marketing', 'da nang');

insert into employee
(emp_id, emp_name, gender, birth_date, salary, dept_id, email)
values
(1, 'nguyen van a', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
(2, 'tran thi b', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
(3, 'le minh c', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
(4, 'pham thi d', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

insert into project
(project_id, project_name, emp_id, start_date, end_date)
values
(101, 'website redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'recruitment system', 3, '2024-02-01', '2024-08-01'),
(103, 'marketing campaign', 4, '2024-03-01', null);

update employee
set salary = salary + 200
where dept_id = 1;

update project
set end_date = '2024-12-31'
where end_date is null;

delete from project
where start_date < '2024-02-01';

select emp_name,email,
    case when gender = 1 then 'nam' else 'nữ' end as gender_name from employee;

select upper(emp_name) as emp_name_upper, timestampdiff(year, birth_date, curdate()) as age from employee;

select e.emp_name, e.salary, d.dept_name from employee e inner join department d on e.dept_id = d.dept_id;

select *from employee order by salary desc limit 2;

select d.dept_name, count(e.emp_id) as total_employee from department d inner join employee e on d.dept_id = e.dept_id group by d.dept_name having count(e.emp_id) >= 2;

select *from employee where salary > (select avg(salary)from employee);

select *from employee where emp_id in (select emp_id from project);

select *from employee e1 where salary = (select max(e2.salary)from employee e2 where e1.dept_id = e2.dept_id);