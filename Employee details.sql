create database IT;
use IT;
select * from Employee;
create table Employee(
Employee_id int,
Employee_name varchar(50),
Department varchar(50),
Designation varchar(50),
Salary int,
Location varchar(50),
Experience int,
Gender varchar(50),
joining_date int 
);
insert into Employee (Employee_id,Employee_name,Department,Designation,Salary,Location,Experience,Gender,joining_date)
value
(101,'Lakshmi','Finance','CFA',75000,'Chennai','2 years','Female','2024-02-15'),
(102,'Sneha','HR','HRBP',53000,'Coimbatore','5 years','Female','2021-07-26'),
(103,'Mukund','Accounts','CFA',45000,'Chennai','4 years','Male','2022-03-06'),
(104,'Mukila','IT','Software Engineer',86000,'Bangalore','6 years','Female','2024-02-15'),
(105,'Harshan','Finance','CPA',45000,'Chennai','1 years','Male','2025-03-17'),
(106,'Venkat','IT','Network Architech',82000,'Pallavaram','6 years','Male','2022-03-06'),
(107,'Krithika','Marketing','Marketing Director',75000,'Thambaram','3 years','female','2023-08-28');

Select Employee_id ,Employee_name,Department from Employee;
select * FROM Employee
where Employee_id=101;
update Employee
set Location='Guindy'
where Employee_name ='Venkat';
set sql_safe_updates = 0;
alter table Employee
add State varchar(35);
update Employee
set State = 'Tamil nadu'
where State is null;
alter table Employee
drop column Gender;

select Employee_id,
CONCAT(Employee_name," ",'Department of'," ", Department) as Emp_details
from Employee;
select count(*) as Employee_id
from Employee;
select sum(Salary) as Total_salary
from Employee;
select Employee_name, count(Employee_id) as Employeecount
from Employee
group by Employee_name;

select Location, count(Employee_id) as Employeecount
from Employee
group by Location;
select * from customers;

SELECT c.customer_id, c.phone, c.city
FROM customers c
LEFT JOIN orders_1 o
ON c.customer_id = o.customer_id ;

SELECT st.store_id, st.store_name, st.phone, st.city
FROM stores st
RIGHT JOIN stocks sk
ON st.store_id = sk.store_id; 


SELECT st.store_id, st.store_name, st.phone, st.city
FROM stores st
inner join stocks sk
ON st.store_id = sk.store_id;

Select Employee_id,Employee_name,Department,Designation,
rank () over(partition by Department order by salary)as Rank_number from Employee;
Select Employee_id,Employee_name,Department,Designation,
Row_number() over(partition by Department order by salary)as Rownumber from Employee;

alter table customers
add primary key (customer_id);
alter table employee
add primary key (employee_id);
alter table staffs
add primary key (staff_id);
alter table stores
add primary key (store_id);

alter table orders_1 
add constraint fk_orders_1_customers
foreign key (customer_id)
references customers (customer_id);

alter table stocks 
add constraint fk_stocks_stores
foreign key (store_id)
references stores (store_id);

alter table orders_1
add constraint fk_orders_1_order_items
foreign key (order_id)
references order_items(order_id);




 









