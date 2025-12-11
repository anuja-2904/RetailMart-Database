create database RetailMart;
use RetailMart;

create table Customers(CustomerID int primary key, CustName varchar(50) not null, Email varchar(80) unique, 
City varchar(50), JoinDate date not null, Status varchar(20) check(Status in ('Active','Inactive')));

create table Stores(StoreID int primary key, StoreName varchar(50) not null, City varchar(50)
not null, ManagerName varchar(50) not null, OpenDate date not null);

create table Products(ProductID int primary key, ProductName varchar(60) not null, Category
varchar(40) not null, UnitPrice decimal(10,2) check(UnitPrice > 0), Stock int check(Stock >= 0));

create table Orders(OrderID int primary key, CustomerID int, foreign key(CustomerID) references Customers(CustomerID),
StoreID int, foreign key(StoreID) references Stores(StoreID), OrderDate date not null, TotalAmount decimal(12,2));

create table OrderItems(ItemID int primary key, OrderID int, foreign key(OrderID) references Orders(OrderID), ProductID
int, foreign key(ProductID) references Products(ProductID), Quantity int check(Quantity > 0), LineTotal decimal(12,2));

create table Payments(PaymentID int primary key, OrderID int unique, foreign key(OrderID) references Orders(OrderID),
PaymentMode varchar(20) check(PaymentMode in ('UPI','Card','Cash')), PaymentDate date not null, 
AmountPaid decimal(12,2));


#1. Insert 10 sample records in all tables while maintaining constraints
insert into customers(customerid,custname,email,city,joindate,status) values
(1, "Harshita", "harshitaK@gmail.com", "Pune", "2023-09-25", "Active"),
(2, "Vaishnavi", "vaishu123@gmail.com", "Mumbai", "2025-08-12", "Inactive"),
(3, "Neha", "neha@gmail.com", "Delhi", "2024-12-05", "Active"),
(4, "Ashwini", "ashwini6060@gmail.com", "Pune", "2024-05-25", "Active"),
(5, "Shubhangi", "shubhangi@gmail.com", "Pune", "2023-10-19", "Inactive"),
(6, "Yash", "yashD12@gmail.com", "Mumbai", "2025-02-15", "Active"),
(7, "Rohan", "rohanshinde@gmail.com", "Bangalore", "2023-12-16", "Inactive"),
(8, "Abhijeet", "abhijeet@gmail.com", "Delhi", "2024-06-25", "Active"),
(9, "Abhishek", "abhi78@gmail.com", "Mumbai", "2023-09-06", "Active"),
(10, "Anjali", "anjali2529@gmail.com", "Bangalore", "2025-01-10", "Inactive");

insert into stores(storeid,storename,city,managername,opendate) values
(101,"SmartBasket", "Pune", "Akanksha", "2018-05-22"),
(102,"BigBazzar", "Mumbai", "Neha", "2020-01-10"),
(103,"Blinkit", "Delhi", "Sayali", "2025-05-20"),
(104,"Zepto", "Pune", "Mitali", "2019-08-02"),
(105,"FreshMart", "Bangalore", "Sakshi", "2018-10-12"),
(106,"UrbanGrocer", "Chennai", "Riya", "2020-02-05"),
(107,"BigBasket", "Mumbai", "Shubham", "2022-07-01"),
(108,"InstaMart", "Delhi", "Akash", "2025-05-25"),
(109,"PrimeMart", "Bangalore", "Ronak", "2025-11-13"),
(110,"GreenLeaf", "Mumbai", "Chaitali", "2025-05-03"),
(111,"SmartBazzar", "Mumbai", "Arya", "2020-10-15");


