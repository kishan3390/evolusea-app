# d_firebase_analytics

A module containing Firebase Analytics data management functionality.

## Structure

```
lib/
├── d_firebase_analytics.dart
├── dependency_injection/
├── data/
│   ├── data_sink/
│   └── service/
│       └── analytics_service_impl.dart
├── domain/
│   ├── model/
│   └── service/
│       └── analytics_service.dart
└── routing/
    └── observers/
        └── router_analytics_observer.dart
```

## Usage

Add dependency in `pubspec.yaml`:
```yaml
dependencies:
  d_firebase_analytics:
    path: ../d_firebase_analytics
```
