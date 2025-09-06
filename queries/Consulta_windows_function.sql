WITH DirCounts AS (
  SELECT director,
         type,
         COUNT(*) AS cantidad
  FROM netflix_titles
  WHERE director IS NOT NULL
  GROUP BY director, type
)
SELECT director, type, cantidad,
       RANK() OVER (PARTITION BY type ORDER BY cantidad DESC) AS rank_en_tipo
FROM DirCounts
ORDER BY type, cantidad DESC
LIMIT 100;
