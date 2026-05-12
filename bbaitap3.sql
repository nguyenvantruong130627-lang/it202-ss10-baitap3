use companydb;

CREATE TABLE Patients (
Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
Full_Name VARCHAR(100),
Phone varchar(15),
Age INT,
Address varchar(255)
);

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

-- Chèn dữ liệu mâu
INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại' );
INSERT INTO Invoices VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2,
1000.00);

CREATE OR REPLACE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name AS 'Tên khoa',
    COUNT(DISTINCT i.Patient_ID) AS 'Tổng số bệnh nhân',
    SUM(i.Amount) AS 'Tổng doanh thu'
FROM Departments d
LEFT JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name;

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View 
SET `Tổng doanh thu` = 2000.00 
WHERE `Tên khoa` = 'Nội';



