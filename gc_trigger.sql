USE gaming_cafe;

DELIMITER //
CREATE TRIGGER set_station_occupied
AFTER INSERT ON sessions
FOR EACH ROW
BEGIN
    UPDATE stations SET status = 'Occupied' WHERE station_id = NEW.station_id;
END //
DELIMITER ;

INSERT INTO sessions (session_id, player_id, station_id, game_id, session_date, hours_played, total_cost)
VALUES (7, 6, 1, 7, '2026-12-17', 1.00, 4.00);

SELECT station_name, status FROM stations WHERE station_id = 1;