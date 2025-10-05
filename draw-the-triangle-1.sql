WITH RECURSIVE PatternCTE (n) AS (
    -- Anchor member: This is the starting point. We start with 20 asterisks.
    SELECT 20
    UNION ALL
    -- Recursive member: This part subtracts 1 from the previous value and repeats
    -- until the termination condition (n > 1) is met.
    SELECT n - 1
    FROM PatternCTE
    WHERE n > 1
)
-- Final SELECT statement to generate the pattern
SELECT REPEAT('* ', n)
FROM PatternCTE;