-- Slip 23 Q3: Game and Player (many-to-many) (SQL)
DROP TABLE IF EXISTS game_player, game, player CASCADE;


CREATE TABLE game (gno INT PRIMARY KEY, gname VARCHAR(30), no_of_player INT, coach_name VARCHAR(30), captain VARCHAR(30));
CREATE TABLE player (p_no INT PRIMARY KEY, p_name VARCHAR(30));
CREATE TABLE game_player (gno INT REFERENCES game ON DELETE CASCADE, p_no INT REFERENCES player ON DELETE CASCADE, PRIMARY KEY (gno, p_no));

INSERT INTO game VALUES (1,'Hockey',11,'Raj','Amit'), (2,'Kabaddi',7,'Anil','Sunil'), (3,'Cricket',11,'Ravi','Rohit'), (4,'Rugby',15,'Tom','Sam');
INSERT INTO player VALUES (1,'Amit'), (2,'Zeben'), (3,'Sunil');
INSERT INTO game_player VALUES (1,1), (1,2), (2,3), (3,1), (4,3);

-- a) Players of Hockey
SELECT p.p_name FROM player p JOIN game_player gp ON p.p_no = gp.p_no JOIN game g ON g.gno = gp.gno WHERE g.gname = 'Hockey';
-- b) Delete player Zeben
DELETE FROM player WHERE p_name = 'Zeben';
SELECT * FROM player;
-- c) Players playing more than one game
SELECT p.p_name FROM player p JOIN game_player gp ON p.p_no = gp.p_no GROUP BY p.p_no, p.p_name HAVING COUNT(*) > 1;
-- d) Game with highest number of players
SELECT gname FROM game WHERE no_of_player = (SELECT MAX(no_of_player) FROM game);
