CREATE TABLE CUSTOMERS(
	CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Age INT CHECK (Age >= 0),
    DateOfBirth DATE
);
CREATE TABLE ORDERS (
	OrderID INT PRIMARY KEY,
    OrderDate DATETIME DEFAULT (current_date),
    TotalAmount DECIMAL(12,2) NOT NULL CHECK (TotalAmount >= 0),
    CustomerID INT NOT NULL,
    CONSTRAINT FK_Orders_Customers
    FOREIGN KEY (CustomerID)
    REFERENCES CUSTOMERS(CustomerID)
)