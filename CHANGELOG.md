# Changelog

All notable changes to **TollMate** are documented in this file.

## [v1.0.0] - 2026-12-31

### Added
- **Foundation (`538c1b0`)**: Set up TollMate preserving the existing `common-template` structure (`Source-Code/lib/`).
- **Design System (`ec8f45f`)**: Added `AppColors` (navy blue & white palette), `AppTypography`, Material 3 light/dark `AppTheme`, and reusable widgets (`TollCard`, `TollGradientCard`, `TollIconBadge`, `TollStatTile`, `TollSectionHeader`).
- **Splash & Onboarding (`c6987e9`)**: Added geometric `TollLogo` vector badge, animated `SplashScreen`, and 3-slide `OnboardingScreen`.
- **5-Tab Navigation (`caf8140`)**: Added `NavigationBar` with **Home**, **Trips**, **Transactions**, **Analytics**, and **Profile** tabs and updated widget test.
- **Authentication (`4b24625`)**: Added `AuthService`, `LoginScreen`, `RegisterScreen`, and `ForgotPasswordScreen` with validation and password visibility toggles.
- **User Profile (`d1b0a36`)**: Added profile photo avatar/accent, personal info, `EditProfileScreen`, `ChangePasswordScreen`, and logout confirmation.
- **Vehicle Management (`6cb8e42`)**: Added `Vehicle` model, multi-vehicle management (`VehiclesScreen`), and add/edit form (`VehicleFormScreen`) with FASTag ID and issuer bank details.
- **FASTag Wallet (`0c4a923`)**: Added `WalletScreen` with balance hero card, quick recharge sheet, issuer/vehicle link, minimum balance slider, and low-balance warning banner.
- **Transactions (`53a2771`)**: Added `TollTransaction` model, search bar, filter chips, and `TransactionDetailScreen` receipt breakdown.
- **Trips (`40eaf81`)**: Added `Trip` model, `CreateTripScreen`, active/completed filters, toll expense totals, and trip completion action.
- **Dynamic Dashboard (`5b4a645`)**: Upgraded `DashboardScreen` with wallet hero card, KPI stat tiles, 5-month spend chart, active trips, and recent transactions.
- **Notifications & Alerts (`f2ff954`)**: Added `NotificationService` and `NotificationsScreen` for configurable low/critical balance alerts and preferences.
- **Duplicate Detection (`602c835`)**: Added `DuplicateDetectorService` and `DuplicateReviewScreen` comparing reference ID, vehicle, amount, plaza, and time with review actions.
- **Suspicious Verification (`25cf525`)**: Added `SuspiciousDetectorService` and `SuspiciousAlertsScreen` with **Normal**, **Needs Review**, and **Disputed** statuses.
- **Disputes (`8e2ab95`)**: Added `Dispute` model, `CreateDisputeScreen` with evidence attachments, and `DisputesScreen` with status tracker.
- **Interactive Analytics (`b610ef2`)**: Upgraded `AnalyticsScreen` with Weekly/Monthly/Yearly selectors and vehicle, route, and toll plaza breakdowns.
- **Saved Routes (`7cafef9`)**: Added `SavedRoute` model and `SavedRoutesScreen` with route history and alternate route toll comparison.
- **Import & Export (`6c67a1a`)**: Added `ReportService` and `ImportExportScreen` for validated CSV import with duplicate check and CSV/PDF-ready report export.
- **Notification Centre (`312f7be`)**: Added unified `NotificationCentreScreen` for balance, duplicate, suspicious, trip, and dispute alerts.
- **Security Hardening (`bd3604a`)**: Added `InputValidators`, `PrivacyUtils`, user-scoped `SecureStorageService`, and `AuthGuard`.
- **Settings (`41b0609`)**: Added `SettingsScreen` for theme, language, currency, notifications, privacy, and account management.
- **Help Centre (`34068bf`)**: Added `HelpCentreScreen` with FAQs, FASTag guides, troubleshooting, dispute guide, and support form.
- **UI Polish (`0f0c7e1`)**: Added `TollAnimatedEntry`, `TollResponsiveBody`, `AnimatedSwitcher`, and cross-platform page transitions.

### Fixed
- **Theme Compatibility (`ebd1113`)**: Replaced `CupertinoPageTransitionsBuilder` with `ZoomPageTransitionsBuilder` for `package:material_ui` compatibility.

### Verification
- `flutter pub get`: PASS
- `flutter analyze --no-pub`: PASS (`No issues found!`)
- `flutter test --no-pub`: PASS (`All tests passed!`)
