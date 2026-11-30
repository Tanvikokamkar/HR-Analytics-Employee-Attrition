USE hr_analytics;

SELECT
    CASE
        WHEN YearsAtCompany BETWEEN 0 AND 2 THEN '0-2 Years'
        WHEN YearsAtCompany BETWEEN 3 AND 5 THEN '3-5 Years'
        WHEN YearsAtCompany BETWEEN 6 AND 10 THEN '6-10 Years'
        WHEN YearsAtCompany BETWEEN 11 AND 15 THEN '11-15 Years'
        ELSE '16+ Years'
    END AS Experience_Group,

    COUNT(*) AS Total_Employees,

    SUM(CASE WHEN Attrition = 'Yes'
        THEN 1 ELSE 0 END) AS Employees_Left,

    ROUND(
        SUM(CASE WHEN Attrition = 'Yes'
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate

FROM hr_employee_attrition
GROUP BY Experience_Group
ORDER BY MIN(YearsAtCompany);