insert into Products(productid,productname,category,unitprice,stock) values
(01,"Plates (10 Pack)", "Households", 100, 100),
(02,"Apples", "Fruits", 25, 100),
(03,"Towels", "Households", 30, 150),
(04,"Earrings", "Accessories", 150, 200),
(05,"Lipstick", "Makeup", 180, 300),
(06,"Blush", "Makeup", 150, 120),
(07,"Kiwi", "Fruits", 20, 80),
(08,"Paper Glass (Pack 12)", "Households", 60, 100),
(09,"Doormats", "Households", 800, 150),
(010,"Bread", "Bakery", 30, 100);

insert into Products(productid,productname,category,unitprice,stock) values
(011,"Headphones", "Electronics", 150, 100),
(012,"Smartwatch", "Electronics", 800, 120),
(013,"watch", "Electronics", 500, 150),
(015,"GreenPeas", "Groceries", 25, 100);


insert into orders(orderid, customerid, storeid, orderdate, totalamount) values
(1001, 1, 101, "2023-12-29", 1500),
(1002, 5, 108, "2024-10-15", 500),
(1003, 3, 106, "2023-12-10", 800),
(1004, 9, 102, "2025-05-30", 400),
(1005, 8, 109, "2024-06-05", 1000),
(1006, 10, 110, "2023-06-09", 1200),
(1007, 2, 103, "2023-10-20", 1300),
(1008, 4, 104, "2024-12-05", 500),
(1009, 6, 107, "2025-08-16", 300),
(1010, 7, 105, "2025-09-18", 400),
(1011, 1, 101, "2024-02-10", 5000);


insert into orderitems(itemid, orderid, productid, quantity, linetotal) values
(001, 1001, 01, 2, 200),   
(002, 1001, 02, 5, 125),   
(003, 1002, 03, 3, 90),    
(004, 1002, 05, 2, 360),   
(005, 1003, 04, 1, 150),   
(006, 1003, 07, 6, 120),   
(007, 1004, 08, 4, 240),   
(008, 1004, 09, 1, 800),   
(009, 1005, 010, 3, 90),   
(0010, 1005, 06, 2, 300);


insert into payments(paymentid, orderid, paymentmode, paymentdate, amountpaid) values
(501, 1001, "UPI", "2024-12-02", "1500"),
(502, 1002, "Cash", "2025-01-12", 500),
(503, 1003, "Card", "2025-01-12", 800),
(504, 1004, "Card", "2025-01-12", 400),
(505, 1005, "Cash", "2025-01-12", 1000),
(506, 1006, "UPI", "2025-01-12", 1200),
(507, 1007, "Cash", "2025-01-12", 1300),
(508, 1008, "UPI", "2025-01-12", 500),
(509, 1009, "Cash", "2025-01-12", 300),
(510, 1010, "UPI", "2025-01-12", 400);


#2. Update the email of any customer.
update customers set email = "harshitaK23@gmail.com" where customerid = 1;

#3. Delete customers whose status is Inactive.
delete from customers where status = "Inactive";

#4. Add a new column LoyaltyPoints INT with default 0 in Customers.
alter table customers add LoyaltyPoints int default 0;

#5. Increase UnitPrice of Electronics products by 10 percent.
update products set unitprice = unitprice * 1.10 where category = "Electronics";

#6. Display all unique product categories.
select distinct(category) from products;

#7. Retrieve customers who joined between two given dates.
select custname,joindate from customers 
where joindate between "2024-01-01" and "2025-12-31";

#8. List orders with TotalAmount between 1000 and 3000.
select orderid, totalamount from orders
where totalamount between 1000 and 3000;

#9. Show top 5 most expensive products using ORDER BY and LIMIT.
select productid,productName, category, unitprice from products
order by unitprice desc
limit 5;

#10. Count number of customers in each city.
select city,count(*) from customers
group by city;

#11. Display cities having more than 3 stores.
select city,count(*) from stores
group by city
having count(*) > 3;

#12. Retrieve orders sorted by OrderDate descending.
select orderid,orderdate from orders
order by orderdate desc;

#13. Display all products whose ProductID is IN (101,105,106).
select productname from products
where productid in (01,05,06);

