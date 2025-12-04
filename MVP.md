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