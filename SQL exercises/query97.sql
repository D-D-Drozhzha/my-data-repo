SELECT l.code, l.speed, l.ram, l.price, l.screen
FROM Laptop l
CROSS APPLY (
    SELECT COUNT(s.v) AS cnt,
           MIN(CASE WHEN s.prev IS NULL THEN 1
                    WHEN s.v >= 2 * s.prev THEN 1
                    ELSE 0 END) AS ok
    FROM (
        SELECT x.v, LAG(x.v) OVER (ORDER BY x.v) AS prev
        FROM (VALUES (CAST(l.speed  AS float)),
                     (CAST(l.ram    AS float)),
                     (CAST(l.price  AS float)),
                     (CAST(l.screen AS float))) AS x(v)
        WHERE x.v IS NOT NULL
    ) s
) a
WHERE a.cnt = 4
  AND a.ok = 1;
