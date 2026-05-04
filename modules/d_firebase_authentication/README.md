# d_firebase_authentication

A module containing Firebase authentication data management functionality.

## Structure

```
lib/
├── d_firebase_authentication_module.dart
├── dependency_injection/
├── data/
│   ├── auth/
│   │   ├── data_source/
│   │   │   └── resend_email_time_data_source.dart
│   │   ├── mapper/
│   │   └── service/
│   │       ├── auth_service_impl.dart
│   │       └── token_storage_service_impl.dart
│   └── interceptors/
└── domain/
    └── auth/
        ├── model/
        ├── service/
        │   ├── auth_service.dart
        │   └── token_storage_service.dart
        └── use_case/
            ├── delete_user_use_case.dart
            ├── login_by_email_use_case.dart
            ├── logout_use_case.dart
            ├── register_by_email_use_case.dart
            ├── send_reset_password_email_use_case.dart
            ├── send_verification_email_use_case.dart
            ├── sign_in_with_apple_use_case.dart
            └── sign_in_with_google_use_case.dart
```

## Usage

Add dependency in `pubspec.yaml`:
```yaml
dependencies:
  d_firebase_authentication:
    path: ../d_firebase_authentication
```
