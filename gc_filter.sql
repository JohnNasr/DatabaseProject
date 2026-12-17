USE gaming_cafe;

SELECT station_name, station_type, hourly_rate, status

FROM stations
WHERE status = 'Available'
AND hourly_rate BETWEEN 4.00 AND 7.00
ORDER BY hourly_rate ASC;