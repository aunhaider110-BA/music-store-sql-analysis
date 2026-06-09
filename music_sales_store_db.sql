
CREATE DATABASE music_sales_db;
use music_sales_db;




Q1. Identify the staff member holding the highest-ranking position in the organization based on their job designation.
select top 1 *
from staff_members
order by levels desc;






Q2. Determine which countries generated the greatest number of sales invoices.
select count(*) as c, billing_country
from sales_orders
group by billing_country
order by c desc;





Q3. Retrieve the top three highest invoice totals recorded in the database.
SELECT DISTINCT TOP 3 total
FROM sales_orders
ORDER BY total DESC;





Q4. Find the city that contributes the highest overall revenue from customers.
Since a promotional Music Festival will be organized there, write a query that returns
the city with the maximum total invoice amount. Include both the city name and the
combined invoice total in the result.

select sum(total) as invoice_total, billing_city 
from sales_orders
group by billing_city
order by invoice_total desc;





Q5. Identify the top-performing customer based on total spending.
Write a query to return the customer who has spent the highest amount of money on purchases.

select Top 1 clients.customer_id, clients.first_name, clients.last_name,
SUM(sales_orders.total) as total
from clients
join sales_orders on clients.customer_id = sales_orders.customer_id
group by 
clients.customer_id, clients.first_name, clients.last_name
order by total desc;






Q6. Find the total number of customers in the database.
select count(*) as total_customers
from clients;






Q7. Retrieve all customers located in the USA.

select *
from clients
where country = 'usa';






Q8. Display the five most recent sales invoices recorded in the system.

select top 5 *
from sales_orders
order by invoice_date desc;







Q9. Calculate the average invoice amount across all sales transactions.

select avg(total) as average_invoice_amount
from sales_orders;






Q10. List all unique countries where customers are located.

select distinct country
from clients
order by country;






Q11. Calculate the total revenue generated from all sales invoices.

select sum(total) as total_revenue
from sales_orders;







Q12. Identify the city with the highest number of customers.

select top 1 city,
count(*) as total_customers from clients
group by city
order by total_customers desc;









