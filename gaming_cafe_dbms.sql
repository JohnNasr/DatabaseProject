DROP DATABASE IF EXISTS gaming_cafe;
CREATE DATABASE gaming_cafe;
USE gaming_cafe;

CREATE TABLE players (
player_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
membership VARCHAR(20) NOT NULL DEFAULT 'Standard' CHECK (membership IN ('Standard', 'Silver', 'Gold')),
joined_date DATE NOT NULL
);

CREATE TABLE stations (
station_id INT AUTO_INCREMENT PRIMARY KEY,
station_name VARCHAR(20) NOT NULL UNIQUE,
station_type VARCHAR(30) NOT NULL,
hourly_rate DECIMAL(6,2) NOT NULL CHECK (hourly_rate > 0),
status VARCHAR(20) NOT NULL DEFAULT 'Available' CHECK (status IN ('Available', 'Occupied', 'Maintenance'))
);

CREATE TABLE games (
game_id INT AUTO_INCREMENT PRIMARY KEY,
title VARCHAR(100) NOT NULL UNIQUE,
genre VARCHAR(50) NOT NULL,
platform VARCHAR(30) NOT NULL
);

CREATE TABLE sessions (
session_id INT AUTO_INCREMENT PRIMARY KEY,
player_id INT NOT NULL,
station_id INT NOT NULL,
game_id INT NOT NULL,
session_date DATE NOT NULL,
hours_played DECIMAL(4,2) NOT NULL CHECK (hours_played > 0),
total_cost DECIMAL(8,2) NOT NULL CHECK (total_cost >= 0),
FOREIGN KEY (player_id) REFERENCES players(player_id),
FOREIGN KEY (station_id) REFERENCES stations(station_id),
FOREIGN KEY (game_id) REFERENCES games(game_id)
);

CREATE TABLE transactions (
transaction_id INT AUTO_INCREMENT PRIMARY KEY,
session_id INT NOT NULL,
amount DECIMAL(8,2) NOT NULL CHECK (amount > 0),
payment_method VARCHAR(20) NOT NULL CHECK (payment_method IN ('Card', 'Cash')),
transaction_date DATE NOT NULL,
FOREIGN KEY (session_id) REFERENCES sessions(session_id)
);

CREATE INDEX idx_stations_status ON stations(status);
CREATE INDEX idx_sessions_date ON sessions(session_date);
CREATE INDEX idx_transactions_method ON transactions(payment_method);