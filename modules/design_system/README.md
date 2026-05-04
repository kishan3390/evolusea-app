# design_system

A module containing all design system components to be reused by all modules.

## Structure

```
lib/
├── design_system_module.dart
├── dependency_injection/
├── presentation/
│   ├── theme_provider/
│   └── widgets/
│       ├── components/
│       ├── pagination/
│       ├── webview/
│       ├── formz_text_field.dart
│       ├── landing_page_image_box.dart
│       └── password_validation_rules.dart
├── style/
│   ├── app_colors.dart
│   ├── app_typography.dart
│   ├── design_system.dart
│   ├── number_formats.dart
│   ├── spacing.dart
│   └── themes.dart
├── utils/
├── l10n/
└── generated/
```

## Usage

Add dependency in `pubspec.yaml`:
```yaml
dependencies:
  design_system:
    path: ../design_system
```
