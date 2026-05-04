# f_authentication

A module containing authentication functionality.

## Structure

```
lib/
├── f_authentication_module.dart
├── dependency_injection/
├── presentation/
│   ├── page/
│   │   ├── change_password/
│   │   ├── verify_email/
│   │   ├── delete_account/
│   │   ├── landing/
│   │   ├── login/
│   │   ├── personal_data_onboarding/
│   │   └── register/
│   └── widgets/
├── routing/
│   ├── guards/
│   │   └── verify_email_guard.dart
│   └── routes.dart
├── l10n/
└── generated/
```

## Usage

Add dependency in `pubspec.yaml`:
```yaml
dependencies:
  f_authentication:
    path: ../f_authentication
```
