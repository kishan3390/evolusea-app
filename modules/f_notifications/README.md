# f_notifications

A module containing notifications management functionality.

## Structure

```
lib/
├── f_notifications_module.dart
├── dependency_injection/
├── presentation/
│   ├── page/
│   │   └── notifications_center/
│   └── push_notifications/
│       ├── push_notifications_handler_cubit.dart
│       └── push_notifications_handler_state.dart
├── routing/
│   └── routes.dart
├── l10n/
└── generated/
```

## Usage

Add dependency in `pubspec.yaml`:
```yaml
dependencies:
  f_notifications:
    path: ../f_notifications
```
