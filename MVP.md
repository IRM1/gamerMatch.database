##  GamerMatch – Minimum Viable Product (MVP)

This document defines the **current truth of the GamerMatch MVP** based on what has actually been implemented so far, along with features that are intentionally excluded at this stage.

---

## Point of View

### Who:
- Video gamers who want to find compatible teammates based on shared game preferences and platforms.
- Users who want a simple way to create a gamer profile and browse other players.

### Who NOT:
- Users looking for direct in-app communication or messaging (not yet implemented).
- Administrators or marketing users (future work).
- Users who require WSU-only restricted access at this stage.

---

## Entities

### What:
- **User (Gamer Profile):** Stores name, email, platform, and favorite games.
- **Game:** Stores game title, multiplayer/single-player support, and genre.
- **Match (User to User):** Stores like/match relationships between users.

### What NOT:
- Messaging entity (planned for future).
- Admin or system management entities.
- Authentication/session entities for WSU-only restriction.

## Actions

### When:
- A user wants to set up their gaming identity by adding their gamertag, platform preferences (e.g., PC, Xbox), and favorite games.
- A user is looking for new teammates and wants to browse a list of other players with similar interests.

### When NOT:
- A user wants to chat in real-time or coordinate specific session times (messaging is a future feature).
- A user is currently playing a video game; this app is for finding teammates *before* the gaming session starts.

---

## Links

### Where:
- The application is accessed via a standard web browser on desktop or mobile devices.
- The user interface is hosted on a web URL (or local server during development).

### Where NOT:
- This is *not* a native mobile application downloadable from the Apple App Store or Google Play Store.
- This is *not* an application integrated directly into a console dashboard (like the Xbox or PlayStation interface).

---

## Actions 

### Why:
- To solve the specific problem of struggling to find compatible teammates quickly and efficiently.
- To filter potential teammates based on specific criteria like game ownership and platform availability.

### Why NOT:
- This is *not* intended to be a general social media platform for status updates or photo sharing.
- This is *not* a marketplace for buying or trading video games.