#14. Retrieve stores NOT IN ('Pune','Delhi').
select storeid, city from stores
where city not in ('Pune','Delhi');

#15. Display upper-case version of customer names.
select upper(custname) from customers;

#16. Show difference between today's date and JoinDate.
select datediff(now(),joindate) from customers;

#17. Show min, max, avg UnitPrice for each category.
select category,min(unitprice),max(unitprice),avg(unitprice) 
from products
group by category;

#18. Compute total revenue generated by each store.
select s.storeid,sum(totalamount)
from stores s
inner join orders o
on s.storeid = o.storeid
group by storeid;

#19. Display first 3 characters of product names.
select left(productname,3) from products;

#20. Round off TotalAmount for all orders.
select round(totalamount) from orders;

#21. Retrieve OrderID, CustName, StoreName, OrderDate using joins.
select orderid, custname, storename, orderdate 
from orders
inner join customers
on orders.customerid = customers.customerid
inner join stores
on orders.storeid = stores.storeid;

#22. List all products purchased by a specific customer using joins.
select products.productid, productname from customers
inner join orders
on customers.customerid = orders.customerid
inner join orderitems
on orders.orderid = orderitems.orderid
inner join products
on products.productid = orderitems.productid
where customers.customerid = 1;

#23. Get store-wise quantity sold for each product.
select storeid,productname, sum(quantity)
from orderitems
inner join orders
on orders.orderid = orderitems.orderid
inner join products
on products.productid = orderitems.productid
group by storeid,productname;

#24. Find customers who have not placed any orders.
select custname,orderdate from orders
right join customers
on orders.customerid = customers.customerid
where orders.customerid is null;

#25. Display StoreName and ManagerName for stores with card payments.
select storename, managername, paymentmode from stores
inner join orders
on stores.storeid = orders.storeid
inner join payments
on payments.orderid = orders.orderid
where paymentmode = "Card";

#26. Retrieve OrderID, PaymentMode, PaymentDate for all orders including unpaid ones.
select orders.orderid, paymentmode, paymentdate from payments
right join orders
on payments.orderid = orders.orderid;

#27. Find product with highest UnitPrice.
select * from products
order by unitprice desc
limit 1;

#28. Retrieve customers whose JoinDate is earlier than the earliest JoinDate.
select * from customers
where joindate < (select min(joindate) from customers);

#29. Display store located in the same city as CustomerID 101.
select storename,city from stores
where city = (select city from customers where customerid = 1);

#30. Retrieve orders whose TotalAmount is greater than average order value.
select * from orders
where totalamount > (select avg(totalamount) from orders);

#31. Retrieve products whose UnitPrice is greater than any product in Groceries.
select * from products
where unitprice > any(select unitprice from products where category = "Groceries");

#32. List customers whose city matches any city containing a store.
select * from customers 
where city in (select city from stores);

#33. Find orders for customers with status Active.
select orders.orderid,orderdate,status from orders
inner join customers
on orders.customerid = customers.customerid
where status = "Active";

#34. Display stores where at least one order exceeds 5000.
select storename from stores
inner join orders
on stores.storeid = orders.storeid
where totalamount > 5000;

#35. Retrieve OrderItems for products belonging to categories returned by a subquery.
select *from orderitems
where productid in (select productid from products where Category in ('Electronics','Makeup'));

#36. Reduce stock of a product inside a transaction and rollback if payment fails.



#37. Insert order, order items, and payment using a transaction and commit only if all succeed.


#38. Attempt to delete a store with existing orders and observe constraint failure.
delete from stores where storeid = 101;

#39. Demonstrate SAVEPOINT usage while updating product records.
start transaction;
update products
set unitprice = unitprice + 5
where productid = 05;
savepoint products_savepoint;

update products
set unitprice = unitprice + 10
where productid = 06;
rollback to products_savepoint;
commit;

#40. Reverse a customer’s last order using ROLLBACK.
 