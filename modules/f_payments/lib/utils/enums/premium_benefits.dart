import 'package:design_system/generated/assets.gen.dart';
import 'package:f_payments/generated/l10n.dart';

enum PremiumBenefits { unlimitedChat, unlimitedQuotes, unlimitedJournal, unlimitedVisionBoards, unlimitedWisdomStories }

extension PremiumBenefitsExtension on PremiumBenefits {
  String get title => switch (this) {
    PremiumBenefits.unlimitedChat => FPaymentsStrings.current.premium_benefits_unlimited_chat_title,
    PremiumBenefits.unlimitedQuotes => FPaymentsStrings.current.premium_benefits_unlimited_quotes_title,
    PremiumBenefits.unlimitedJournal => FPaymentsStrings.current.premium_benefits_unlimited_journal_title,
    PremiumBenefits.unlimitedVisionBoards => FPaymentsStrings.current.premium_benefits_unlimited_vision_boards_title,
    PremiumBenefits.unlimitedWisdomStories => FPaymentsStrings.current.premium_benefits_unlimited_wisdom_stories_title,
  };

  String get description => switch (this) {
    PremiumBenefits.unlimitedChat => FPaymentsStrings.current.premium_benefits_unlimited_chat_description,
    PremiumBenefits.unlimitedQuotes => FPaymentsStrings.current.premium_benefits_unlimited_quotes_description,
    PremiumBenefits.unlimitedJournal => FPaymentsStrings.current.premium_benefits_unlimited_journal_description,
    PremiumBenefits.unlimitedVisionBoards =>
      FPaymentsStrings.current.premium_benefits_unlimited_vision_boards_description,
    PremiumBenefits.unlimitedWisdomStories =>
      FPaymentsStrings.current.premium_benefits_unlimited_wisdom_stories_description,
  };

  String get icon => switch (this) {
    PremiumBenefits.unlimitedChat => Assets.images.svg.icons.compass,
    PremiumBenefits.unlimitedQuotes => Assets.images.svg.icons.formatQuote,
    PremiumBenefits.unlimitedJournal => Assets.images.svg.icons.menuBook,
    PremiumBenefits.unlimitedVisionBoards => Assets.images.svg.icons.folderSpecial,
    PremiumBenefits.unlimitedWisdomStories => Assets.images.svg.icons.story,
  };
}
