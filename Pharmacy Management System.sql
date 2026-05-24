-- =========================================
-- PHARMACY MANAGEMENT SYSTEM DATABASE
-- =========================================

CREATE DATABASE PharmacyManagementSystem;
USE PharmacyManagementSystem;

-- =========================================
-- TABLE: ADMIN
-- =========================================

CREATE TABLE Admin (
    AdminID INT PRIMARY KEY identity(1,1),
    Username VARCHAR(50) NOT NULL UNIQUE,
    Password VARCHAR(100) NOT NULL
);

-- =========================================
-- TABLE: CUSTOMERS
-- =========================================

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY identity(1,1),
    CustomerName VARCHAR(100) NOT NULL,
    Phone VARCHAR(15),
    Address VARCHAR(200)
);

-- =========================================
-- TABLE: SUPPLIERS
-- =========================================

CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY identity(1,1),
    SupplierName VARCHAR(100) NOT NULL,
    ContactNumber VARCHAR(15),
    Address VARCHAR(200)
);

-- =========================================
-- TABLE: MEDICINES
-- =========================================

CREATE TABLE Medicines (
    MedicineID INT PRIMARY KEY identity(1,1),
    MedicineName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Quantity INT,
    ExpiryDate DATE,
    SupplierID INT,
    
    FOREIGN KEY (SupplierID)
    REFERENCES Suppliers(SupplierID)
);

-- =========================================
-- TABLE: EMPLOYEES
-- =========================================

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY identity(1,1),
    EmployeeName VARCHAR(100) NOT NULL,
    Position VARCHAR(50),
    Salary DECIMAL(10,2),
    Phone VARCHAR(15)
);

-- =========================================
-- TABLE: SALES
-- =========================================

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY identity(1,1),
    CustomerID INT,
    EmployeeID INT,
    SaleDate DATE,
    TotalAmount DECIMAL(10,2),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID),

    FOREIGN KEY (EmployeeID)
    REFERENCES Employees(EmployeeID)
);

-- =========================================
-- TABLE: SALE DETAILS
-- =========================================

CREATE TABLE SaleDetails (
    SaleDetailID INT PRIMARY KEY identity(1,1),
    SaleID INT,
    MedicineID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),

    FOREIGN KEY (SaleID)
    REFERENCES Sales(SaleID),

    FOREIGN KEY (MedicineID)
    REFERENCES Medicines(MedicineID)
);

-- =========================================
-- INSERT SAMPLE DATA
-- =========================================

-- Admin
INSERT INTO Admin (Username, Password)
VALUES ('admin', 'admin123');

-- Customers
INSERT INTO Customers (CustomerName, Phone, Address)
VALUES
('Ali Khan', '03001234567', 'Lahore'),
('Ahmed Raza', '03111234567', 'Karachi');

-- Suppliers
INSERT INTO Suppliers (SupplierName, ContactNumber, Address)
VALUES
('ABC Pharma', '03211234567', 'Islamabad'),
('HealthCare Ltd', '03331234567', 'Lahore');

-- Medicines
INSERT INTO Medicines
(MedicineName, Category, Price, Quantity, ExpiryDate, SupplierID)
VALUES
('Panadol', 'Tablet', 50.00, 100, '2027-12-31', 1),
('Disprin', 'Tablet', 30.00, 200, '2026-08-15', 2),
('Augmentin', 'Capsule', 120.00, 80, '2027-05-10', 1);

-- Employees
INSERT INTO Employees
(EmployeeName, Position, Salary, Phone)
VALUES
('Usman Ali', 'Pharmacist', 50000, '03451234567'),
('Hassan Raza', 'Cashier', 35000, '03561234567');

-- Sales
INSERT INTO Sales
(CustomerID, EmployeeID, SaleDate, TotalAmount)
VALUES
(1, 1, '2026-05-16', 150.00);

-- Sale Details
INSERT INTO SaleDetails
(SaleID, MedicineID, Quantity, SubTotal)
VALUES
(1, 1, 2, 100.00),
(1, 2, 1, 50.00);




-- =========================================
-- VIEW DATA
-- =========================================

SELECT * FROM Admin;
SELECT * FROM Customers;
SELECT * FROM Suppliers;
SELECT * FROM Medicines;
SELECT * FROM Employees;
SELECT * FROM Sales;
SELECT * FROM SaleDetails;


UPDATE Medicines
SET 
    Price = 60.00,                 
    Quantity = Quantity + 30       
WHERE MedicineID = 1;



DELETE FROM Customers
WHERE CustomerID = 2; 

