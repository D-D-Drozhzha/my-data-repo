WITH blue AS (
    SELECT b.B_Q_ID
    FROM utB b
    JOIN utV v ON v.V_ID = b.B_V_ID
    WHERE v.V_COLOR = 'B'
    GROUP BY b.B_Q_ID
    HAVING SUM(CAST(b.B_VOL AS int)) > 0
),
red AS (
    SELECT v.V_ID, v.V_NAME
    FROM utV v
    JOIN utB b ON b.B_V_ID = v.V_ID
    WHERE v.V_COLOR = 'R'
    GROUP BY v.V_ID, v.V_NAME
    HAVING COUNT(*) > 1
)
SELECT r.V_NAME
FROM red r
WHERE EXISTS (
    SELECT 1
    FROM utB b
    JOIN blue q ON q.B_Q_ID = b.B_Q_ID
    WHERE b.B_V_ID = r.V_ID
);
