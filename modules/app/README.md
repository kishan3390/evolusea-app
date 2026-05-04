# DOR Starter

[![Mobile Data Coverage Badge](https://github.com/DroidsOnRoids/flutter_starter/wiki/coverage.svg)](https://github.com/DroidsOnRoids/flutter_starter/wiki/coverage.svg)

## Getting Started 🚀

This project contains 3 flavors:

- Production
- Staging
- Dev

To run the desired flavor either use the launch configuration in VSCode/Android Studio or use the following commands:

```sh
# Production
$ flutter run --flavor production --target lib/main.dart --dart-define=ENVIRONMENT=production

# Staging
$ flutter run --flavor staging --target lib/main.dart --dart-define=ENVIRONMENT=staging

# Dev
$ flutter run --flavor dev --target lib/main.dart  --dart-define=ENVIRONMENT=dev
```

---

## Generating files

Some packages used in the project require the developer to generate files. To do that, run this command in the project workspace:

```sh
flutter pub run build_runner build --delete-conflicting-outputs
```

To generate l10n files, run:

```sh
flutter pub global run intl_utils:generate
```

## Working with Translations 🌐

This project relies on [flutter_localizations][flutter_localizations_link] and follows the [official internationalization guide for Flutter][internationalization_link].

### Adding Strings

1. To add a new localizable string, open the `app_en.arb` file at `lib/l10n/arb/app_en.arb`.

```arb
{
    "@@locale": "en",
    "counterAppBarTitle": "Counter",
    "@counterAppBarTitle": {
        "description": "Text shown in the AppBar of the Counter Page"
    }
}
```

2. Then add a new key/value and description

```arb
{
    "@@locale": "en",
    "counterAppBarTitle": "Counter",
    "@counterAppBarTitle": {
        "description": "Text shown in the AppBar of the Counter Page"
    },
    "helloWorld": "Hello World",
    "@helloWorld": {
        "description": "Hello World Text"
    }
}
```

3. Use the new string

```dart
@override
Widget build(BuildContext context) {
  return Text(Strings.of(context).helloWorld);
}
```

### Adding Supported Locales

Update the `CFBundleLocalizations` array in the `Info.plist` at `ios/Runner/Info.plist` to include the new locale.

```xml
    ...

    <key>CFBundleLocalizations</key>
	<array>
		<string>en</string>
		<string>es</string>
	</array>

    ...
```

### Adding Translations

1. For each supported locale, add a new ARB file in `lib/l10n/arb`.

```
├── l10n
│   ├── arb
│   │   ├── app_en.arb
│   │   └── app_es.arb
```

2. Add the translated strings to each `.arb` file:

`app_en.arb`

```arb
{
    "@@locale": "en",
    "counter_app_bar_title": "Counter",
    "@counter_app_bar_title": {
        "description": "Text shown in the AppBar of the Counter Page"
    }
}
```

`app_es.arb`

```arb
{
    "@@locale": "es",
    "counter_app_bar_title": "Contador",
    "@counter_app_bar_title": {
        "description": "Texto mostrado en la AppBar de la página del contador"
    }
}
```

[flutter_localizations_link]: https://api.flutter.dev/flutter/flutter_localizations/flutter_localizations-library.html
[internationalization_link]: https://flutter.dev/docs/development/accessibility-and-localization/internationalization
