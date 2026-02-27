// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'مايند كاست';

  @override
  String get home => 'الرئيسية';

  @override
  String get search => 'البحث';

  @override
  String get library => 'المكتبة';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get settings => 'الإعدادات';

  @override
  String get darkMode => 'الوضع الليلي';

  @override
  String get language => 'اللغة';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get categories => 'الفئات';

  @override
  String get featured => 'مميز';

  @override
  String get recentlyAdded => 'أضيف مؤخراً';

  @override
  String get continueListening => 'واصل الاستماع';

  @override
  String get about => 'حول';

  @override
  String get episodes => 'الحلقات';

  @override
  String get listenAudio => 'استمع صوتي';

  @override
  String get watchVideo => 'شاهد فيديو';

  @override
  String get description => 'الوصف';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get errorLoadingFeatured => 'خطأ في تحميل المميز';

  @override
  String get error => 'خطأ';

  @override
  String get noResultsFound => 'لم يتم العثور على نتائج';

  @override
  String get myLibrary => 'مكتبتي';

  @override
  String get libraryEmpty => 'مكتبتك فارغة';

  @override
  String get videoPlayer => 'مشغل الفيديو';

  @override
  String get audioPlayer => 'مشغل الصوت';

  @override
  String get markAllAsRead => 'تحديد الكل كمقروء';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get noNewNotifications => 'لا توجد إشعارات جديدة';

  @override
  String get pleaseLoginToViewProfile => 'يرجى تسجيل الدخول لعرض ملفك الشخصي';

  @override
  String get loginFailed => 'فشل تسجيل الدخول. يرجى التحقق من بياناتك.';

  @override
  String get simulateNotification => 'محاكاة إشعار';

  @override
  String get welcomeToMindCast => 'مرحباً بك في مايند كاست!';

  @override
  String get thanksForExploring => 'شكراً لاستكشاف الإعدادات الجديدة.';

  @override
  String errorPrefix(String errorMessage) {
    return 'خطأ: $errorMessage';
  }

  @override
  String get searchHint => 'ابحث عن الحلقات، المعلمين...';
}
