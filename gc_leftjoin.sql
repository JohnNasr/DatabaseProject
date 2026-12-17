USE gaming_cafe;

SELECT
p.name,
p.membership,
COUNT(s.session_id) AS total_sessions
FROM players p
LEFT JOIN sessions s ON p.player_id = s.player_id
GROUP BY p.player_id, p.name, p.membership
ORDER BY total_sessions DESC;