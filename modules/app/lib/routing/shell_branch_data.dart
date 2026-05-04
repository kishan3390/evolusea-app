import 'package:app/generated/l10n.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:flutter/material.dart';

/// Navigator key for the Home branch in the shell.
final GlobalKey<NavigatorState> _shellHomeKey = GlobalKey<NavigatorState>(debugLabel: 'shellHome');

/// Navigator key for the Journal branch in the shell.
final GlobalKey<NavigatorState> _shellJournalKey = GlobalKey<NavigatorState>(debugLabel: 'shellJournal');

/// Navigator key for the Account branch in the shell.
final GlobalKey<NavigatorState> _shellAccountKey = GlobalKey<NavigatorState>(debugLabel: 'shellAccount');

/// Navigator key for the Boards branch in the shell.
final GlobalKey<NavigatorState> _shellBoardsKey = GlobalKey<NavigatorState>(debugLabel: 'shellBoards');

/// Enum representing the available navigation branches in the main app shell.
///
/// Each value corresponds to a branch in the bottom navigation bar and is associated
/// with a specific [NavigatorState] key, icon, and label.
///
/// **Values:**
/// - [home]: Branch for the home section.
/// - [journal]: Branch for the journal section.
/// - [account]: Branch for the account section.
/// - [boards]: Branch for the boards section.
///
/// **Usage:**
/// Use `ShellBranchData` to identify, configure, and retrieve information about
/// each navigation branch in the main app shell. This enum is typically used in
/// navigation logic, UI widgets (such as navigation bars), and when mapping
/// navigator keys to their corresponding branch.
///
/// Example usage:
/// - Determining which branch to display in the navigation bar.
/// - Retrieving the correct navigator key for nested navigation.
/// - Displaying the appropriate icon and label for each branch.
enum ShellBranchData {
  home,
  journal,
  boards,
  account;

  /// Returns the [ShellBranchData] enum value associated with the given [navigatorKey].
  ///
  /// Throws an [ArgumentError] if the key does not match any known branch.
  static ShellBranchData getBranchByNavigatorKey(GlobalKey<NavigatorState> key) {
    if (key == _shellHomeKey) {
      return ShellBranchData.home;
    } else if (key == _shellJournalKey) {
      return ShellBranchData.journal;
    } else if (key == _shellBoardsKey) {
      return ShellBranchData.boards;
    } else if (key == _shellAccountKey) {
      return ShellBranchData.account;
    } else {
      throw ArgumentError('Unknown navigator key: $key');
    }
  }

  /// Returns the [GlobalKey<NavigatorState>] associated with this branch.
  GlobalKey<NavigatorState> get navigatorKey => switch (this) {
    ShellBranchData.home => _shellHomeKey,
    ShellBranchData.journal => _shellJournalKey,
    ShellBranchData.boards => _shellBoardsKey,
    ShellBranchData.account => _shellAccountKey,
  };

  /// Returns the [IconData] associated with this branch for use in navigation UI.
  String get icon => switch (this) {
    ShellBranchData.home => Assets.images.svg.icons.home,
    ShellBranchData.journal => Assets.images.svg.icons.menuBook,
    ShellBranchData.boards => Assets.images.svg.icons.folderSpecial,
    ShellBranchData.account => Assets.images.svg.icons.accountCircle,
  };

  /// Returns the label for this branch to be displayed in the navigation UI.
  /// The label is localized if needed.
  String getLabel(BuildContext context) => switch (this) {
    ShellBranchData.home => AppStrings.of(context).bottom_navigation_bar_home_label,
    ShellBranchData.journal => AppStrings.of(context).bottom_navigation_bar_journal_label,
    ShellBranchData.boards => AppStrings.of(context).bottom_navigation_bar_boards_label,
    ShellBranchData.account => AppStrings.of(context).bottom_navigation_bar_account_label,
  };
}
