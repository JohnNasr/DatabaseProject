USE gaming_cafe;

INSERT INTO players (player_id, name, email, membership, joined_date) VALUES
(1, 'John', 'john@gmail.com', 'Gold', '2026-10-01'),
(2, 'Arman', 'arman@gmail.com', 'Silver', '2026-10-15'),
(3, 'Maya Lin', 'maya@gmail.com', 'Gold', '2026-11-01'),
(4, 'Liam', 'liam@gmail.com', 'Standard', '2026-11-12'),
(5, 'Sofia', 'sofia@gmail.com', 'Silver', '2026-11-20'),
(6, 'Noah', 'noah@gmail.com', 'Standard', '2026-12-01'),
(7, 'Lena', 'lena@gmail.com', 'Standard', '2026-11-03'),
(8, 'Yusuf', 'yusuf@gmail.com', 'Gold', '2026-10-20'),
(9, 'Emma', 'emma@gmail.com', 'Silver', '2026-11-25'),
(10, 'Karim', 'karim@gmail.com', 'Standard', '2026-12-02'),
(11, 'Jonas', 'jonas@gmail.com', 'Gold', '2026-10-08'),
(12, 'Mia', 'mia@gmail.com', 'Standard', '2026-12-05');

INSERT INTO stations (station_id, station_name, station_type, hourly_rate, status) VALUES
(1, 'PC-01', 'Standard PC', 4.00, 'Available'),
(2, 'PC-02', 'Standard PC', 4.00, 'Occupied'),
(3, 'PC-03', 'High-End PC', 6.00, 'Available'),
(4, 'PS5-01', 'PlayStation 5', 7.00, 'Available'),
(5, 'VIP-01', 'VIP Booth', 12.00, 'Maintenance');

INSERT INTO games (game_id, title, genre, platform) VALUES
(1, 'Grand Theft Auto 6', 'Action', 'PS5'),
(2, 'Call of Duty', 'Shooter', 'PC'),
(3, 'Resident Evil', 'Horror', 'PC'),
(4, 'The Witcher', 'RPG', 'PC'),
(5, 'Valorant', 'Shooter', 'PC'),
(6, 'EA Sports FC 26', 'Sports', 'PS5'),
(7, 'Minecraft', 'Sandbox', 'PC'),
(8, 'Tekken 8', 'Fighting', 'PS5');

INSERT INTO sessions (session_id, player_id, station_id, game_id, session_date, hours_played, total_cost) VALUES
(1, 1, 3, 2, '2026-12-11', 3.00, 18.00),
(2, 2, 1, 4, '2026-12-13', 2.50, 10.00),
(3, 3, 4, 1, '2026-12-11', 2.00, 14.00),
(4, 4, 1, 5, '2026-12-12', 3.00, 12.00),
(5, 5, 5, 1, '2026-12-12', 2.00, 24.00),
(6, 1, 2, 3, '2026-12-13', 1.50,6.00);

INSERT INTO transactions (transaction_id, session_id, amount, payment_method, transaction_date) VALUES
(1, 1, 18.00, 'Card', '2026-12-11'),
(2, 2, 10.00, 'Cash', '2026-12-13'),
(3, 3, 14.00, 'Card', '2026-12-11'),
(4, 4, 12.00, 'Cash', '2026-12-12'),
(5, 5, 24.00, 'Card', '2026-12-12'),
(6, 6,6.00, 'Cash', '2026-12-13');
