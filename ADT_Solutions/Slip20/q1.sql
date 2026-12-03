-- Slip 20 Q1: Game and Player (many-to-many, 3NF) (SQL)
DROP TABLE IF EXISTS game_player, game, player CASCADE;


CREATE TABLE game (game_name VARCHAR(30) PRIMARY KEY, no_of_players INT CHECK (no_of_players > 0), coach_name VARCHAR(30));
CREATE TABLE player (pid INT PRIMARY KEY, pname VARCHAR(30), address VARCHAR(50), club_name VARCHAR(30));
CREATE TABLE game_player (game_name VARCHAR(30) REFERENCES game, pid INT REFERENCES player, PRIMARY KEY (game_name, pid));

INSERT INTO game VALUES ('Cricket',11,'Ravi'), ('Chess',2,'Anil'), ('Kabaddi',7,'Raj');
INSERT INTO player VALUES (1,'Sagar','Pune','Lions'), (2,'Sneha','Alandi','Tigers'), (3,'Amit','Pune','Lions');
INSERT INTO game_player VALUES ('Cricket',1), ('Chess',2), ('Kabaddi',3);

-- 1. Games with more than 5 players
SELECT * FROM game WHERE no_of_players > 5;
-- 2. Number of players in each club
SELECT club_name, COUNT(*) AS players FROM player GROUP BY club_name;
-- 3. Players whose name starts with S
SELECT * FROM player WHERE pname LIKE 'S%';
