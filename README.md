# Flutter Firebase Auth App – Riverpod (MVVM)

## Features

- **Email & Password Authentication** using Firebase  
- **Login / Logout** functionality  
- **Validation**: empty fields, invalid email, short password  
- **Firebase Error Handling**: user-not-found, wrong-password, network issues, etc.  
- **Floating Dialog** shows errors in the middle of the screen 
- **Riverpod** state management  
- **MVVM architecture**: clean separation of UI, ViewModel, and Services  
- **Reusable UI components**: `PrimaryButton`, `CustomTextField` , etc  
- **Minimal UI** for clarity and maintainability  


## Setup & Run

1. Install dependencies:

```bash
flutter pub get


Configure Firebase:

flutterfire configure
choose Android

choose current Firebase project

make sure google-services.json android/app/ is exist

Run app on device/emulator:


flutter run


Build debug APK:

flutter build apk --debug



##Notes / Decisions
MVVM chosen for clear separation of UI & business logic.

Riverpod provides reactive and testable auth state.

Floating Dialog provides instant error feedback in middle of screen.

Validation occurs before calling Firebase for better UX.

Firebase exceptions are mapped to user-friendly messages.

Loading state handled on PrimaryButton to prevent multiple clicks.

Reusable components keep code clean and maintainable.


Recommended Flow
User opens app → AuthGate checks auth state.

First → LoginView.

User enters credentials → validation occurs → errors appear in floating dialog.

Firebase errors (wrong password, network, etc.) also appear in dialog.

If login succeeds → navigates to HomeView.

Logout available from Home screen.