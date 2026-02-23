
-- data.sql
-- Table Creation

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(30),
    customer_type VARCHAR(20)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(30),
    price INT
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    order_amount INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Insert Customers (20)
INSERT INTO Customers VALUES
(1,'Amit','Delhi','Regular'),
(2,'Riya','Mumbai','Premium'),
(3,'Sohan','Pune','Regular'),
(4,'Neha','Delhi','Premium'),
(5,'Rahul','Bangalore','Regular'),
(6,'Anita','Chennai','Regular'),
(7,'Karan','Mumbai','Premium'),
(8,'Pooja','Pune','Regular'),
(9,'Vikas','Delhi','Regular'),
(10,'Sneha','Hyderabad','Premium'),
(11,'Arjun','Delhi','Regular'),
(12,'Meena','Pune','Premium'),
(13,'Rohit','Mumbai','Regular'),
(14,'Simran','Bangalore','Premium'),
(15,'Nikhil','Delhi','Regular'),
(16,'Kavita','Chennai','Premium'),
(17,'Deepak','Pune','Regular'),
(18,'Priya','Delhi','Premium'),
(19,'Suresh','Mumbai','Regular'),
(20,'Alka','Hyderabad','Regular');

-- Insert Products (20)
INSERT INTO Products VALUES
(101,'Laptop','Electronics',60000),
(102,'Mobile','Electronics',30000),
(103,'Tablet','Electronics',25000),
(104,'TV','Electronics',45000),
(105,'Headphones','Accessories',4000),
(106,'Keyboard','Accessories',1500),
(107,'Mouse','Accessories',1200),
(108,'Monitor','Electronics',18000),
(109,'Printer','Electronics',15000),
(110,'Camera','Electronics',50000),
(111,'Shoes','Fashion',3500),
(112,'Jeans','Fashion',2500),
(113,'T-Shirt','Fashion',1200),
(114,'Jacket','Fashion',6000),
(115,'Watch','Accessories',7000),
(116,'Bag','Accessories',5000),
(117,'Speaker','Electronics',8000),
(118,'Router','Electronics',4000),
(119,'Smartwatch','Electronics',12000),
(120,'PowerBank','Accessories',2000);

-- Insert Orders (20)
INSERT INTO Orders VALUES
(1001,1,101,'2024-01-10',1,60000),
(1002,2,102,'2024-01-12',2,60000),
(1003,3,103,'2024-01-15',1,25000),
(1004,4,104,'2024-01-18',1,45000),
(1005,5,105,'2024-01-20',3,12000),
(1006,6,106,'2024-01-22',2,3000),
(1007,7,107,'2024-01-25',4,4800),
(1008,8,108,'2024-01-28',1,18000),
(1009,9,109,'2024-02-01',1,15000),
(1010,10,110,'2024-02-05',1,50000),
(1011,11,111,'2024-02-07',2,7000),
(1012,12,112,'2024-02-10',3,7500),
(1013,13,113,'2024-02-12',4,4800),
(1014,14,114,'2024-02-15',1,6000),
(1015,15,115,'2024-02-18',1,7000),
(1016,16,116,'2024-02-20',2,10000),
(1017,17,117,'2024-02-22',1,8000),
(1018,18,118,'2024-02-24',3,12000),
(1019,19,119,'2024-02-26',1,12000),
(1020,20,120,'2024-02-28',2,4000);
