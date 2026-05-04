# Core Module

A module containing all core components to be reused by all modules in the application.

## Structure

```
lib/
├── core_module.dart
├── dependency_injection/
├── domain/
│   └── ...
├── data/
│   └── ...
├── presentation/
│   └── ...
├── routing/
│   ├── guards/
│   └── observers/
├── utils/            
│   └── ...
├── l10n/
└── generated/
```

## Usage

To use the Core module in other modules:

Add dependency in `pubspec.yaml`:
```yaml
dependencies:
  core:
    path: ../core
```
