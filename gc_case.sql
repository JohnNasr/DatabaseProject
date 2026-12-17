USE gaming_cafe;

SELECT session_id, hours_played,
    CASE
        WHEN hours_played >= 3 THEN 'Long'
        WHEN hours_played >= 2 THEN 'Medium'
        ELSE 'Short'
    END AS session_length
FROM sessions
ORDER BY session_id;