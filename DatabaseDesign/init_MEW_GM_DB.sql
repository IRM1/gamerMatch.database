
CREATE OR REPLACE ROLE MEW_GM_DB_Views;
GRANT SELECT ON MEW_GM_DB.* TO MEW_GM_DB_Views;

USE MEW_GM_DB;

-- DROP TABLE IF EXISTS Genre;

CREATE TABLE Genre (

    Genre_Id TINYINT PRIMARY KEY AUTO_INCREMENT NOT NULL
    , Genre_Name VARCHAR(30) NOT NULL
    , Genre_Description VARCHAR(254)
);

-- DROP TABLE IF EXISTS Console;

CREATE TABLE Console (

    Console_Id TINYINT PRIMARY KEY AUTO_INCREMENT NOT NULL
    , Console_Name VARCHAR(10) NOT NULL
);

-- DROP TABLE IF EXISTS Game;

CREATE TABLE Game (

    Game_Id INT PRIMARY KEY AUTO_INCREMENT NOT NULL
    , Game_Title VARCHAR(50) NOT NULL
    , Single_Player BOOLEAN DEFAULT 1 NOT NULL
    , Multi_Player BOOLEAN DEFAULT 0 NOT NULL
    , Primary_Genre TINYINT NOT NULL
    , FOREIGN KEY (Primary_Genre) REFERENCES Genre(Genre_Id)
);

-- DROP TABLE IF EXISTS User;

CREATE TABLE User (

    User_Id INT PRIMARY KEY AUTO_INCREMENT NOT NULL
    , First_Name VARCHAR(15) NOT NULL
    , Last_Name VARCHAR(20)
    , Dob DATE NOT NULL
    , Email VARCHAR(50) NOT NULL
    , Gamertag VARCHAR(25) NOT NULL
    , Preferred_Console TINYINT NOT NULL
    , About_User VARCHAR(500)
    , FOREIGN KEY (Preferred_Console) REFERENCES Console(Console_Id)
);

-- DROP TABLE IF EXISTS UserGames;

CREATE TABLE UserGames (

    User_Id INT NOT NULL
    , Game_Id INT NOT NULL
    , PRIMARY KEY (User_Id, Game_Id)
    , FOREIGN KEY (User_Id) REFERENCES User(User_Id)
    , FOREIGN KEY (Game_Id) REFERENCES Game(Game_Id)
);

-- DROP TABLE IF EXISTS Matched_User;

CREATE TABLE Matched_User (

    User_Id INT NOT NULL
    , Liked_User_Id INT NOT NULL
    , Is_Matched BOOLEAN DEFAULT 0
    , PRIMARY KEY (User_Id, Liked_User_Id)
    , FOREIGN KEY (User_Id) REFERENCES User(User_Id)
    , FOREIGN KEY (Liked_User_Id) REFERENCES User(User_Id)

);

INSERT INTO Console (Console_Name) VALUES ('PlayStation');
INSERT INTO Console (Console_Name) VALUES ('Nintendo');
INSERT INTO Console (Console_Name) VALUES ('Xbox');
INSERT INTO Console (Console_Name) VALUES ('PC');

INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('MOBA', 'Multiplayer Online Battle Arena');
INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('FPS', 'First Person Shooter');
INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('RPG', 'Role-Playing Game');
INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('Sports', 'Sports');
INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('Racing', 'Vroom Vroom');
INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('Fighting', 'Boom Pow');
INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('Puzzle', 'Big think');
INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('Adventure', 'It''s dangerous bussiness steeping out your front door');
INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('Survival', 'survive');
INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('Strategy', 'strats');
INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('Battle Royale', 'darn kids and their fortnite');
INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('Sandbox', 'they yearn for the mines...');
INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('Hero Shooter', 'toxic af');
INSERT INTO Genre (Genre_Name, Genre_Description) VALUES ('Horror', 'spooky');

INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Fortnite', 0, 1, 11);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Pokemon: Unite', 0, 1, 1);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Call of Duty', 1, 1, 2);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('League of Legends', 0, 1, 1);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Minecraft', 1, 1, 12);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Apex Legends', 0, 1, 11);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Overwatch', 0, 1, 13);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Valorant', 0, 1, 13);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('TLoZ: Tears of the Kingdom', 1, 0, 3);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('FIFA', 1, 1, 4);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Mario Kart World', 1, 1, 5);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Tekken', 1, 1, 6);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Tetris', 1, 0, 7);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Assassin''s Creed', 1, 0, 8);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Palworld', 1, 1, 9);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Civilization', 1, 0, 10);
INSERT INTO Game (Game_Title, Single_Player, Multi_Player, Primary_Genre) VALUES ('Resident Evil', 1, 0, 14);

