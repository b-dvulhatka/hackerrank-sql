SELECT
    H.hacker_id,
    H.name
FROM
    Submissions AS S
JOIN
    Challenges AS C ON S.challenge_id = C.challenge_id
JOIN
    Difficulty AS D ON C.difficulty_level = D.difficulty_level
JOIN
    Hackers AS H ON S.hacker_id = H.hacker_id
WHERE
    S.score = D.score
GROUP BY
    H.hacker_id, H.name
HAVING
    COUNT(S.challenge_id) > 1
ORDER BY
    COUNT(S.challenge_id) DESC,
    H.hacker_id ASC;