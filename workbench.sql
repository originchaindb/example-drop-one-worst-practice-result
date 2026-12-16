-- Drop one worst practice result
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.races (id TEXT PRIMARY KEY, team TEXT, place BIGINT);

INSERT INTO unishop.races VALUES ('A', 'Coral', 2), ('B', 'Coral', 6), ('C', 'Coral', 1), ('D', 'Bay', 3), ('E', 'Bay', 2), ('F', 'Bay', 3);

SELECT team, SUM(place) AS raw_score
FROM unishop.races
GROUP BY team
ORDER BY team;

SELECT team, SUM(place) - MAX(place) AS adjusted
FROM unishop.races
GROUP BY team
ORDER BY adjusted;
