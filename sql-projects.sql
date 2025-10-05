-- This CTE creates a grouping key to identify consecutive tasks.
WITH ProjectGroups AS (
    SELECT
        Start_Date,
        End_Date,
        -- This is the key trick: subtracting a sequential row number from the start date.
        -- For consecutive dates, this value remains constant, creating a group.
        DATE_SUB(Start_Date, INTERVAL ROW_NUMBER() OVER (ORDER BY Start_Date) DAY) AS Grouping_Key
    FROM
        Projects
)
-- This final query aggregates the tasks based on the grouping key.
SELECT
    MIN(Start_Date),
    MAX(End_Date)
FROM
    ProjectGroups
GROUP BY
    Grouping_Key
ORDER BY
    -- Primary Sort: by the duration of the project (End_Date - Start_Date)
    DATEDIFF(MAX(End_Date), MIN(Start_Date)),
    -- Secondary Sort: by the project's start date
    MIN(Start_Date);