// ===================================================================
//  STRINGS — every fixed text shown in the UI lives here.
//  To change a word in the app → change it here only.
//
//  (Content like prayer times, athkar and stories is not here:
//   it lives in each feature's `data/` folder.)
// ===================================================================

/// Texts shared by many screens.
abstract final class AppStrings {
  static const appName = 'سكينة';
  static const tagline = 'صلاتك، أذكارك، وقصصك… في مكان واحد';

  // Bottom tab bar
  static const tabHome = 'الرئيسية';
  static const tabPrayer = 'الصلاة';
  static const tabAthkar = 'الأذكار';
  static const tabStories = 'القصص';
  static const tabProfile = 'حسابي';

  // Shared pieces
  static const continueReading = 'تابع من حيث توقفت';
  static const next = 'التالي';
  static const reset = 'إعادة';
  static const done = 'تمّ';
}

abstract final class LoginStrings {
  static const title = 'مرحبًا بك';
  static const subtitle =
      'سجّل دخولك لتحفظ تقدّمك وتكمل من حيث توقفت على أي جهاز.';
  static const emailLabel = 'البريد الإلكتروني';
  static const emailHint = 'name@email.com';
  static const passwordLabel = 'كلمة المرور';
  static const forgotPassword = 'نسيت كلمة المرور؟';
  static const login = 'تسجيل الدخول';
  static const createAccount = 'إنشاء حساب جديد';
  static const continueAsGuest = 'المتابعة بدون حساب';
}

abstract final class HomeStrings {
  static const greeting = 'السلام عليكم،';
  static const nextPrayer = 'الصلاة القادمة';
  static const untilAdhan = 'متبقٍّ على الأذان';
  static const hadithOfTheDay = 'حديث اليوم';
  static const shortcutHadith = 'الأحاديث';
  static const shortcutQuran = 'القرآن';
  static const shortcutQibla = 'القبلة';
  static const shortcutAthkar = 'الأذكار';
}

abstract final class PrayerStrings {
  static const title = 'مواقيت الصلاة';
  static const nextBadge = 'القادمة';
  static const method = 'طريقة الحساب';
}

abstract final class QiblaStrings {
  static const title = 'اتجاه القبلة';
  static const instruction = 'وجّه أعلى الهاتف نحو العلامة';
  static const facingQibla = 'أنت الآن باتجاه القبلة';
  static const noCompass =
      'لا توجد بوصلة في هذا الجهاز: استعمل الزاوية من الشمال.';
  static const useMyLocation = 'استعمل موقعي';
  static const fromNorth = 'من الشمال باتجاه الشرق';
  static const city = 'المدينة';
  static const distance = 'المسافة إلى مكة';
  static const km = 'كم';
  static const tip =
      'ضع الهاتف بشكل مستوٍ وأبعده عن المعادن. إذا كانت الدقة ضعيفة، حرّكه على شكل ∞.';

  // Compass letters: north, east, south, west.
  static const north = 'ش';
  static const east = 'ق';
  static const south = 'ج';
  static const west = 'غ';
}

abstract final class AthkarStrings {
  static const title = 'الأذكار';
  static const subtitle = 'من كتاب حصن المسلم';
  static const finished = 'أتممت الأذكار، تقبّل الله منك';
  static const tapToCount = 'اضغط للعدّ';
  static String progress(int current, int total) => 'الذكر $current من $total';
  static String repeat(int times) => switch (times) {
    1 => 'التكرار: مرة واحدة',
    2 => 'التكرار: مرتان',
    _ => 'التكرار: $times مرات',
  };
}

abstract final class StoriesStrings {
  static const title = 'قصص الأنبياء';
  static const subtitle = 'كما وردت في القرآن الكريم';
  static const nextChapter = 'الفصل التالي';
  static const finishStory = 'أنهيت القصة';
  static String chapterOf(int n, int total) => 'الفصل $n من $total';
  static const progressSaved = 'تم حفظ تقدّمك على حسابك';
  static const fontSizeLetter = 'أ';
  static String percentOfStory(int percent) => '$percent% من القصة';
}

abstract final class ProfileStrings {
  static const title = 'حسابي';
  static const subtitle = 'الإعدادات والتقدّم';
  static const storiesDone = 'قصص مكتملة';
  static const athkarThisWeek = 'ذكرًا هذا الأسبوع';
  static const streakDays = 'يومًا متتاليًا';
  static const darkMode = 'الوضع الليلي';
  static const adhanAlerts = 'تنبيهات الأذان';
  static const fontSize = 'حجم الخط';
  static const calcMethod = 'طريقة الحساب';
  static const city = 'المدينة';
  static const logout = 'تسجيل الخروج';
  static const locationUpdated = 'تم تحديث موقعك';
  static const guestNote = 'تقدّمك محفوظ على هذا الهاتف فقط';
  static const neverSynced = 'لم تتم المزامنة بعد';
  static String lastSync(String time) => 'آخر مزامنة: $time';
}

abstract final class AuthStrings {
  static const resetSent = 'أرسلنا رابط تغيير كلمة المرور إلى بريدك.';
}

abstract final class QuranStrings {
  static const title = 'القرآن الكريم';
  static const subtitle = '114 سورة · الرسم العثماني';
  static const meccan = 'مكية';
  static const medinan = 'مدنية';
  static String ayahs(int n) => '$n آية';
}

abstract final class HadithStrings {
  static const title = 'الأحاديث';
  static const subtitle = 'كتب السنة النبوية';
  static String hadithCount(String n) => '$n حديث';
  static String chapter(int n) => 'الكتاب $n';
  static String ofChapters(int total) => 'من $total';
  static String number(int n) => 'حديث رقم $n';
}
