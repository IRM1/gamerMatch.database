# MEW Database Design

## Models

### Conceptual Model

Our conceptual model showing the flow of data in our app with major data fields in our entities.

### Logical Model

Our logical model including primary and foreign keys (indicated in red underlined font)

### Physical Model

This builds on the logical model but with column data types and constraints marked

## Initializing our database using Docker and DBeaver

- Make sure port 3306 is open
- In the Docker CLI on Docker Desktop, navigate to a folder that contains our docker-compose.yml file and our `init_MEW_GM_DB.sql` file

![ls](./images/lscap1.PNG)

- still in the Docker CLI, once in the correct directory, run the comand `docker compose up`

![compose](./images/dockercomposeupcap.PNG)

- navigate now to DBeaver, and under the `Database` tab, select `New Database Connection`
- then select MariaDB as the engine

![select](./images/selectdbcap.PNG)

- leave the server host as `localhost`, make sure in the `Port` window it says 3306, the `Database` field should be `MEW_GM_DB`
- then enter your root username and password and select `Finish`

![setup](./images/mariadbsetupcap.PNG)

## Business Questions and SQL Queries

- This would be our Main Profile viewing page/home query:

```
SELECT u.First_Name, u.About_User, g.Game_Title
FROM User AS u
INNER JOIN User_Games AS ug
    ON u.User_Id = ug.User_Id
INNER JOIN Game AS g
    ON ug.Game_Id = g.Game_Id
WHERE u.Preferred_Console = ; -- desired console here
```

- This would be our "Matches" page query where all the matches are displayed in rows:

```
SELECT Liked_User_Id, liked_user.First_Name
FROM Matched_User AS mu
INNER JOIN User AS liked_user
    ON liked_user.User_Id = mu.Liked_User_Id
WHERE Matched != 0;
```

- This would be for displaying a specific matched user to interact and exchange info with:

```
SELECT liked_user.First_Name, liked_user.Gamertag, liked_user.About_User
FROM User AS liked_user
INNER JOIN Matched_User AS mu
    ON liked_user.User_Id = mu.Liked_User_Id
WHERE mu.User_Id = ; -- current user here
```
