SELECT
    H.hacker_id,
    H.name,
    SUM(T.max_score) AS total_score
FROM
    Hackers AS H
JOIN
    (SELECT
        hacker_id,
        challenge_id,
        MAX(score) AS max_score
     FROM Submissions
     GROUP BY hacker_id, challenge_id) AS T
ON
    H.hacker_id = T.hacker_id
GROUP BY
    H.hacker_id, H.name
HAVING
    total_score > 0
ORDER BY
    total_score DESC,
    H.hacker_id ASC;