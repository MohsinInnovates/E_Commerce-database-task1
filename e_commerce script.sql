
--  select the Database
USE e_commerce;
-- Customer table
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100) NOT NULL ,
    Password VARCHAR(255)
);
   USE e_commerce;
-- Products table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(255) NOT NULL,
    Description TEXT,
    Price DECIMAL(10, 2) NOT NULL,
    StockQuantity INT NOT NULL
);

USE e_commerce;
-- Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    customerID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    Status VARCHAR(50),
    FOREIGN KEY (customerID) REFERENCES customer(customerID)
);
Use e_commerce;
-- orderdetails table
CREATE TABLE Oderdetails(
  orderdetail_id INT PRIMARY KEY AUTO_INCREMENT,
  Orderid INT,
  productID int,
  Quantity int NOT NULL,
  Subtotal Decimal(10,2) NOT NULL,
  foreign key (orderID) REFERENCES orders (orderID),
  foreign key (productID) references Products (productID)
  
  );
 
