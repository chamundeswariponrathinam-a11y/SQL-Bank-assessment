create database Bank;
use Bank;

create table Transactions(
transcations_id int primary key,
customer_name varchar(50),
account_type varchar(50),
transcations_type varchar(50),
amount decimal (10,2),
branch varchar(50),
status varchar(30));

insert into Transactions values
(1, 'Arun', 'Savings', 'Deposit', 10000, 'Chennai', 'Success'),
(2, 'Priya', 'Savings', 'Withdrawal', 3000, 'Chennai', 'Success'),
(3, 'Karthik', 'Current', 'Deposit', 25000, 'Bangalore', 'Success'),
(4, 'Divya', 'Savings', 'Withdrawal', 5000, 'Chennai', 'Failed'),
(5, 'Arun', 'Savings', 'Deposit', 15000, 'Chennai', 'Success'),
(6, 'Priya', 'Savings', 'Deposit', 8000, 'Mumbai', 'Success'),
(7, 'Karthik', 'Current', 'Withdrawal', 10000, 'Bangalore', 'Success'),
(8, 'Divya', 'Savings', 'Deposit', 12000, 'Chennai', 'Success'),
(9, 'Rahul', 'Current', 'Deposit', 30000, 'Mumbai', 'Success'),
(10, 'Arun', 'Savings', 'Withdrawal', 2000, 'Chennai', 'Success'),
(11, 'Priya', 'Savings', 'Withdrawal', 4000, 'Mumbai', 'Failed'),
(12, 'Rahul', 'Current', 'Withdrawal', 5000, 'Mumbai', 'Success');

select count(*) as total_transactions from transactions;
select sum(amount) as total from transactions;
select avg(amount) as avg_total from transactions;
select max(amount) as max_transaction from transactions;
select min(amount) as min_transaction from transactions;
select customer_name, count(*) as transcation_count from transactions group by customer_name;
select branch, sum(amount) as total_amount from transactions group by branch;
select transcations_type, sum(amount) as total_amount from transactions group by transcations_type;
select transcations_type, count(*) as transcation_count from transactions group by transcations_type;
select transcations_type, count(*) as transcation_count from transactions group by transcations_type;
select customer_name, transcations_type, sum(amount) as total_amount from transactions 
group by customer_name, transcations_type;
select customer_name, count(*) as transcation_count from transactions 
group by customer_name having count(*)>2;
select branch, sum(amount) as total_amount from transactions 
group by branch having sum(amount)>30000;
select transcations_type, sum(amount) as total_amount from transactions 
group by transcations_type having sum(amount)>40000;
select transcations_id, amount, case 
 when amount > 20000 then 'High Transaction'
 when amount BETWEEN 5000 and 20000 then 'Medium Transaction'
when amount < 5000 then 'Low Transaction'
End as total_category from transactions;
select customer_name, sum(amount) as total_amount, 
case 
 when sum(amount) > 30000 then 'Premium_Customer'
 when sum(amount) between 15000 AND 30000 then 'Regular_customer'
 when sum(amount) > 15000 then 'Basic_customer'
End as customer_category from transactions group by customer_name;




