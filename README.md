# TollMate

> **Platform:** Android & Web (Flutter)  
> **Latest Release:** `v1.0.0`  
> **Status:** `Completed`

---

## Description

TollMate is a smart highway toll estimator and FASTag companion mobile application built with Flutter and Dart. It helps daily commuters, fleet owners, and road-trip travelers manage multiple vehicles, monitor FASTag wallet balances, track highway trips, review transactions, detect duplicate or suspicious toll deductions, and raise disputes—all inside a clean, offline-first Material 3 experience with navy blue and white theming and full light/dark mode support.

---

## Outcome

- **User Impact:** Simplifies FASTag wallet monitoring, trip toll estimation, duplicate/suspicious deduction detection, and dispute tracking in one unified app.
- **Functional Deliverable:** Complete Flutter prototype preserving the common-template architecture with 20+ screens, custom vector logo, animated splash, onboarding, authentication, 5-tab navigation, analytics, reports, help centre, and settings.
- **Quality & Reliability:** Verified with `flutter analyze --no-pub` (**0 issues**) and `flutter test --no-pub` (**All tests passed**).

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`material_ui`), custom Navy Blue/White `AppTheme` (light & dark), reusable widgets |
| **State Management** | StatefulWidget / `IndexedStack` navigation shell |
| **Local Persistence** | `shared_preferences` (user-scoped `SecureStorageService`) |
| **Security** | `AuthGuard`, salted credential hashing, strict `InputValidators`, `PrivacyUtils` masking |
| **Testing & Quality** | `flutter_test`, `flutter analyze` |
| **Version Control** | Git & GitHub |

---

## Key Features

- **Design System & Onboarding:** Navy blue & white Material 3 themes (light/dark), custom `TollLogo`, animated `SplashScreen`, and 3-slide `OnboardingScreen`.
- **Authentication & Security:** Login, Register, Forgot Password with validation & password visibility toggles, `AuthService`, `AuthGuard`, user-scoped `SecureStorageService`, input validators, and privacy masking.
- **5-Tab Navigation:** Seamless `IndexedStack` shell covering **Home**, **Trips**, **Transactions**, **Analytics**, and **Profile**.
- **Dynamic Dashboard:** Live FASTag wallet balance card, low-balance badge, monthly spend & primary vehicle KPIs, 5-month gradient bar chart, active trip card, and recent transactions.
- **Vehicles & FASTag Wallet:** Multi-vehicle registration, editing, deletion, primary badge, FASTag ID & issuer bank details, quick recharge sheet, and minimum balance threshold slider.
- **Trips & Saved Routes:** Trip creation with vehicle selection, active/completed status tracking, trip history, saved routes with alternate route toll comparison.
- **Transactions, Duplicates & Verification:** Searchable/filterable FASTag transactions, receipt detail screen, duplicate toll deduction detection with review actions, and suspicious deduction verification (`Normal`, `Needs Review`, `Disputed`).
- **Disputes & Reports:** Raise/track disputes with evidence attachments and status timeline; CSV import with validation/duplicate check; CSV & PDF-ready statement report export.
- **Notifications, Settings & Help Centre:** Configurable low/critical balance alerts, unified Notification Centre, Settings (theme, language, currency, privacy, account management), and Help Centre with FAQs, guides, troubleshooting, and support form.

---

## Project Structure

```text
.
├── Source-Code/
│   ├── lib/
│   │   ├── core/        # Input validators & privacy masking utilities
│   │   ├── models/      # Vehicle, Trip, TollTransaction, Dispute, SavedRoute
│   │   ├── screens/     # All 19+ TollMate screens
│   │   ├── services/    # Auth, Notifications, Duplicate/Suspicious Detectors, Reports, Secure Storage
│   │   ├── theme/       # AppColors, AppTypography, AppTheme (light & dark)
│   │   └── widgets/     # Reusable cards, badges, stat tiles, logo, AuthGuard, animations
│   ├── test/            # Widget tests verifying 5-tab navigation
│   └── pubspec.yaml
├── apk/                 # Compiled release APK / AAB output directory
├── assets/              # App assets & screenshots
├── .agents/             # Repository workflow skills
├── setup/               # Setup scripts & documentation
├── CHANGELOG.md         # Release notes & commit progression
└── README.md            # Project overview
```

---

## Getting Started

```bash
cd Source-Code
flutter pub get
flutter run
```

### Build Release APK
```bash
cd Source-Code
flutter build apk --release
```

---

## Testing & Verification

| Check | Command | Result |
|---|---|---|
| Dependencies | `flutter pub get` | PASS |
| Static Analysis | `flutter analyze --no-pub` | PASS — `No issues found! (ran in 4.6s)` |
| Widget Tests | `flutter test --no-pub` | PASS — `All tests passed!` |

---

## Changelog

View the full release notes and commit progression in [CHANGELOG.md](CHANGELOG.md).
