# d_firebase_notifications

A module containing Firebase push notifications data management functionality.

## Structure

```
lib/
├── d_firebase_notifications.dart
├── dependency_injection/
├── data/
│   ├── data_source/
│   │   ├── firebase_cloud_messaging_data_source.dart
│   │   ├── local_notifications_data_source.dart
│   │   ├── push_notifications_api_data_source.dart
│   │   └── push_notifications_dispatcher.dart
│   ├── model/
│   └── service/
│       └── push_notifications_service_impl.dart
└── domain/
    ├── model/
    └── service/
        └── push_notifications_service.dart
```

## Usage

Add dependency in `pubspec.yaml`:
```yaml
dependencies:
  d_firebase_notifications:
    path: ../d_firebase_notifications
```
