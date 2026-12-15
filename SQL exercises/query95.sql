WITH f AS (
    SELECT t.id_comp, COUNT(*) AS flights
    FROM (SELECT DISTINCT trip_no, date FROM Pass_in_trip) d
    JOIN Trip t ON t.trip_no = d.trip_no
    GROUP BY t.id_comp
),
p AS (
    SELECT t.id_comp,
           COUNT(DISTINCT t.plane)   AS planes,
           COUNT(DISTINCT pt.ID_psg) AS diff_psg,
           COUNT(*)                  AS total_psg
    FROM Pass_in_trip pt
    JOIN Trip t ON t.trip_no = pt.trip_no
    GROUP BY t.id_comp
)
SELECT c.name, f.flights, p.planes, p.diff_psg, p.total_psg
FROM Company c
JOIN f ON f.id_comp = c.ID_comp
JOIN p ON p.id_comp = c.ID_comp;
