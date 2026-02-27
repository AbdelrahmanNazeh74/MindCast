// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MindCast';

  @override
  String get home => 'Home';

  @override
  String get search => 'Search';

  @override
  String get library => 'Library';

  @override
  String get profile => 'Profile';

  @override
  String get settings => 'Settings';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get language => 'Language';

  @override
  String get login => 'Login';

  @override
  String get logout => 'Logout';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get categories => 'Categories';

  @override
  String get featured => 'FEATURED';

  @override
  String get recentlyAdded => 'Recently Added';

  @override
  String get continueListening => 'Continue Listening';

  @override
  String get about => 'About';

  @override
  String get episodes => 'Episodes';

  @override
  String get listenAudio => 'Listen Audio';

  @override
  String get watchVideo => 'Watch Video';

  @override
  String get description => 'Description';

  @override
  String get notifications => 'Notifications';

  @override
  String get errorLoadingFeatured => 'Error loading featured';

  @override
  String get error => 'Error';

  @override
  String get noResultsFound => 'No results found';

  @override
  String get myLibrary => 'My Library';

  @override
  String get libraryEmpty => 'Your library is empty';

  @override
  String get videoPlayer => 'Video Player';

  @override
  String get audioPlayer => 'Audio Player';

  @override
  String get markAllAsRead => 'Mark all as read';

  @override
  String get clearAll => 'Clear all';

  @override
  String get noNewNotifications => 'No new notifications';

  @override
  String get pleaseLoginToViewProfile => 'Please login to view your profile';

  @override
  String get loginFailed => 'Login failed. Please check your credentials.';

  @override
  String get simulateNotification => 'Simulate Notification';

  @override
  String get welcomeToMindCast => 'Welcome to MindCast!';

  @override
  String get thanksForExploring => 'Thanks for exploring the new settings.';

  @override
  String errorPrefix(String errorMessage) {
    return 'Error: $errorMessage';
  }

  @override
  String get searchHint => 'Search episodes, teachers...';
}
