CREATE DATABASE Join_Advanced;
USE Join_Advanced;


CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);

INSERT INTO Customers VALUES
(1, 'Aarav', 'Jaipur', '2025-01-10'),
(2, 'Riya', 'Delhi', '2025-02-15'),
(3, 'Neha', 'Mumbai', '2025-03-20'),
(4, 'Rahul', 'Jaipur', '2025-04-05'),
(5, 'Priya', 'Delhi', '2025-05-12'),
(6, 'Karan', 'Udaipur', '2025-06-18'),
(7, 'Sneha', 'Mumbai', '2025-07-22'),
(8, 'Vikas', 'Jaipur', '2025-08-10'),
(9, 'Anjali', 'Udaipur', '2025-09-14'),
(10, 'Mohit', 'Delhi', '2025-10-01');


CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    status VARCHAR(30)
);

INSERT INTO Orders VALUES
(1001, 1, '2025-01-15', 58000, 'Completed'),
(1002, 2, '2025-02-20', 25000, 'Completed'),
(1003, 1, '2025-03-10', 5000, 'Completed'),
(1004, 3, '2025-03-25', 30000, 'Pending'),
(1005, 4, '2025-04-10', 4300, 'Completed'),
(1006, 5, '2025-05-15', 55000, 'Completed'),
(1007, 6, '2025-06-20', 6500, 'Completed'),
(1008, 7, '2025-07-25', 25000, 'Cancelled'),
(1009, 8, '2025-08-15', 60000, 'Completed'),
(1010, 2, '2025-09-20', 4300, 'Completed'),
(1011, 9, '2025-10-05', 3500, 'Pending'),
(1012, 3, '2025-11-10', 55000, 'Completed'),
(1013, 5, '2025-12-15', 5000, 'Completed'),
(1014, 1, '2025-12-20', 30000, 'Completed'),
(1015, 10, '2025-12-25', 800, 'Completed'),
(1016, 4, '2025-12-28', 12000, 'Completed');




CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 25000),
(103, 'Headphones', 'Electronics', 3000),
(104, 'T-Shirt', 'Clothing', 800),
(105, 'Jeans', 'Clothing', 1800),
(106, 'Shoes', 'Footwear', 2500),
(107, 'Watch', 'Accessories', 4000),
(108, 'Bag', 'Accessories', 1500),
(109, 'Tablet', 'Electronics', 30000),
(110, 'Jacket', 'Clothing', 3500),
(111, 'Printer', 'Electronics', 12000);




CREATE TABLE Order_Details (
    detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT
);

INSERT INTO Order_Details VALUES
(1, 1001, 101, 1),
(2, 1001, 103, 1),
(3, 1002, 102, 1),
(4, 1003, 104, 2),
(5, 1003, 105, 2),
(6, 1004, 109, 1),
(7, 1005, 106, 1),
(8, 1005, 107, 1),
(9, 1006, 101, 1),
(10, 1007, 106, 1),
(11, 1007, 108, 2),
(12, 1008, 102, 1),
(13, 1009, 101, 1),
(14, 1009, 107, 1),
(15, 1009, 108, 1),
(16, 1010, 104, 2),
(17, 1010, 105, 1),
(18, 1011, 110, 1),
(19, 1012, 101, 1),
(20, 1013, 103, 1),
(21, 1013, 104, 2),
(22, 1014, 109, 1),
(23, 1015, 104, 1),
(24, 1016, 111, 1);


CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT,
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO Employees VALUES
(1, 'Amit', NULL, 'IT', 90000),
(2, 'Rohit', 1, 'IT', 65000),
(3, 'Priya', 1, 'IT', 75000),
(4, 'Neha', 2, 'IT', 55000),
(5, 'Karan', NULL, 'HR', 80000),
(6, 'Simran', 5, 'HR', 50000),
(7, 'Vikas', 5, 'HR', 60000),
(8, 'Anjali', NULL, 'Sales', 70000),
(9, 'Mohit', 8, 'Sales', 45000),
(10, 'Sneha', 8, 'Sales', 75000),
(11, 'Rahul', 8, 'Sales', 45000);


CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(30),
    payment_amount DECIMAL(10,2)
);

INSERT INTO Payments VALUES
(501, 1001, '2025-01-15', 'Credit Card', 58000),
(502, 1002, '2025-02-20', 'UPI', 25000),
(503, 1003, '2025-03-10', 'Debit Card', 5000),
(504, 1005, '2025-04-10', 'UPI', 4300),
(505, 1006, '2025-05-15', 'Credit Card', 50000),
(506, 1007, '2025-06-20', 'UPI', 6500),
(507, 1009, '2025-08-15', 'Net Banking', 60000),
(508, 1010, '2025-09-20', 'UPI', 4300),
(509, 1012, '2025-11-10', 'Credit Card', 55000),
(510, 1013, '2025-12-15', 'UPI', 5000),
(511, 1014, '2025-12-20', 'Debit Card', 25000),
(512, 1015, '2025-12-25', 'UPI', 800),
(513, 1016, '2025-12-28', 'Credit Card', 10000);


