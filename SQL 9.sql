USE hr_analytics;

SET @old_age_col = (
    SELECT COLUMN_NAME
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = 'hr_analytics'
    AND TABLE_NAME = 'hr_employee_attrition'
    AND RIGHT(COLUMN_NAME, 3) = 'Age'
    LIMIT 1
);

SET @rename_sql = CASE
    WHEN @old_age_col IS NULL
        THEN 'SELECT "Age column not found" AS Result'
    WHEN @old_age_col = 'Age'
        THEN 'SELECT "Age column is already correct" AS Result'
    ELSE CONCAT(
        'ALTER TABLE hr_employee_attrition RENAME COLUMN `',
        REPLACE(@old_age_col, '`', '``'),
        '` TO Age'
    )
END;

PREPARE stmt FROM @rename_sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
