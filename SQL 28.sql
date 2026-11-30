USE hr_analytics;

CREATE OR REPLACE VIEW vw_department_attrition AS
SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes'
        THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes'
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM hr_employee_attrition
GROUP BY Department;