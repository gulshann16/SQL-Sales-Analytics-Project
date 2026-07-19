create database Sales_Analytics;
use Sales_Analytics;

create table Customers(
Customer_ID int primary key,
Customer_Name varchar(50),
Gender varchar(10),
Age int,
City varchar(50)
);

create table Products(
Product_ID int primary key,
Product_Name varchar(50),
Price decimal(10, 2)
);

create table Orders(
Order_id int primary key,
Customer_ID int,
Order_Date Date,
Payment_Mode varchar(20),
Foreign key(Customer_ID)
References Customers(Customer_ID)
);

create table Order_Details(
Order_Details_ID int primary key,
Order_ID int,
Product_ID int,
Quantity int,
foreign key(Order_ID)
references Orders(Order_ID),
foreign key(Product_ID)
references Products(Product_ID)
);