# Troubleshooting Guide

## Common Issues and Solutions

### 1. Firebase Configuration Issues

**Error**: `FirebaseException: [core/no-app] No Firebase App '[DEFAULT]' has been created`

**Solution**: 
- Make sure `google-services.json` is in `android/app/` directory
- Verify Firebase project is properly configured
- Run `flutter clean` and `flutter pub get`

### 2. Authentication Issues

**Error**: `FirebaseAuthException: The email address is badly formatted`

**Solution**:
- Check email validation in login/signup forms
- Ensure proper email format (user@example.com)

### 3. Firestore Permission Issues

**Error**: `FirebaseException: Missing or insufficient permissions`

**Solution**:
- Set up Firestore security rules in Firebase Console
- Enable Authentication in Firebase Console
- Check user permissions

### 4. Build Issues

**Error**: `Gradle build failed`

**Solution**:
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

### 5. Dependencies Issues

**Error**: `Could not resolve dependencies`

**Solution**:
```bash
flutter pub cache repair
flutter pub get
```

## Step-by-Step Setup

### 1. Firebase Console Setup
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select project: `rafe-3a961`
3. Enable Authentication:
   - Go to Authentication > Sign-in method
   - Enable Email/Password
4. Set up Firestore:
   - Go to Firestore Database
   - Create database in production mode
   - Set security rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
      allow read: if request.auth != null && 
        get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
  }
}
```

### 2. Run the App
```bash
# Option 1: Use the batch file (Windows)
run_app.bat

# Option 2: Manual commands
flutter pub get
flutter run
```

### 3. Test the App
1. Create a new account (signup)
2. Login with the account
3. Check if you see the appropriate dashboard (User/Admin)
4. Test profile page
5. Test logout functionality

## Debug Mode

To run in debug mode with verbose logging:
```bash
flutter run --verbose
```

## Clean Build

If you encounter persistent issues:
```bash
flutter clean
flutter pub get
flutter run
```

## Platform-Specific Issues

### Android
- Ensure `google-services.json` is in `android/app/`
- Check Android SDK version compatibility
- Verify package name matches Firebase configuration

### iOS
- Add `GoogleService-Info.plist` to `ios/Runner/`
- Update `ios/Runner/Info.plist` if needed
- Check iOS deployment target

## Contact Support

If you continue to have issues:
1. Check Flutter doctor: `flutter doctor`
2. Verify Firebase project settings
3. Check device/emulator compatibility
4. Review console logs for specific error messages
