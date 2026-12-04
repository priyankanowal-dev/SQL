
CREATE DATABASE Sales_Project;

USE Sales_Project;

SHOW TABLES;


CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(30),
    Gender VARCHAR(10),
    Registration_Date DATE
);


INSERT INTO Customers VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', '9876543210', 'Jaipur', 'Male', '2025-01-10'),
(2, 'Priya Verma', 'priya@gmail.com', '9876543211', 'Delhi', 'Female', '2025-01-15'),
(3, 'Amit Kumar', 'amit@gmail.com', '9876543212', 'Mumbai', 'Male', '2025-02-01'),
(4, 'Neha Singh', 'neha@gmail.com', '9876543213', 'Jaipur', 'Female', '2025-02-05'),
(5, 'Rohit Gupta', 'rohit@gmail.com', '9876543214', 'Chandigarh', 'Male', '2025-02-10'),
(6, 'Anjali Mehta', 'anjali@gmail.com', '9876543215', 'Delhi', 'Female', '2025-03-01'),
(7, 'Vikas Yadav', 'vikas@gmail.com', '9876543216', 'Hisar', 'Male', '2025-03-05'),
(8, 'Pooja Sharma', 'pooja@gmail.com', '9876543217', 'Jaipur', 'Female', '2025-03-10'),
(9, 'Karan Malhotra', 'karan@gmail.com', '9876543218', 'Mumbai', 'Male', '2025-04-01'),
(10, 'Simran Kaur', 'simran@gmail.com', '9876543219', 'Chandigarh', 'Female', '2025-04-05'),
(11, 'Deepak Jain', 'deepak@gmail.com', '9876543220', 'Hisar', 'Male', '2025-04-10'),
(12, 'Riya Kapoor', 'riya@gmail.com', '9876543221', 'Delhi', 'Female', '2025-05-01'),
(13, 'Mohit Saini', 'mohit@gmail.com', '9876543222', 'Jaipur', 'Male', '2025-05-05'),
(14, 'Sneha Arora', 'sneha@gmail.com', '9876543223', 'Mumbai', 'Female', '2025-05-10'),
(15, 'Arjun Rao', 'arjun@gmail.com', '9876543224', 'Hisar', 'Male', '2025-06-01');




CREATE TABLE Products (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50),
    Category VARCHAR(30),
    Price DECIMAL(10,2),
    Stock_Quantity INT,
    Supplier_Name VARCHAR(50)
);



INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000, 20, 'HP Suppliers'),
(102, 'Mobile', 'Electronics', 25000, 30, 'Samsung Traders'),
(103, 'Keyboard', 'Accessories', 1200, 50, 'Tech World'),
(104, 'Mouse', 'Accessories', 600, 60, 'Tech World'),
(105, 'Chair', 'Furniture', 4500, 15, 'Comfort House'),
(106, 'Table', 'Furniture', 7000, 10, 'Wood House'),
(107, 'Headphones', 'Electronics', 1800, 40, 'Sony Traders'),
(108, 'Monitor', 'Electronics', 12000, 18, 'HP Suppliers'),
(109, 'Printer', 'Electronics', 15000, 12, 'Canon Traders'),
(110, 'Notebook', 'Stationery', 100, 100, 'Paper World'),
(111, 'Pen', 'Stationery', 20, 200, 'Paper World'),
(112, 'Bag', 'Accessories', 1500, 35, 'Fashion Hub'),
(113, 'Bookshelf', 'Furniture', 8500, 8, 'Wood House'),
(114, 'Smart Watch', 'Electronics', 5000, 25, 'Samsung Traders'),
(115, 'Bottle', 'Accessories', 400, 75, 'Home Store');



CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Order_Date DATE,
    Order_Status VARCHAR(20),
    Total_Amount DECIMAL(10,2),
    Payment_Mode VARCHAR(20),
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);



INSERT INTO Orders VALUES
(1001, 1, '2025-06-10', 'Delivered', 55000, 'UPI'),
(1002, 2, '2025-06-12', 'Pending', 25000, 'Card'),
(1003, 3, '2025-06-15', 'Delivered', 1800, 'Cash'),
(1004, 1, '2025-06-18', 'Delivered', 1200, 'UPI'),
(1005, 4, '2025-06-20', 'Cancelled', 4500, 'Card'),
(1006, 5, '2025-06-22', 'Delivered', 7000, 'Cash'),
(1007, 6, '2025-06-25', 'Pending', 15000, 'UPI'),
(1008, 7, '2025-06-28', 'Delivered', 5000, 'Card'),
(1009, 8, '2025-07-01', 'Delivered', 600, 'Cash'),
(1010, 9, '2025-07-03', 'Pending', 12000, 'UPI'),
(1011, 10, '2025-07-05', 'Delivered', 8500, 'Card'),
(1012, 11, '2025-07-08', 'Cancelled', 1500, 'Cash'),
(1013, 12, '2025-07-10', 'Delivered', 25000, 'UPI'),
(1014, 13, '2025-07-12', 'Pending', 400, 'Cash'),
(1015, 14, '2025-07-15', 'Delivered', 1800, 'Card');

select * from orders;

select * from products;


DESC Customers;

select * from customers;

-- 1. Display all customers who belong to Jaipur.
select * from customers
where city ="jaipur";


-- 2. Find all female customers from the Customers table.
select * from customers
where gender="female";

-- 3. Display products whose price is greater than 10,000.
select * from products
where price >10000;


-- 4. Find products whose stock quantity is less than 20.
select * from products
where stock_quantity < 20;

-- 5. Display all orders having status 'Delivered'.
select * from orders
where order_status="delivered";

-- 6. Find customers who registered after 1 March 2025.
select * from customers
where Registration_Date > '2025-03-01';


-- 7. Display all products in descending order of price.
select * from products
order by price desc;


-- 8. Find products whose price is between 1,000 and 10,000.
select * from products
where price between 1000 and 10000;

-- 9. Display orders where payment mode is UPI.
select * from orders
where payment_mode="UPI";

-- 10. Find all customers whose city is either Delhi or Mumbai.
select * from customers
where city in("delhi","mumbai");



-- 11. Find customers whose names contain the letter 'a'.
select * from customers
where customer_name like "%a%";



-- 12. Find the total number of customers in each city.
select city, count(*)
from customers as c
group by city;

-- 13. Calculate the average price of products in each category.
select category, avg(price)
from products as p
group by category;

-- 14. Find the highest-priced product.
select *
from products as p
order by Price desc
limit 1;

-- 15. Display the total sales amount for each payment mode.
select payment_mode,
sum(total_amount)
from  Orders
group by payment_mode;


-- 16. Find customers who have placed more than one ORDER
select customer_id, count(order_id)
from orders
group by customer_id
having count(order_id) > 1;