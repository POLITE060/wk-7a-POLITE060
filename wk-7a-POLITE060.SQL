--Question 1
---- Step 1: Create a normalized table
CREATE TABLE OrderDetails (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100),
    Quantity INT
);

-- Step 2: Insert normalized data manually or via a script
INSERT INTO OrderDetails (OrderID, CustomerName, Product, Quantity)
VALUES
(101, 'Alice', 'Pen', 2),
(101, 'Alice', 'Notebook', 1),
(102, 'Bob', 'Pencil', 3),
(103, 'Charlie', 'Eraser', 1),
(103, 'Charlie', 'Marker', 2);v-- Step 1: Create a normalized table
CREATE TABLE OrderDetails (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100),
    Quantity INT
);

-- Step 2: Insert normalized data manually or via a script
INSERT INTO OrderDetails (OrderID, CustomerName, Product, Quantity)
VALUES
(101, 'Alice', 'Pen', 2),
(101, 'Alice', 'Notebook', 1),
(102, 'Bob', 'Pencil', 3),
(103, 'Charlie', 'Eraser', 1),
(103, 'Charlie', 'Marker', 2);
--Question 2
---- Table 1: Orders (now in 2NF)
CREATE TABLE OrderDetails (
    OrderID INT,
    ProductID VARCHAR(10),
    Quantity INT,
    PRIMARY KEY (OrderID, ProductID)
);

-- Table 2: Products (reference table)
CREATE TABLE Products (
    ProductID VARCHAR(10) PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(5,2)
	);

-- Table 2: Products (reference table)
CREATE TABLE Products (
    ProductID VARCHAR(10) PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(5,2)
);

-- Insert into Products
INSERT INTO Products (ProductID, ProductName, Price)
VALUES
('P01', 'Pen', 1.50),
('P02', 'Notebook', 3.00);

-- Insert into OrderDetails
INSERT INTO OrderDetails (OrderID, ProductID, Quantity)
VALUES
(101, 'P01', 2),
(101, 'P02', 1),
(102, 'P01', 5);