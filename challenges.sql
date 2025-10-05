WITH ChallengeCounts AS (
    SELECT
        H.hacker_id,
        H.name,
        COUNT(C.challenge_id) AS challenges_created
    FROM
        Hackers H
    JOIN
        Challenges C ON H.hacker_id = C.hacker_id
    GROUP BY
        H.hacker_id,
        H.name
),
CountFrequency AS (
    SELECT
        challenges_created,
        COUNT(*) AS frequency
    FROM
        ChallengeCounts
    GROUP BY
        challenges_created
)
SELECT
    CC.hacker_id,
    CC.name,
    CC.challenges_created
FROM
    ChallengeCounts CC
JOIN
    CountFrequency CF ON CC.challenges_created = CF.challenges_created
WHERE
    CF.frequency = 1
    OR CC.challenges_created = (SELECT MAX(challenges_created) FROM ChallengeCounts)
ORDER BY
    CC.challenges_created DESC,
    CC.hacker_id ASC;