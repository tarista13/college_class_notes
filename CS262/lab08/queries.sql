--
-- This SQL script builds a monopoly database, deleting any pre-existing version.
--
-- @author kvlinden
-- @version Summer, 2015
--
-- Edited by Tyler Arista(tja9)
-- Date: 10/28/2023
--

-- Drop previous versions of the tables if they they exist, in reverse order of foreign keys.
DROP TABLE IF EXISTS PieceLocation;
DROP TABLE IF EXISTS Hotel;
DROP TABLE IF EXISTS House;
DROP TABLE IF EXISTS Property;
DROP TABLE IF EXISTS PlayerGame;
DROP TABLE IF EXISTS Game;
DROP TABLE IF EXISTS Player;

-- Create the schema.
CREATE TABLE Game (
	ID integer PRIMARY KEY,
	time timestamp
	);

CREATE TABLE Player (
	ID integer PRIMARY KEY, 
	emailAddress varchar(50) NOT NULL,
	name varchar(50),
	Cash numeric(10,2)
	);

CREATE TABLE PlayerGame (
	gameID integer REFERENCES Game(ID), 
	playerID integer REFERENCES Player(ID),
	score integer
	);
	
CREATE TABLE Property (
	propertyID integer PRIMARY KEY,
	propertyName varchar(50),
	ownerID integer REFERENCES player(ID)
	);

CREATE TABLE House (
	houseID integer PRIMARY KEY,
	propertyID integer REFERENCES Property(propertyID),
	owerID integer REFERENCES Player(ID)
	);

CREATE TABLE Hotel(
	hotelID integer PRIMARY KEY,
	propertyID integer REFERENCES Property(propertyID),
	ownerID integer REFERENCES Player(ID)
	);

CREATE TABLE PieceLocation(
	pieceID integer PRIMARY KEY,
	playerID integer REFERENCES Player(ID),
	location varchar(50)
	);

-- Allow users to select data from the tables.
GRANT SELECT ON Game TO PUBLIC;
GRANT SELECT ON Player TO PUBLIC;
GRANT SELECT ON PlayerGame TO PUBLIC;

GRANT SELECT ON Property TO PUBLIC;
GRANT SELECT ON House TO PUBLIC;
GRANT SELECT ON Hotel TO PUBLIC;
GRANT SELECT ON PieceLocation TO PUBLIC;

-- Add sample records.
INSERT INTO Game VALUES (1, '2006-06-27 08:00:00');
INSERT INTO Game VALUES (2, '2006-06-28 13:20:00');
INSERT INTO Game VALUES (3, '2006-06-29 18:41:00');

INSERT INTO Player(ID, emailAddress) VALUES (1, 'me@calvin.edu');
INSERT INTO Player VALUES (2, 'king@gmail.edu', 'The King');
INSERT INTO Player VALUES (3, 'dog@gmail.edu', 'Dogbreath');

INSERT INTO PlayerGame VALUES (1, 1, 0.00);
INSERT INTO PlayerGame VALUES (1, 2, 0.00);
INSERT INTO PlayerGame VALUES (1, 3, 2350.00);
INSERT INTO PlayerGame VALUES (2, 1, 1000.00);
INSERT INTO PlayerGame VALUES (2, 2, 0.00);
INSERT INTO PlayerGame VALUES (2, 3, 500.00);
INSERT INTO PlayerGame VALUES (3, 2, 0.00);
INSERT INTO PlayerGame VALUES (3, 3, 5500.00);

INSERT INTO Property VALUES (1, 'Boardwalk', 1);
INSERT INTO Property VALUES (2, 'Old Kent Road', 2);
INSERT INTO Property VALUES (3, 'Illinois Avenue', 3);

INSERT INTO Property VALUES (4, 'New York Avenue', 1);
INSERT INTO Property VALUES (5, 'Leicester Square', 2);
INSERT INTO Property VALUES (6, 'Bond Street', 3);


INSERT INTO House VALUES (1, 1, 1);
INSERT INTO House VALUES (2, 2, 2);
INSERT INTO House VALUES (3, 3, 3);

INSERT INTO Hotel VALUES (1, 4, 1);
INSERT INTO Hotel VALUES (2, 5, 2);
INSERT INTO Hotel VALUES (3, 6, 3);

INSERT INTO PieceLocation VALUES (1, 1, 'Boardwalk');
INSERT INTO PieceLocation VALUES (2, 2, 'Old Kent Road');
INSERT INTO PieceLocation VALUES (3, 3, 'Illinois Avenue');

SELECT * FROM Game ORDER BY time DESC;
SELECT * FROM Game WHERE time >= CURRENT_DATE - INTERVAL '7 days';
SELECT * FROM Player WHERE name IS NOT NULL;
SELECT gameID FROM PlayerGame WHERE score > 2000;
SELECT * FROM Player WHERE emailAddress LIKE '%@gmail.com';

SELECT pg.score
FROM Player p
JOIN PlayerGame pg ON p.ID = pg.playerID
WHERE p.name = 'The King'
ORDER BY pg.score DESC;


SELECT p.name
FROM Player p
JOIN PlayerGame pg ON p.ID = pg.playerID
JOIN Game g ON pg.gameID = g.ID
WHERE g.time = '2006-06-28 13:20:00'
ORDER BY pg.score DESC
LIMIT 1;
