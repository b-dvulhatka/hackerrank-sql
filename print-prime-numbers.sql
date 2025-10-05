WITH RECURSIVE Numbers (n) AS (
    -- 1. Anchor Member: Start the sequence at 2, the first prime number.
    SELECT 2
    UNION ALL
    -- 2. Recursive Member: Increment n by 1 until it reaches 1000.
    SELECT n + 1
    FROM Numbers
    WHERE n < 1000
)
-- 5. Aggregate the final list into a single string.
SELECT GROUP_CONCAT(T1.n SEPARATOR '&')
FROM Numbers AS T1
-- 3. Filter the sequence to keep only prime numbers.
WHERE NOT EXISTS (
    -- 4. Subquery to check for divisors.
    SELECT 1
    FROM Numbers AS T2
    WHERE T1.n % T2.n = 0 AND T2.n < T1.n
);