WITH RECURSIVE PatternCTE (n) AS (
    -- Anchor member: The starting point of the recursion.
    SELECT 1
    UNION ALL
    -- Recursive member: This part adds 1 to the previous value and repeats
    -- until the termination condition is met.
    SELECT n + 1
    FROM PatternCTE
    WHERE n < 20
)
-- Final SELECT statement to generate the pattern for each number.
SELECT REPEAT('* ', n)
FROM PatternCTE;