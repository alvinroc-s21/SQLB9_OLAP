WITH agg AS (
    SELECT
        address,
        MAX(age) - (MIN(age)::numeric / MAX(age)) AS formula,
        AVG(age) AS average
    FROM person
    GROUP BY address
)
SELECT
    address,
    ROUND(formula, 2) AS formula,
    ROUND(average, 2) AS average,
    formula > average AS comparison
FROM agg
ORDER BY address;