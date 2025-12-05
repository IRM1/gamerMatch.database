# GamerMatch  
MEW Industries  

A web application that helps gamers discover compatible teammates based on shared gaming preferences.

---

## Project Information

### Project Name  
**GamerMatch**  
By MEW Industries (Muhammad, Evan, Wesley)

### Project Overview  
GamerMatch is a web application that helps players find compatible teammates based on their games and gaming preferences.

### Project Description  
GamerMatch was created to solve a common problem among gamers: finding compatible teammates quickly and efficiently. Many students struggle to organize multiplayer or co-op gaming sessions due to differences in game preferences, platforms, and availability. GamerMatch allows users to create gamer profiles that include their platform and favorite games, then browse and connect with other players who share similar interests. While the original idea focused on WSU-only access and in-app messaging, the current system focuses on core profile management and player discovery, with additional features planned for future versions.

### Project Goals
- Enable gamers to easily create and manage their gaming profiles.  
- Allow users to browse and discover other gamers based on shared interests.  
- Build a scalable system that supports future features such as messaging and student authentication.

---



## Project Composition

## MVP

- **Link:** [MVP.md](https://github.com/WSU-kduncan/cs4900-m-e-w-industries/blob/main/MVP.md)  
- **Summary:** Defines the current focus of the GamerMatch MVP, including who the app is for, who it is not for, and the core entities (users, games, matches) that the system is built around.

---

## UI / UX Design

- **Link:** [UI/UX Designs](https://github.com/WSU-kduncan/cs4900-m-e-w-industries/tree/main/UIUX)  
- **Summary:** Contains screenshots and descriptions of the GamerMatch user flows, wireframes, and visual design including profile creation, browsing, and matching screens.

---

## Database Design / Database Instructions

- **Link:** [Database Design & Instructions](https://github.com/WSU-kduncan/cs4900-m-e-w-industries/tree/main/DatabaseDesign#readme)  
- **Summary:** Documents the conceptual, logical, and physical database models, including tables for users, games, genres, consoles, and user matches, along with setup instructions.

---

## API Repository

- **Link:** [GamerMatch API Repository](https://github.com/WSU-kduncan/cs4900-api-m-e-w-industries)  
- **Summary:** Java Spring Boot backend service that provides all implemented GET, POST, PUT, DELETE, and PATCH endpoints used by the GamerMatch frontend and Bruno testing.

---

## Web Design / UI Repository

- **Link:** [GamerMatch UI Repository](https://github.com/WSU-kduncan/cs4900-ui-m-e-w-industries)  
- **Summary:** Angular frontend implementation that allows users to create, browse, update, and delete GamerMatch profiles using live API integration.

## Presentation PDF

- **Link:** [MEW GamerMatch Final Presentation](./MEW_Final.pdf)  
- **Summary:** Final project presentation used for the in-class demo, summarizing the business case, MVP, database design, API endpoints, and UI flows for GamerMatch.


## Final App Screenshots

### Add User

- Fill in all fields and click the **"Add User"** button to add a user to the database.

![Add User Form](./images/addUserForm.png)

- The page refreshes and the newly added user appears at the bottom of the list.

![Added User](./images/addedUser.png)

### Update User

- Fill in all fields and click the **"Update User"** button to update the user’s information.

![Update User Form](./images/updateUserForm.png)

- The page refreshes and the user’s information is updated.

![Updated User](./images/updatedUser.png)

### Delete User

- Enter the user ID number and press the **"Delete"** button.  
- The user profile is deleted and the page refreshes.

![Delete User Form](./images/deleteUserForm.png)



---

