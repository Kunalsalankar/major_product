# Firebase Authentication App with BLoC

A complete Flutter application with Firebase authentication, user/admin dashboards, and BLoC state management.

## Features

- 🔐 Firebase Authentication (Email/Password)
- 👤 User and Admin dashboards
- 🎨 Beautiful UI with Google Fonts
- 📱 Responsive design
- 🔄 BLoC state management
- 👥 User management (Admin only)
- 📊 Profile management
- 🚀 Modern Flutter architecture

## Project Structure

```
lib/
├── bloc/
│   └── auth/
│       ├── auth_bloc.dart
│       ├── auth_event.dart
│       └── auth_state.dart
├── models/
│   └── user_model.dart
├── pages/
│   ├── auth/
│   │   ├── login_page.dart
│   │   └── signup_page.dart
│   └── home/
│       ├── home_page.dart
│       ├── user_dashboard.dart
│       ├── admin_dashboard.dart
│       └── profile_page.dart
├── services/
│   └── firebase_service.dart
├── firebase_options.dart
└── main.dart
```

## Setup Instructions

### 1. Firebase Setup

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project or use an existing one
3. Enable Authentication:
   - Go to Authentication > Sign-in method
   - Enable Email/Password authentication
4. Set up Firestore Database:
   - Go to Firestore Database
   - Create database in production mode
5. Download configuration files:
   - For Android: Download `google-services.json` and place it in `android/app/`
   - For iOS: Download `GoogleService-Info.plist` and place it in `ios/Runner/`

### 2. Update Firebase Configuration

1. Open `lib/firebase_options.dart`
2. Replace the placeholder values with your actual Firebase configuration:

```dart
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'your-actual-android-api-key',
  appId: 'your-actual-android-app-id',
  messagingSenderId: 'your-actual-messaging-sender-id',
  projectId: 'your-actual-project-id',
  storageBucket: 'your-actual-storage-bucket',
);
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run the App

```bash
flutter run
```

## User Roles

### User Role
- View personal dashboard
- Access profile settings
- Basic app functionality

### Admin Role
- All user features
- View all users
- Admin-specific dashboard
- User management capabilities

## Authentication Flow

1. **Login Page**: Users can sign in with email/password
2. **Signup Page**: New users can create accounts with role selection
3. **Home Page**: Redirects to appropriate dashboard based on user role
4. **Profile Page**: Users can view and manage their profile information

## BLoC State Management

The app uses BLoC pattern for state management:

- **AuthBloc**: Manages authentication state
- **AuthEvent**: Defines authentication events (login, signup, logout)
- **AuthState**: Represents different authentication states

## Dependencies

- `firebase_core`: Firebase core functionality
- `firebase_auth`: Firebase authentication
- `cloud_firestore`: Firestore database
- `flutter_bloc`: BLoC state management
- `equatable`: Value equality
- `google_fonts`: Custom fonts
- `flutter_svg`: SVG support

## Screenshots

The app includes:
- Modern login/signup screens with gradient backgrounds
- User dashboard with statistics and quick actions
- Admin dashboard with user management
- Profile page with user information
- Responsive navigation

## Getting Started

1. Clone the repository
2. Set up Firebase project
3. Update Firebase configuration
4. Install dependencies
5. Run the app

## Notes

- Make sure to configure Firebase properly before running the app
- The app uses Firestore for user data storage
- Admin users can view all users in the system
- All UI components are responsive and follow Material Design principles

## Troubleshooting

- If you get Firebase errors, make sure your configuration is correct
- Ensure you have the latest Flutter SDK
- Check that all dependencies are properly installed
- Verify Firebase project settings match your configuration