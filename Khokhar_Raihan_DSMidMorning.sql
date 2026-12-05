show databases;

create database mock_test;

show databases;

use mock_test;

show tables;

# Q1. Show all customers with their country and balance.

select c.customer_id, c.country, a.balance from customer_dim c join account_fact a on c.customer_id = a.customer_id;


# Q2. Display customers who have a credit card.

select * from account_fact where credit_card = 1;


# Q3. Count total number of customers.

select count(*) as total_customers from account_fact;


# Q4. Find the average balance by country, but only include countries having more than 50 customers.

select c.country, round(avg(a.balance)) as avg_balance from customer_dim c join account_fact a on c.customer_id = a.customer_id
group by c.country having count(*) > 50;


# Q5. Find gender-wise average credit score, but only for active members.

select c.gender, round(avg(a.credit_score)) as avg_credit_score from customer_dim c join account_fact a on c.customer_id = a.customer_id
where a.active_member = 1 group by c.gender;


# Q6. Find number of churned customers.

select count(*) as churned_customers from account_fact where churn = 1;


# Q7. Find average credit score of active members.

select round(avg(credit_score)) as avg_credit_score from account_fact where active_member = 1;


# Q8. Find customers whose balance is higher than average balance.

select * from account_fact where balance > (select avg(balance) from account_fact);


# Q9. Find country-wise churn count and average balance, but show only those countries where churn count is greater than 10.

select c.country, count(a.churn) as churn_count, round(avg(a.balance)) as avg_balance
from customer_dim c join account_fact a on c.customer_id = a.customer_id
where a.churn = 1 group by c.country having count(a.churn) > 10;


# Q10. Find the country-wise average balance, but show only those countries whose average balance is greater than the overall average balance of all customers.

select c.country, round(avg(a.balance)) as avg_balance from customer_dim c join account_fact a on c.customer_id = a.customer_id
group by c.country having avg(a.balance) > (select avg(balance) from account_fact);