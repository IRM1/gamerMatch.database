# GamerMatch

GamerMatch is a Wright State student gaming app focused on helping players discover compatible teammates, match, and chat inside one product.

This repository is the project hub for the broader GamerMatch system. It contains the product overview, database design, UI/UX reference material, screenshots, and presentation assets. The running application code lives in the dedicated API and UI repositories.

## Team

MEW Industries:

- Muhammad
- Evan
- Wesley

## Current MVP

The current MVP is centered on a WSU-only player community and now includes:

- WSU-domain account creation and sign in
- gamer profiles with console and game preferences
- swipe-style player discovery
- mutual-match logic
- in-app direct messaging between matched users

## Repositories

- [GamerMatch API](https://github.com/IRM1/gamerMatch.api): Spring Boot backend for auth, discovery, matching, messaging, and profile flows
- [GamerMatch UI](https://github.com/IRM1/gameMatch-ui): Angular frontend with the auth experience, discovery deck, inbox, and profile editor

## What Is In This Repo

- [MVP definition](./MVP.md)
- [Database design and local setup](./DatabaseDesign/README.md)
- [UI/UX reference](./UIUX/README.md)
- [Final presentation](./MEW_Final.pdf)
- [`images/`](./images) for screenshots and presentation assets

## Local Stack Order

Run the system in this order:

1. Database from [`DatabaseDesign`](./DatabaseDesign)
2. Backend from `gamerMatch.api/demo`
3. Frontend from `gameMatch-ui/mew-ui`

Local URLs:

- UI: `http://127.0.0.1:4200`
- API: `http://127.0.0.1:8080/GamerMatch`

## Product Direction

GamerMatch is no longer just a CRUD classroom demo. The current application direction is a polished, student-focused social matching product where Wright State gamers can:

- present themselves through a player card
- discover other campus gamers through a deck-style flow
- unlock conversations through mutual interest
- maintain a safer, campus-only community using WSU email domains
