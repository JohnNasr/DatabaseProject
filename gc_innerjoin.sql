USE gaming_cafe;

SELECT
s.session_id,
p.name AS player_name,
st.station_name,
g.title AS game_title,
s.session_date,
s.hours_played,
s.total_cost

FROM sessions s

INNER JOIN players p   ON s.player_id  = p.player_id
INNER JOIN stations st ON s.station_id = st.station_id
INNER JOIN games g     ON s.game_id    = g.game_id

WHERE s.session_date BETWEEN '2026-12-11' AND '2026-12-13'

ORDER BY s.session_date, s.session_id;