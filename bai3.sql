CREATE DATABASE hospital_manager;
USE hospital_manager;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2)
);

INSERT INTO Departments VALUES 
(1, 'Nội'), 
(2, 'Ngoại');

INSERT INTO Invoices VALUES 
(101, 1, 1, 500.00),
(102, 2, 1, 300.00),
(103, 3, 2, 700.00);

CREATE VIEW Department_Revenue_View AS
SELECT D.Dept_Name, COUNT(I.Patient_ID) total_patient , SUM(I.Amount) total_money
FROM Departments D
JOIN Invoices I ON D.Dept_ID = I.Dept_ID
GROUP BY D.Dept_Name;

DROP VIEW Department_Revenue_View;

SELECT * FROM Department_Revenue_View;