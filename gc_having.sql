USE gaming_cafe;

SELECT p.name, SUM(s.total_cost) AS total_spent
FROM players p

INNER JOIN sessions s ON p.player_id = s.player_id
GROUP BY p.player_id, p.name
HAVING SUM(s.total_cost) > 15
ORDER BY total_spent DESC;