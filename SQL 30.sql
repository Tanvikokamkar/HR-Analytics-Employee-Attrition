USE hr_analytics;

CREATE OR REPLACE VIEW vw_age_attrition AS
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 27 THEN '18-27'
        WHEN Age BETWEEN 28 AND 37 THEN '28-37'
        WHEN Age BETWEEN 38 AND 47 THEN '38-47'
        WHEN Age BETWEEN 48 AND 57 THEN '48-57'
        ELSE '58-67'
    END AS Age_Group,

    COUNT(*) AS Total_Employees,

    SUM(CASE WHEN Attrition = 'Yes'
        THEN 1 ELSE 0 END) AS Employees_Left,

    ROUND(
        SUM(CASE WHEN Attrition = 'Yes'
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate

FROM hr_employee_attrition
GROUP BY Age_Group;