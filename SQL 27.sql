USE hr_analytics;

SELECT
    COUNT(*) AS Total_Employees,

    SUM(CASE WHEN Attrition = 'Yes'
        THEN 1 ELSE 0 END) AS Employees_Left,

    SUM(CASE WHEN Attrition = 'No'
        THEN 1 ELSE 0 END) AS Employees_Stayed,

    ROUND(
        SUM(CASE WHEN Attrition = 'Yes'
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate,

    ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income,

    ROUND(AVG(YearsAtCompany), 2) AS Average_Years_At_Company

FROM hr_employee_attrition;

