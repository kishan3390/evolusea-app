import 'package:flutter/widgets.dart';
import 'package:intl/message_lookup_by_library.dart';
import 'package:intl/src/intl_helpers.dart';

class ModularLocalizationsDelegate extends LocalizationsDelegate<ModularLocalizations> {
  final List<Locale> supportedLocales;
  final ModularLocalizations modularLocalizations;

  ModularLocalizationsDelegate({
    required this.supportedLocales,
    required List<LocalizationsDelegate<dynamic>> l10nLocalizationsDelegates,
  }) : modularLocalizations = ModularLocalizations(l10nLocalizationsDelegates: l10nLocalizationsDelegates);

  List<LocalizationsDelegate<dynamic>> get delegates => <LocalizationsDelegate<dynamic>>[
    this,
    ...modularLocalizations._l10nLocalizationsDelegates,
  ];

  @override
  bool isSupported(Locale locale) {
    for (final Locale supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }

  @override
  Future<ModularLocalizations> load(Locale locale) async {
    await modularLocalizations.load(locale);
    return modularLocalizations;
  }

  @override
  bool shouldReload(LocalizationsDelegate<ModularLocalizations> old) => false;
}

class ModularLocalizations {
  final List<LocalizationsDelegate<dynamic>> _l10nLocalizationsDelegates;

  final Map<Type, dynamic> _l10nStringsInstances = <Type, dynamic>{};

  ModularLocalizations({required List<LocalizationsDelegate<dynamic>> l10nLocalizationsDelegates})
    : _l10nLocalizationsDelegates = l10nLocalizationsDelegates;

  Future<void> load(Locale locale) async {
    final CompositeMessageLookup modularMessageLookup = CompositeMessageLookup();
    final Map<String, dynamic> combinedMessages = <String, dynamic>{};
    for (final LocalizationsDelegate<dynamic> delegate in _l10nLocalizationsDelegates) {
      _l10nStringsInstances[delegate.type] = await delegate.load(locale);
      final CompositeMessageLookup compositeMessageLookup = messageLookup as CompositeMessageLookup;
      final Map<String, dynamic> messagesMapping =
          compositeMessageLookup.availableMessages[locale.languageCode]!.messages;
      combinedMessages.addAll(messagesMapping);
      messageLookup = UninitializedLocaleData<dynamic>(
        'This UninitializedLocaleData is only here in order to cheat INTL into allowing us to load multiple localizations delegates for the same locale.',
        Object(),
      );
    }
    modularMessageLookup.availableMessages[locale.languageCode] = ModularMessageLookup(
      localeName: locale.languageCode,
      messages: combinedMessages,
    );
    messageLookup = modularMessageLookup;
  }

  T strings<T>() {
    final dynamic instance = _l10nStringsInstances[T];
    if (instance == null) {
      throw UnimplementedError('ModularLocalizations has no instance of $T');
    }
    return instance as T;
  }

  static ModularLocalizations of(BuildContext context) {
    final ModularLocalizations? instance = ModularLocalizations.maybeOf(context);
    assert(
      instance != null,
      'No instance of ModularLocalizations present in the widget tree. Did you add ModularLocalizationsDelegate in localizationsDelegates?',
    );
    return instance!;
  }

  static ModularLocalizations? maybeOf(BuildContext context) =>
      Localizations.of<ModularLocalizations>(context, ModularLocalizations);
}

class ModularMessageLookup extends MessageLookupByLibrary {
  final String _localeName;
  final Map<String, dynamic> _messages;

  ModularMessageLookup({required String localeName, required Map<String, dynamic> messages})
    : _localeName = localeName,
      _messages = messages;

  @override
  String get localeName => _localeName;

  @override
  Map<String, dynamic> get messages => _messages;
}

extension ModularLocalizationsUtil on BuildContext {
  T strings<T>() => ModularLocalizations.of(this).strings<T>();
}
