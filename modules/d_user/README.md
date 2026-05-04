# d_user

A module containing user data management functionality.

## Structure

```
lib/
├── d_user_module.dart
├── dependency_injection/
├── data/
│   ├── data_source/
│   │   └── firestore_user_data_source.dart
│   ├── model/
│   └── service/
│       └── user_service_impl.dart
└── domain/
    ├── model/
    └── service/
        └── user_service.dart
```

## Usage

Add dependency in `pubspec.yaml`:
```yaml
dependencies:
  d_user:
    path: ../d_user
```
