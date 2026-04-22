USE hr_analytics;

-- =====================================================
-- KPI 1: Average Attrition Rate for All Departments
-- =====================================================
SELECT 
    Department,
    ROUND(AVG(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100, 2) AS Attrition_Rate_Percent
FROM hr_1
GROUP BY Department;

-- =====================================================
-- KPI 2: Average Hourly Rate of Male Research Scientist
-- =====================================================
SELECT 
    ROUND(AVG(HourlyRate), 2) AS Avg_Hourly_Rate_Male_Research_Scientist
FROM hr_1
WHERE Gender = 'Male'
  AND JobRole = 'Research Scientist';

-- =====================================================
-- KPI 3: Attrition Rate vs Monthly Income Stats
-- =====================================================
SELECT 
    CASE 
        WHEN hr_2.MonthlyIncome <= 5000 THEN '0-5000'
        WHEN hr_2.MonthlyIncome <= 10000 THEN '5001-10000'
        WHEN hr_2.MonthlyIncome <= 15000 THEN '10001-15000'
        ELSE '15001+'
    END AS Income_Band,
    
    COUNT(*) AS Total_Employees,
    
    SUM(CASE WHEN hr_1.Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    
    ROUND(AVG(CASE WHEN hr_1.Attrition = 'Yes' THEN 1 ELSE 0 END) * 100, 2) AS Attrition_Rate_Percent

FROM hr_1
JOIN hr_2
    ON hr_1.EmployeeNumber = hr_2.Employee_ID
GROUP BY Income_Band
ORDER BY Income_Band;

-- =====================================================
-- KPI 4: Average Working Years for Each Department
-- =====================================================
SELECT 
    hr_1.Department,
    ROUND(AVG(hr_2.TotalWorkingYears), 2) AS Avg_Working_Years
FROM hr_1
JOIN hr_2
    ON hr_1.EmployeeNumber = hr_2.Employee_ID
GROUP BY hr_1.Department;

-- =====================================================
-- KPI 5: Job Role vs Work Life Balance
-- =====================================================
SELECT 
    hr_1.JobRole,
    ROUND(AVG(hr_2.WorkLifeBalance), 2) AS Avg_Work_Life_Balance
FROM hr_1
JOIN hr_2
    ON hr_1.EmployeeNumber = hr_2.Employee_ID
GROUP BY hr_1.JobRole
ORDER BY Avg_Work_Life_Balance DESC;

-- =====================================================
-- KPI 6: Attrition Rate vs Years Since Last Promotion
-- =====================================================
SELECT 
    hr_2.YearsSinceLastPromotion,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN hr_1.Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND(AVG(CASE WHEN hr_1.Attrition = 'Yes' THEN 1 ELSE 0 END) * 100, 2) AS Attrition_Rate_Percent
FROM hr_1
JOIN hr_2
    ON hr_1.EmployeeNumber = hr_2.Employee_ID
GROUP BY hr_2.YearsSinceLastPromotion
ORDER BY hr_2.YearsSinceLastPromotion;