select * from customers;  

select* from orders;

select * from products;

select * from order_details;

select * from employees;

select * from payments;



-- 1. Display customer name, order ID, order date, product name, quantity and product price for every order.
SELECT c.customer_name, o.order_id, o.order_date, p.product_name, od.quantity,p.price  AS product_price
from Customers as c
inner join Orders as o 
on c.customer_id = o.customer_id
inner join Order_Details as od 
on o.order_id = od.order_id
inner join Products as p 
on od.product_id = p.product_id
order by o.order_id;


-- 2. Find the total amount spent by each customer on each product.
 select c.customer_id, c.customer_name, p.product_name, sum(od.quantity * p.price)
 from customers as c
inner join Orders as o 
on c.customer_id = o.customer_id
inner join Order_Details as od 
on o.order_id = od.order_id
inner join Products as p 
on od.product_id = p.product_id
group by c.customer_id, c.customer_name, p.product_id,p.product_name;

-- 3. Display customer names along with their total number of orders and total purchase amount.
select c.customer_id, c.customer_name, count(o.order_id), sum(od.quantity * p.price)
from customers as c
inner join Orders as o 
on c.customer_id = o.customer_id
inner join Order_Details as od 
on o.order_id = od.order_id
inner join Products as p 
on od.product_id = p.product_id
group by c.customer_id, c.customer_name;



-- 4. Find customers who have purchased products from more than two different categories.
select c.customer_id, c.customer_name, count( distinct p.category)
from customers as c
inner join Orders as o 
on c.customer_id = o.customer_id
inner join Order_Details as od 
on o.order_id = od.order_id
inner join Products as p 
on od.product_id = p.product_id
group by c.customer_id, c.customer_name
having count( distinct  p.category) >2;


-- 5. Display product-wise total quantity sold along with total revenue generated.
select p.product_id, p.product_name,sum(od.quantity ), sum(od.quantity* price)
from products as p
join order_details as od
on p.product_id = od.product_id
group by p.product_id, p.product_name;


-- 6. Find the top 5 customers based on their total purchase amount.
select c.customer_id,c.customer_name, sum(od.quantity* price)
from customers as c
inner join orders as o
on c.customer_id =o.customer_id
join order_details as od
on o.order_id = od.order_id
join products as p
on p.product_id =od.product_id
group by c.customer_id,c.customer_name
order by sum(od.quantity* price) desc
limit 5;


-- 7. Display all orders with customer names and their corresponding payment methods.
select o.order_id,c.customer_name, order_date, p.payment_method
 from  orders as o
 join customers as c
 on o.customer_id = c.customer_id
 join payments as p
 on o.order_id = p.order_id;

-- 8. Find products that have never been ordered.
select p.product_id, p.product_name
from products as p
left join order_details as od
on p.product_id = od. product_id
where od.product_id is  null;


-- 9. Display customers who have placed orders but have not made any payment.
select c.customer_id, c.customer_name, o.order_id
from customers  as c
join orders as o
on o.customer_id = c.customer_id
left join payments as p
 on p.payment_id is null;


-- 10. Find the total revenue generated by each product category.
select p.category,sum(od.quantity * price)
from products as p
join order_details as od
on p.product_id = od.product_id
group by p.category;


-- 12. Find departments where the average employee salary is greater than ₹40,000.
select department ,avg(salary) 
from employees
group by department
having avg(salary) > 40000;

-- 13. Display customers who have placed more than 3 orders.
select c.customer_id, c.customer_name, count(o.order_id)
from customers as c
join orders as o
on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having count(o.order_id)>3;    -- ch



-- 15. Find the customer who has purchased the maximum number of products.
select  c.customer_id, c.customer_name,sum(od.quantity) 
from customers as c
join orders as o
on c.customer_id = o.customer_id
join order_details as od
on o.order_id = od.order_id
group by  c.customer_id, c.customer_name
order by sum(od.quantity)  desc
limit 1;


-- 16. Display city-wise total revenue generated through orders.
select c.city ,sum(od.quantity)
from customers c
join orders o
on c.customer_id = o.customer_id
join order_details as od
on o.order_id = od.order_id
group by c.city;



-- 17. Find categories where total revenue exceeds ₹1,00,000.
select p.category,sum(od.quantity *price) 
from products p
join order_details as od
on p.product_id = od.product_id
group by p.category
having sum(od.quantity * price) > 100000;




-- 18. Find customers who have purchased products from at least 3 different categories.
select c.customer_id, c.customer_name,count(p.category)
from customers c
join orders o
on c.customer_id = o.customer_id
join order_details as od
on o.order_id = od.order_id
join products as p
on od.product_id = p.product_id
group by c.customer_id, c.customer_name
having count(p.category) >=3;



