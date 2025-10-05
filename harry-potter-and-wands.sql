SELECT
    W.id,
    WP.age,
    W.coins_needed,
    W.power
FROM
    Wands AS W
INNER JOIN
    Wands_Property AS WP ON W.code = WP.code
INNER JOIN
    (SELECT
        code,
        power,
        MIN(coins_needed) AS min_coins
     FROM Wands
     GROUP BY code, power) AS Min_Wands
ON
    W.code = Min_Wands.code AND W.power = Min_Wands.power AND W.coins_needed = Min_Wands.min_coins
WHERE
    WP.is_evil = 0
ORDER BY
    W.power DESC,
    WP.age DESC;