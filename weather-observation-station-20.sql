WITH NumberedStation AS (
  SELECT
    LAT_N,
    ROW_NUMBER() OVER(ORDER BY LAT_N) AS RowNum,
    COUNT(*) OVER() AS TotalCount
  FROM STATION
)
SELECT ROUND(AVG(LAT_N), 4)
FROM NumberedStation
WHERE RowNum >= TotalCount / 2.0 AND RowNum <= TotalCount / 2.0 + 1;