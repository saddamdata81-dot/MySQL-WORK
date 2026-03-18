use star;
select * from hos;

SELECT SUM(Patients_Count) AS Total_Patients
FROM HOS;

SELECT 
    ROUND(AVG(Doctors_Count), 2) AS Avg_Doctors_Per_Record
FROM HOS;

SELECT 
    Department,
    SUM(Patients_Count) AS Total_Patients
FROM HOS
GROUP BY Department
ORDER BY Total_Patients DESC
LIMIT 3;

SELECT 
    Hospital_name,
    ROUND(SUM(Medical_Exp), 2) AS Total_Medical_Expenses
FROM HOS
GROUP BY Hospital_name
ORDER BY Total_Medical_Expenses DESC
LIMIT 1;

SELECT 
    ROUND(SUM(Medical_Exp) / SUM(DATEDIFF(Discharge_Date, Admission_Date)), 2) AS Daily_Avg_Expense
FROM HOS
WHERE Discharge_Date IS NOT NULL 
  AND Admission_Date IS NOT NULL
  AND Discharge_Date > Admission_Date;
  
  SELECT 
    Hospital_name,
    Department,
    Location,
    Admission_Date,
    Discharge_Date,
    DATEDIFF(Discharge_Date, Admission_Date) AS Length_Of_Stay_Days,
    Patients_Count,
    Medical_Exp
FROM HOS
WHERE Discharge_Date IS NOT NULL 
  AND Admission_Date IS NOT NULL
  AND Discharge_Date > Admission_Date
ORDER BY Length_Of_Stay_Days DESC
LIMIT 1;

SELECT 
    Location AS City,
    SUM(Patients_Count) AS Total_Patients_Treated
FROM HOS
GROUP BY Location
ORDER BY Total_Patients_Treated DESC;

SELECT 
    Department,
    ROUND(AVG(DATEDIFF(Discharge_Date, Admission_Date)), 1) AS Avg_Length_Of_Stay_Days,
    COUNT(*) AS Number_Of_Cases
FROM HOS
WHERE Discharge_Date IS NOT NULL 
  AND Admission_Date IS NOT NULL
  AND Discharge_Date > Admission_Date
GROUP BY Department
ORDER BY Avg_Length_Of_Stay_Days DESC;

SELECT 
    Department,
    SUM(Patients_Count) AS Total_Patients
FROM HOS
GROUP BY Department
ORDER BY Total_Patients ASC
LIMIT 1;


SELECT 
    YEAR(Admission_Date) AS Year,
    MONTH(Admission_Date) AS Month,
    ROUND(SUM(Medical_Exp), 2) AS Total_Medical_Expenses,
    COUNT(*) AS Number_Of_Records
FROM HOS
GROUP BY YEAR(Admission_Date), MONTH(Admission_Date)
ORDER BY Year, Month;

SELECT 
    YEAR(Admission_Date) AS Year,
    MONTHNAME(Admission_Date) AS Month,
    ROUND(SUM(Medical_Exp), 2) AS Total_Expenses,
    ROUND(AVG(Medical_Exp), 2) AS Avg_Expense_Per_Record,
    COUNT(*) AS Records,
    SUM(Patients_Count) AS Total_Patients,
    ROUND(SUM(Medical_Exp) / NULLIF(SUM(Patients_Count), 0), 2) AS Expense_Per_Patient
FROM HOS
GROUP BY YEAR(Admission_Date), MONTH(Admission_Date), MONTHNAME(Admission_Date)
ORDER BY Year, MONTH(Admission_Date);


select * from hos;

CREATE TABLE house (
    UniqueID INT PRIMARY KEY,
    LandUse VARCHAR(100),
    PropertyAddress VARCHAR(255),
    SaleDate DATE,
    SalePrice DECIMAL(10,2),
    LegalReference VARCHAR(50),
    SoldAsVacant VARCHAR(10),
    OwnerName VARCHAR(255),
    OwnerAddress VARCHAR(255),
    Acreage DECIMAL(5,2),
    TaxDistrict VARCHAR(100),
    LandValue DECIMAL(10,2),
    BuildingValue DECIMAL(10,2),
    TotalValue DECIMAL(10,2),
    YearBuilt INT,
    Bedrooms INT,
    FullBath INT,
    HalfBath INT
);
DROP TABLE IF EXISTS house;

CREATE TABLE house (
    UniqueID INT PRIMARY KEY,
    LandUse VARCHAR(100),
    PropertyAddress VARCHAR(255),
    SaleDate DATE,
    SalePrice DECIMAL(10,2),
    LegalReference VARCHAR(50),
    SoldAsVacant VARCHAR(10),
    OwnerName VARCHAR(255),
    OwnerAddress VARCHAR(255),
    Acreage DECIMAL(5,2),
    TaxDistrict VARCHAR(100),
    LandValue DECIMAL(10,2),
    BuildingValue DECIMAL(10,2),
    TotalValue DECIMAL(10,2),
    YearBuilt INT,
    Bedrooms INT,
    FullBath INT,
    HalfBath INT
);
select * from house data;

create database sss;
use sss