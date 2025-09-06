WITH ConteoDirectores AS (
    SELECT director, COUNT(*) AS cantidad_titulos
    FROM netflix_titles
    WHERE director IS NOT NULL AND TRIM(director) <> ''
    GROUP BY director
)
SELECT director, cantidad_titulos
FROM ConteoDirectores
ORDER BY cantidad_titulos DESC
LIMIT 20;
