# MEW Database Design

## Models

### Conceptual Model

High-level view of how data flows through the app and how the main entities relate to each other, including their major data fields.  
![Conceptual Model](./images/Conceptual.png)

### Logical Model

Detailed model of the tables, including primary keys and foreign keys (highlighted in red with underlined font).  
![Logical Model](./images/Logical.png)

### Physical Model

Database implementation view showing column data types, constraints, and how they build on the logical model.  
![Physical Model](./images/Physical.png)


## Initializing the Database with Docker and DBeaver

- Make sure host port `3308` is available. The included `docker-compose.yml` maps MariaDB from container port `3306` to host port `3308`.
- In Docker Desktop or a terminal, navigate to the folder that contains `docker-compose.yml` and `init_MEW_GM_DB.sql`.

![ls](./images/lscap1.PNG)

- From that directory, start the database with `docker compose up`.

![compose](./images/dockercomposeupcap.PNG)

- Open DBeaver, then under the `Database` tab select `New Database Connection`.
- Choose MariaDB as the engine.

![select](./images/selectdbcap.PNG)

- Use `localhost` as the host.
- Set the port to `3308`.
- Set the database name to `MEW_GM_DB`.
- Use the credentials from `docker-compose.yml`: root password `toor`, optional application user `user`, optional application password `password`.
- Select `Finish`.

![setup](./images/mariadbsetupcap.PNG)

## Business Questions and SQL Queries

- This is the main profile viewing page or home query:

```
SELECT u.First_Name, u.About_User, g.Game_Title
FROM User AS u
INNER JOIN UserGames AS ug
    ON u.User_Id = ug.User_Id
INNER JOIN Game AS g
    ON ug.Game_Id = g.Game_Id
WHERE u.Preferred_Console = ?; -- desired console here
```

- This is the matches page query where a user's matches are displayed in rows:

```
SELECT mu.Liked_User_Id, liked_user.First_Name
FROM Matched_User AS mu
INNER JOIN User AS liked_user
    ON liked_user.User_Id = mu.Liked_User_Id
WHERE mu.User_Id = ? AND mu.Is_Matched != 0;
```

- This is for displaying a specific matched user to interact and exchange info with:

```
SELECT liked_user.First_Name, liked_user.Gamertag, liked_user.About_User
FROM User AS liked_user
INNER JOIN Matched_User AS mu
    ON liked_user.User_Id = mu.Liked_User_Id
WHERE mu.User_Id = ? AND mu.Liked_User_Id = ?;
```
