SELECT
    DAH.submission_date,
    DAH.ActiveHackerCount,
    TH.hacker_id,
    H.name
FROM
    -- Subquery to calculate the count of daily active hackers
    (
        SELECT
            submission_date,
            COUNT(hacker_id) AS ActiveHackerCount
        FROM (
            SELECT
                S1.submission_date,
                S1.hacker_id
            FROM (SELECT DISTINCT submission_date, hacker_id FROM Submissions) AS S1
            WHERE (
                SELECT COUNT(DISTINCT S2.submission_date)
                FROM Submissions AS S2
                WHERE S2.hacker_id = S1.hacker_id
                  AND S2.submission_date <= S1.submission_date
            ) = DATEDIFF(S1.submission_date, '2016-03-01') + 1
        ) AS ActiveHackers
        GROUP BY
            submission_date
    ) AS DAH
JOIN
    -- Subquery to find the top hacker each day
    (
        SELECT
            daily_counts.submission_date,
            MIN(daily_counts.hacker_id) AS hacker_id
        FROM
            (SELECT submission_date, hacker_id, COUNT(*) AS submission_count FROM Submissions GROUP BY submission_date, hacker_id) AS daily_counts
        JOIN
            (SELECT submission_date, MAX(submission_count) AS max_submission_count
             FROM (SELECT submission_date, hacker_id, COUNT(*) AS submission_count FROM Submissions GROUP BY submission_date, hacker_id) AS temp_counts
             GROUP BY submission_date) AS max_counts
        ON daily_counts.submission_date = max_counts.submission_date AND daily_counts.submission_count = max_counts.max_submission_count
        GROUP BY
            daily_counts.submission_date
    ) AS TH ON DAH.submission_date = TH.submission_date
JOIN
    Hackers AS H ON TH.hacker_id = H.hacker_id
ORDER BY
    DAH.submission_date;