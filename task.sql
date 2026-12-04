# Create database
CREATE DATABASE ShopDB;
USE ShopDB;

# Create table Products
CREATE TABLE Products (
    ID INT AUTO_INCREMENT,
    Name VARCHAR(50),
    Description VARCHAR(50),
    Price INT,
    WarehouseAmount INT,
    PRIMARY KEY (ID)
);
DESCRIBE Products;

# Create table Customers
CREATE TABLE Customers(
    ID INT AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(100),
    PRIMARY KEY (ID)
);
DESCRIBE Customers;

# Create table Orders
CREATE TABLE Orders (
    ID INT AUTO_INCREMENT,
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(ID) ON DELETE SET NULL,
    Date DATE,
    PRIMARY KEY (ID)
);
DESCRIBE Orders;

# Create table OrderItems
CREATE TABLE OrderItems(
    ID INT AUTO_INCREMENT,
    OrderID INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(ID) ON DELETE SET NULL,
    ProductID INT,
    FOREIGN KEY (ProductID) REFERENCES Products(ID) ON DELETE SET NULL,
    PRIMARY KEY (ID)
);
DESCRIBE OrderItems;
