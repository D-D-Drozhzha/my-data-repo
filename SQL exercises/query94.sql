WITH r AS (
    SELECT pt.date, COUNT(DISTINCT pt.trip_no) AS qty
    FROM Pass_in_trip pt
    JOIN Trip t ON t.trip_no = pt.trip_no
    WHERE t.town_from = 'Rostov'
    GROUP BY pt.date
),
s AS (
    SELECT TOP 1 date AS start_date
    FROM r
    ORDER BY qty DESC, date ASC
)
SELECT DATEADD(dd, n.n, s.start_date) AS date,
       ISNULL(r.qty, 0) AS qty
FROM s
CROSS JOIN (VALUES (0),(1),(2),(3),(4),(5),(6)) AS n(n)
LEFT JOIN r ON r.date = DATEADD(dd, n.n, s.start_date)
ORDER BY date;
