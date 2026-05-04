# f_forced_update

A module containing forced update and maintenance mode functionality.

## Structure

```
lib/
├── f_forced_update_module.dart
├── dependency_injection/
├── data/
│   └── model/
├── domain/
│   ├── model/
│   └── use_case/
├── presentation/
│   └── page/
│       ├── forced_update/
│       └── maintenance_mode/
├── routing/
│   ├── guards/
│   │   ├── forced_update_guard.dart
│   │   └── maintenance_mode_guard.dart
│   └── routes.dart
├── l10n/
└── generated/
```

## Usage

Add dependency in `pubspec.yaml`:
```yaml
dependencies:
  f_forced_update:
    path: ../f_forced_update
```
