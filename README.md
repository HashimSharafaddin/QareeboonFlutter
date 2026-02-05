# Qareeboon

**Qareeboon** is a mobile application for tracking and managing Hajj and Umrah groups during pilgrimage. It helps group leaders and members stay coordinated, view real-time locations on a map, manage rituals, and communicate within the group.

- **Mobile app (this repo):** Flutter client.
- **Backend:** Java Spring Boot REST API — [HajjTrackingSpringBoot](https://github.com/HashimSharafaddin/HajjTrackingSpringBoot).

---

## Project Goal

- **Simplify group management** during Hajj and Umrah inside and around the Holy Mosque.
- **Track group members in real time** on a map and ensure they stay within defined virtual boundaries (geofences).
- **Organize rituals** (Hajj steps) and **gathering points** so the group can move together in a structured way.
- **Enable in-app messaging** between group members and leaders.

---

## Functions & Features

### Authentication & Account
- **Register** and **Login** (email or mobile, password).
- **Profile** screen with account info.
- **Logout**.
- **Multi-language**: Arabic (AR) and English (EN) with in-app language switching.

### Groups
- **Create group**: Add a new Hajj or Umrah group with name and ritual type.
- **Join group**: Scan a QR code to join an existing group.
- **Group info**: View group details, members, and ritual type.
- **Leave group** or **Delete group** (for group owners).

### Map & Tracking
- **Interactive map** (Google Maps) with group members’ locations.
- **Geofence**: Define a radius (in meters); members inside/outside are indicated (e.g. “Outside Geofence”). When a member goes outside the geofence, the app **alerts that member and other group members**.
- **My Location**: Center map on current position.
- **Gathering points**: Add named points (with floor/layer and description) for the group to head to; confirm when members have gathered.

### Ritual Management
- **Manage Rituals**: View and update current and next Hajj step (e.g. Ihram, Tawaf, Sa'i, Mina, Arafat, Muzdalifah, Jamarat, etc.).
- **Ritual types**: Hajj and Umrah.

### Messaging
- **Send message**: Choose a group member, set title and content, send.
- **Inbox / Sent**: View received and sent messages.

### Other
- **Onboarding**: Introductory screens explaining enhancing Hajj/Umrah experience, ritual management, and real-time tracking.
- **Push notifications** (Firebase Cloud Messaging). Configure Firebase in the project for FCM.
- **Portrait-only** orientation.
- **RTL support**: Layout and text direction follow the selected language (Arabic = RTL, English = LTR).

---

## Workflow

1. **First launch** → Splash → **Onboarding** (if first time) → **Login** or **Register**.
2. After login → **Map** (main screen) with optional **Profile**, **Add/Join Group**, **Group Info**.
3. **Create or join a group** → Group appears on map; members’ locations update in real time.
4. **Set geofence** (radius) and **add gathering points** → Group follows defined areas and meeting points.
5. **Manage rituals** → Update current/next Hajj step for the group.
6. **Messaging** → Send and read messages to/from group members.
7. **Profile** → View account info, change language, logout.

---

## Screenshots

App screenshots (resized for GitHub). Each image shows a different screen or feature of Qareeboon.

| Screenshot | Description                                                                                       |
|------------|---------------------------------------------------------------------------------------------------|
| ![Splash](screenshots/1.png) | **Splash screen** — App launch with Qareeboon logo (Kaaba in location pin).                       |
| ![Onboarding 1](screenshots/4.png) | **Onboarding (1/3)** — Real-time tracking: track group members and virtual boundaries.            |
| ![Onboarding 2](screenshots/3.png) | **Onboarding (2/3)** — Manage rituals easily: Hajj steps diagram and group organization.          |
| ![Onboarding 3](screenshots/2.png) | **Onboarding (3/3)** — Improving Hajj/Umrah experience: group management inside the Grand Mosque. |
| ![Login](screenshots/5.png) | **Login** — Sign in with email or mobile and password.                                            |
| ![Register](screenshots/6.png) | **Register** — Create account (name, age, email, mobile, password).                               |
| ![Language picker](screenshots/7.png) | **Language picker** — Change Language dialog (Arabic / English) on register screen.               |
| ![Location permission](screenshots/8.png) | **Location permission** — Dialog requesting location access on the map.                           |
| ![Map FAB Add/Join](screenshots/9.png) | **Map** — FAB menu: Add Group and Join Group options.                                             |
| ![Add group](screenshots/10.png) | **Add group** — Create group: type (Hajj/Umrah), group name, geographic range (meters).           |
| ![Group QR code](screenshots/11.png) | **Group info** — Group details with “Group Code” QR code dialog for others to join.               |
| ![Map FAB menu](screenshots/12.png) | **Map** — FAB menu: Gathering Point, Manage Rituals, Group Information, Delete Group.             |
| ![Manage rituals dialog](screenshots/13.png) | **Manage rituals** — Dialog: current ritual (Ihram), next (Proceed to Makkah), move to next.      |
| ![Add gathering point](screenshots/14.png) | **Add gathering point** — Dialog: point name, description, time, Save.                            |
| ![Gathering point info](screenshots/15.png) | **Gathering point info** — View gathering point details and “Confirm Members' Gathering”.         |
| ![Member info on map](screenshots/16.png) | **Map** — Member info card (e.g. Eyad Jameel: battery, mobile, age, last seen, location).         |
| ![Map with geofence](screenshots/17.png) | **Map** — Main map: Kaaba area, geofence circle, member pins, profile and messages icons.         |
| ![Map FAB member](screenshots/18.png) | **Map** — FAB menu (member view): Group Information, Current Ritual, Leave Group, Select Floor.   |
| ![Select floor](screenshots/19.png) | **Select floor** — Dialog to set “My Location” floor/description and save.                        |
| ![Current ritual list](screenshots/20.png) | **Current ritual** — Dialog listing 12 Hajj steps (e.g. Ihram, Tawaf, Sa'i, Mina, Arafat, etc.).  |
| ![Leave group](screenshots/21.png) | **Leave group** — Confirmation dialog: “Leaving the Group” — Confirm? Cancel / OK.                |
| ![Member card](screenshots/22.png) | **Map** — Member info card (e.g. name, battery, last seen, location on map).                      |
| ![Group info screen](screenshots/24.png) | **Group info** — Group details (name, range, type, current ritual) and members list.              |
| ![Messaging sent](screenshots/25.png) | **Messaging** — Sent tab: list of sent messages.                                                  |
| ![Send message](screenshots/26.png) | **Send message** — Compose message: select member, title, message text, Send.                     |
| ![Messaging inbox](screenshots/27.png) | **Messaging** — Inbox tab: list of received messages.                                             |
| ![Message details](screenshots/28.png) | **Message details** — Dialog: From, subject, and full message text.                               |
| ![Profile](screenshots/29.png) | **Profile** — Account details (first name, last name, mobile, email, age) and Logout.             |

---

## Used Tech

### Mobile App (this repo)
- **Flutter** (Dart, SDK ≥3.4.4)
- **GetX** – state management & routing
- **Dio** – HTTP client for API calls
- **easy_localization** – AR/EN localization
- **google_maps_flutter** – map and markers
- **geolocator** & **geocoding** – location and address
- **flutter_expandable_fab** – expandable FAB menu on map
- **mobile_scanner** – QR code scanning
- **flutter_local_notifications** – local notifications
- **shared_preferences** – local settings
- **Cairo** font family for Arabic

### Backend (separate repo)
- **Java Spring Boot** – REST API, business logic, and data persistence. Repository: [HajjTrackingSpringBoot](https://github.com/HashimSharafaddin/HajjTrackingSpringBoot).

### Services
- **Google Maps** – maps and geolocation

---

## Deploy Steps

### Prerequisites
- Flutter SDK (≥3.4.4)
- Android Studio / Xcode for building mobile apps
- Backend (Spring Boot) running and reachable
- Google Maps API key(s) for Android and iOS

### 1. Clone and dependencies
```bash
git clone <repository-url>
cd hajj_tracking_app
flutter pub get
```

### 2. Configuration
- Set **base URL** for the Spring Boot backend in `lib/config/constants.dart` (`Constants.serverURL`). Ensure it points to your running [backend](https://github.com/HashimSharafaddin/HajjTrackingSpringBoot).
- Add **Google Maps API keys** in:
  - **Android**: `android/app/src/main/AndroidManifest.xml`
  - **iOS**: `ios/Runner/AppDelegate.swift` and/or `Info.plist`

### 3. Build
**Android (release):**
```bash
flutter build apk
# or for App Bundle (Play Store):
flutter build appbundle
```

**iOS (release):**
```bash
flutter build ios
```
Then open `ios/Runner.xcworkspace` in Xcode, set signing team and scheme, and archive for distribution.

### 4. Run in debug
```bash
flutter run
```

### 5. Backend
- Deploy the **Java Spring Boot** backend to your server (e.g. JAR on a VM, or containerized).
- Ensure the app’s base URL points to this deployed backend and that CORS/network policies allow the app to call the API.

---

## Backend Repository

The REST API and server logic for Qareeboon are in a separate repository:

- **[HajjTrackingSpringBoot](https://github.com/HashimSharafaddin/HajjTrackingSpringBoot)** — Java Spring Boot backend (auth, groups, locations, messaging, etc.).

Configure the app's **base URL** in `lib/config/constants.dart` (`Constants.serverURL`) to point to your deployed backend.

---

## Project Structure (high level)

| Area | Description |
|------|-------------|
| `lib/config/` | App routes, theme, constants, dimensions, localization. |
| `lib/core/` | Shared UI (buttons, dialogs), API client (Dio), request/response handling. |
| `lib/features/auth/` | Login, register, profile (data, domain, presentation). |
| `lib/features/groups/` | Create/join group, group info, messaging (data, domain, presentation). |
| `lib/features/map/` | Map screen, markers, geofence, gathering points, ritual steps (data, domain, presentation). |
| `lib/features/onboarding/` | Onboarding screens. |
| `lib/features/splash/` | Splash screen. |
| `lib/utils/` | Helpers, notifications, shared preferences. |
| `assets/translations/` | Arabic (`ar.json`) and English (`en.json`) strings. |

---

## Summary

| Item        | Description                                              |
|------------|----------------------------------------------------------|
| **App name** | Qareeboon                                                |
| **Purpose**  | Track and manage Hajj/Umrah groups, map, rituals, messaging |
| **Client**   | Flutter (this repo)                                      |
| **Backend**  | Java Spring Boot — [HajjTrackingSpringBoot](https://github.com/HashimSharafaddin/HajjTrackingSpringBoot) |
| **Languages**| Arabic, English                                          |
