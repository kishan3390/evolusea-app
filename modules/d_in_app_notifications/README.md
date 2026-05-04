# d_in_app_notifications

A module containing in-app notifications data management functionality.

## Structure

```
lib/
├── d_in_app_notifications.dart
├── dependency_injection/
├── data/
│   ├── data_source/
│   │   └── firestore_in_app_notifications_data_source.dart
│   ├── model/
│   └── service/
│       └── in_app_notifications_service_impl.dart
└── domain/
    ├── model/
    └── service/
        └── in_app_notifications_service.dart
```

## Usage

Add dependency in `pubspec.yaml`:
```yaml
dependencies:
  d_in_app_notifications:
    path: ../d_in_app_notifications
```
