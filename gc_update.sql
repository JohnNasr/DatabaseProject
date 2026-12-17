USE gaming_cafe;

UPDATE players
SET membership = 'Gold'
WHERE player_id = 13;

SELECT * FROM players WHERE player_id = 13;