DROP DATABASE IF EXISTS bai3_ss02;
CREATE DATABASE bai3_ss02;
USE bai3_ss02;
CREATE TABLE customers(
 customerID int PRIMARY KEY,
 customerName varchar(50) not null 
 );
CREATE TABLE orders(
	orderID int primary key ,
    customerID int not null,
    OrderDate DATETIME NOT NULL DEFAULT now(),
    TotalAmount DECIMAL(18, 2) NOT NULL DEFAULT '0',
    foreign key (customerId) references customers(customerID)
);
