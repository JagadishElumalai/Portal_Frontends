# Maintenance Portal

A Flutter mobile application for Maintenance Engineers to access and view plant maintenance activities.

## Features

- **Login System**: Employee ID + Password authentication
- **Plant Profile**: Display assigned plant details after login
- **Dashboard**: Two main tiles for quick access
  - Notifications (with priority & history – open/closed)
  - Work Orders (assigned orders with details & history)
- **Detail Pages**: Comprehensive views for each Notification and Work Order
- **Modern UI**: Card-based design inspired by Microsoft Office 365 + SAP Fiori

## Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone or download this project
2. Navigate to the project directory
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

### Demo Mode

The app includes demo mode functionality for testing:
- Use any Employee ID and password to sign in
- Demo data is provided for plants, notifications, and work orders
- All authentication is handled locally for development purposes

### Build for Production

```bash
# Android APK
flutter build apk --release

# iOS (requires macOS and Xcode)
flutter build ios --release
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── router/
│   └── app_router.dart      # Navigation configuration
├── theme/
│   └── app_theme.dart       # Office 365/SAP Fiori inspired theme
├── models/
│   ├── user.dart           # User data model
│   ├── plant.dart          # Plant data model
│   ├── notification.dart   # Notification data model
│   └── work_order.dart     # Work Order data model
├── services/
│   ├── auth_service.dart   # Authentication logic
│   └── data_service.dart   # API data fetching
└── screens/
    ├── login_screen.dart              # Login page
    ├── dashboard_screen.dart          # Main dashboard
    ├── plant_profile_screen.dart      # Plant details
    ├── notifications_screen.dart      # Notifications list
    ├── work_orders_screen.dart        # Work orders list
    ├── notification_detail_screen.dart # Notification details
    └── work_order_detail_screen.dart  # Work order details
```

## Key Dependencies

- **go_router**: Navigation and routing
- **provider**: State management
- **http**: API communication
- **shared_preferences**: Local data storage
- **intl**: Date/time formatting
- **flutter_svg**: SVG asset support

## Development Notes

- The app uses a modular architecture with clear separation of concerns
- Authentication state is managed through SharedPreferences
- Demo data is provided when API endpoints are not available
- The theme follows Microsoft Office 365 and SAP Fiori design principles
- All screens are responsive and follow Material Design 3 guidelines

## API Integration

To connect to a real backend API:

1. Update the `_baseUrl` in `lib/services/auth_service.dart` and `lib/services/data_service.dart`
2. Implement proper error handling for network requests
3. Update the demo data logic to handle real API responses
4. Add proper token refresh and session management

## Testing

Run tests with:
```bash
flutter test
```

Check code quality:
```bash
flutter analyze
```
