USE hr_analytics;

SELECT
    Department,
    COUNT(EmployeeNumber) AS Total_Employees
FROM hr_employee_attrition
GROUP BY Department
ORDER BY Total_Employees DESC;