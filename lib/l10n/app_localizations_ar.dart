// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get aboutFlauncher => "حول Arc Launcher";

  @override
  String get addCategory => "أضف فئة";

  @override
  String get addSection => "إضافة قسم";

  @override
  String get alphabetical => "أبجديا";

  @override
  String get heroBackdropQuality => "جودة خلفية البطل";

  @override
  String get heroBackdropQualityFull => "ممتلىء";

  @override
  String get heroBackdropQualityFullDescription =>
      "خلفية واضحة وأعلى تكلفة للذاكرة واستئناف العمل";

  @override
  String get heroBackdropQualityBalanced => "متوازن (مستحسن)";

  @override
  String get heroBackdropQualityBalancedDescription =>
      "نصف الدقة: متطابقة بصريًا على شاشة التلفزيون، وأنسجة أصغر بمقدار 4 مرات";

  @override
  String get heroBackdropQualityPerformance => "أداء";

  @override
  String get heroBackdropQualityPerformanceDescription =>
      "دقة الربع: أصغر مساحة للذاكرة";

  @override
  String get wallpaperDynamicSources => "المصادر الديناميكية";

  @override
  String get wallpaperSourceActive => "نشيط";

  @override
  String get appCardHighlightAnimation => "تسليط الضوء على بطاقة التطبيق الرسوم المتحركة";

  @override
  String get showFocusBorders => "إظهار حدود التركيز";

  @override
  String get focusBorderThickness => "التركيز على سمك الحدود";

  @override
  String get focusBorderThin => "دقيق (1.0 ديسيبل)";

  @override
  String get focusBorderDefault => "الافتراضي (1.5 ديسيبل)";

  @override
  String get focusBorderMedium => "متوسط ​​(2.0 ديسيبل)";

  @override
  String get focusBorderBold => "غامق (3.0 ديسيبل)";

  @override
  String get appInfo => "معلومات التطبيق";

  @override
  String get appKeyClick => "انقر فوق الصوت عند الضغط على المفتاح";

  @override
  String get appearanceSettings => "مظهر";

  @override
  String get backgroundBlur => "طمس الخلفية";

  @override
  String get dockBlur => "قفص الاتهام طمس";

  @override
  String get dockDarkBackground => "خلفية قفص الاتهام المظلمة";

  @override
  String get dockShadow => "قفص الاتهام الظل";

  @override
  String get applications => "التطبيقات";

  @override
  String get autoHideAppBar => "إخفاء شريط الحالة تلقائيا";

  @override
  String get hideStatusBarInGrid => "إخفاء شريط الحالة في الشبكة";

  @override
  String get browseFiles => "تصفح الملفات";

  @override
  String get wallpaperProviderSettings => "إعدادات المزود";

  @override
  String get wallpaperPluginsNone => "لا أحد";

  @override
  String get wallpaperPlugins => "ملحقات ورق الحائط";

  @override
  String get noWallpaperPlugins => "لم يتم تثبيت أي مكونات إضافية للخلفية";

  @override
  String get backButtonAction => "عمل زر الرجوع";

  @override
  String get category => "فئة";

  @override
  String get categories => "فئات";

  @override
  String get columnCount => "عدد الأعمدة";

  @override
  String get date => "تاريخ";

  @override
  String get dateAndTimeFormat => "تنسيق التاريخ والوقت";

  @override
  String get delete => "حذف";

  @override
  String get dialogOptionBackButtonActionDoNothing => "لا تفعل شيئا";

  @override
  String get dialogOptionBackButtonActionShowScreensaver => "إظهار شاشة التوقف";

  @override
  String get dialogOptionBackButtonActionShowClock => "عرض الساعة";

  @override
  String get dialogTextNoFileExplorer =>
      "الرجاء تثبيت مستكشف الملفات من أجل اختيار صورة.";

  @override
  String get dialogTitleBackButtonAction => "اختر إجراء زر الرجوع";

  @override
  String disambiguateCategoryTitle(String title) {
    return "$title (الفئة)";
  }

  @override
  String formattedDate(String dateString) {
    return "التاريخ المنسق: $dateString";
  }

  @override
  String formattedTime(String timeString) {
    return "الوقت المنسق: $timeString";
  }

  @override
  String get gradient => "التدرج";

  @override
  String get favoriteApps => "التطبيقات المفضلة";

  @override
  String get grid => "شبكة";

  @override
  String get height => "ارتفاع";

  @override
  String get hide => "يخفي";

  @override
  String get hiddenApplications => "التطبيقات المخفية";

  @override
  String get launcherSections => "الأقسام";

  @override
  String get layout => "تَخطِيط";

  @override
  String get loading => "تحميل";

  @override
  String get manual => "يدوي";

  @override
  String get modifySection => "تعديل القسم";

  @override
  String get mustNotBeEmpty => "يجب ألا تكون فارغة";

  @override
  String get name => "اسم";

  @override
  String get newSection => "قسم جديد";

  @override
  String get noDateFormatSpecified => "لم يتم تحديد تنسيق التاريخ";

  @override
  String get noTimeFormatSpecified => "لم يتم تحديد تنسيق الوقت";

  @override
  String get allApplications => "جميع التطبيقات";

  @override
  String get nonTvApplications => "تطبيقات غير تلفزيونية";

  @override
  String get open => "يفتح";

  @override
  String get orSelectFormatSpecifiers => "أو حدد محددات التنسيق";

  @override
  String get picture => "صورة";

  @override
  String removeFrom(String name) {
    return "إزالة من $name";
  }

  @override
  String get renameCategory => "إعادة تسمية الفئة";

  @override
  String get reorder => "إعادة الترتيب";

  @override
  String get row => "صف";

  @override
  String get rowHeight => "ارتفاع الصف";

  @override
  String get save => "يحفظ";

  @override
  String get spacer => "فاصل";

  @override
  String get spacerMaxHeightRequirement =>
      "يجب أن يكون أكبر من 0 وأقل من أو يساوي 500";

  @override
  String get statusBar => "شريط الحالة";

  @override
  String get settings => "إعدادات";

  @override
  String get show => "يعرض";

  @override
  String get showCategoryTitles => "إظهار عناوين الفئات";

  @override
  String get sort => "نوع";

  @override
  String get systemSettings => "إعدادات النظام";

  @override
  String get updateCheck => "التحقق من وجود تحديثات";

  @override
  String get updateNoUpdateTitle => "لا توجد تحديثات متاحة";

  @override
  String updateNoUpdateBody(String currentVersion) {
    return "أنت بالفعل تستخدم الإصدار الأحدث ($currentVersion).";
  }

  @override
  String get updateAvailableTitle => "التحديث متاح";

  @override
  String updateAvailableBody(String latestVersion, String currentVersion) {
    return "الإصدار $latestVersion متاح (الحالي: $currentVersion).";
  }

  @override
  String get updateChangelog => "ما هو الجديد";

  @override
  String get updateDownloadButton => "تحميل";

  @override
  String get updateReadyToInstallTitle => "جاهز للتثبيت";

  @override
  String updateReadyToInstallBody(String latestVersion) {
    return "تم تنزيل APK للإصدار $latestVersion. بدء التثبيت الآن؟";
  }

  @override
  String get updateInstallButton => "ثَبَّتَ";

  @override
  String get updateInstallPermissionTitle => "مطلوب إذن المثبت";

  @override
  String get updateInstallPermissionBody =>
      "اسمح لـ Arc Launcher بتثبيت تطبيقات غير معروفة، ثم أعد محاولة التحديث.";

  @override
  String get updateOpenPermissionSettingsButton => "افتح إعدادات الأذونات";

  @override
  String get updateErrorGeneric => "فشل التحقق من التحديث. يرجى المحاولة مرة أخرى.";

  @override
  String textAboutDialog(String repoUrl) {
    return "Arc Launcher هو مشغل مفتوح المصدر لأجهزة Android TV، يعتمد على LTvLauncher.\n\nكود المصدر متاح في $repoUrl.";
  }

  @override
  String get textEmptyCategory => "هذه الفئة فارغة.";

  @override
  String get time => "وقت";

  @override
  String get titleStatusBarSettingsPage =>
      "اختر ما تريد عرضه في شريط الحالة";

  @override
  String get tvApplications => "تطبيقات التلفزيون";

  @override
  String get type => "يكتب";

  @override
  String get typeInTheDateFormat => "اكتب بتنسيق التاريخ";

  @override
  String get typeInTheHourFormat => "اكتب بتنسيق الساعة";

  @override
  String get uninstall => "إلغاء التثبيت";

  @override
  String get wallpaper => "ورق جدران";

  @override
  String get withEllipsisAddTo => "اضف إليه...";

  @override
  String get dayStartsAt => "يبدأ اليوم في";

  @override
  String get nightStartsAt => "يبدأ الليل في";

  @override
  String get timeBasedWallpaper => "خلفية على أساس الوقت";

  @override
  String get openverseInterval => "فاصلة";

  @override
  String get openverseSlideshow => "عرض الشرائح المفتوح";

  @override
  String get openverseEnable => "يُمكَِن";

  @override
  String get openverseQuery => "استعلام البحث";

  @override
  String get openverseQueryHelp =>
      "مصطلحات البحث عن صور Openverse، على سبيل المثال. \"بحيرة جبلية\"";

  @override
  String get unsplashSlideshow => "عرض الشرائح Unsplash";

  @override
  String get unsplashEnable => "عرض صور Unsplash";

  @override
  String get unsplashAccessKey => "مفتاح الوصول Unsplash";

  @override
  String get unsplashAccessKeyHelp =>
      "أنشئ تطبيقًا مجانيًا على unsplash.com/developers والصق مفتاح الوصول الخاص به.";

  @override
  String get unsplashNotSet => "لم يتم ضبطه";

  @override
  String get unsplashInterval => "تغيير كل";

  @override
  String unsplashIntervalMinutes(int minutes) {
    return "$minutes دقيقة";
  }

  @override
  String get slideshowCategories => "فئات";

  @override
  String get slideshowDay => "اليوم (6:00 - 18:00)";

  @override
  String get slideshowNight => "ليلاً (18:00 - 6:00)";

  @override
  String unsplashPhotoCredit(String author) {
    return "الصورة: $author / Unsplash";
  }

  @override
  String get pickDayWallpaper => "اختر خلفية اليوم";

  @override
  String get pickNightWallpaper => "اختيار خلفية الليل";

  @override
  String get video => "فيديو";

  @override
  String get pickDayVideoWallpaper => "اختر فيديو اليوم";

  @override
  String get pickNightVideoWallpaper => "اختر فيديو ليلي";

  @override
  String get watchNextSectionTitle => "شاهد التالي";

  @override
  String get showWatchNextSection => "عرض مشاهدة القسم التالي";

  @override
  String get watchNextPermissionTitle => "مشاهدة إذن التالي مطلوب";

  @override
  String get watchNextPermissionBody =>
      "السماح بالوصول إلى قوائم التلفزيون لإظهار عناصر متابعة المشاهدة.";

  @override
  String get watchNextGrantPermission => "منح الإذن";

  @override
  String get watchNextCheckPermission => "تحقق مرة أخرى";

  @override
  String get interface => "واجهة";

  @override
  String get system => "نظام";

  @override
  String get accentColor => "لون مميز";

  @override
  String get miscellaneous => "متنوع";

  @override
  String get brightnessScheduler => "جدولة السطوع";

  @override
  String get screensaverSettings => "إعدادات شاشة التوقف";

  @override
  String get screensaverClockStyle => "نمط ساعة شاشة التوقف";

  @override
  String get wifiUsagePeriod => "فترة استخدام الواي فاي";

  @override
  String get showAppNamesBelowIcons => "إظهار أسماء التطبيقات أسفل الأيقونات";

  @override
  String get wifiUsage => "استخدام واي فاي";

  @override
  String get networkIndicator => "مؤشر الشبكة";

  @override
  String get customName => "الاسم المخصص";

  @override
  String get lastUsed => "آخر استخدام";

  @override
  String get daily => "يوميًا";

  @override
  String get weekly => "أسبوعي";

  @override
  String get monthly => "شهريا";

  @override
  String get grantPermission => "إذن المنح";

  @override
  String get checkStatus => "التحقق من الحالة";

  @override
  String get watchNextBigPictureMode => "وضع غامرة";

  @override
  String get watchNextBigPictureModeDescription =>
      "أظهر خلفية البطل كاملة العرض باستخدام زر مشاهدة الحركة";

  @override
  String get watchNextWatch => "يشاهد";

  @override
  String get watchNextResume => "سيرة ذاتية";

  @override
  String get watchNextRefresh => "تحديث المحتوى";

  @override
  String get watchNextRefreshDescription =>
      "إعادة تحميل التوصيات من موفري الوسائط";

  @override
  String get watchNextRefreshed => "شاهد المحتوى التالي المحدث";

  @override
  String get watchNextFilterApps => "تطبيقات التصفية";

  @override
  String get watchNextFilterAppsDescription =>
      "حدد التطبيقات التي يمكنها عرض المحتوى في \"مشاهدة التالي\".";

  @override
  String get watchNextNoApps =>
      "لا توجد تطبيقات وسائط توفر حاليًا محتوى Watch Next";

  @override
  String get watchNextShowAllApps => "إظهار كافة التطبيقات المثبتة";

  @override
  String get watchNextHideWithoutImages => "اخفاء البرامج بدون صورة";

  @override
  String get watchNextHideWithoutImagesDescription =>
      "اعرض فقط البرامج التي توفر ملصقًا أو عملاً فنيًا في الخلفية";

  @override
  String get watchNextMaxItems => "برامج الحد الأقصى";

  @override
  String get watchNextMaxItemsDescription =>
      "حدد عدد البرامج المعروضة في Watch Next";

  @override
  String get watchNextMaxItemsUnlimited => "غير محدود";

  @override
  String get redditWallpaper => "خلفية رديت";

  @override
  String get redditWallpaperEnable => "عرض خلفيات رديت";

  @override
  String get redditSubreddits => "subreddits";

  @override
  String get redditSort => "الترتيب حسب";

  @override
  String get redditSortHot => "حار";

  @override
  String get redditSortTopDay => "الأعلى (اليوم)";

  @override
  String get redditSortTopWeek => "الأعلى (هذا الأسبوع)";

  @override
  String get redditSortTopMonth => "الأعلى (هذا الشهر)";

  @override
  String get redditSortTopAll => "الأعلى (كل الأوقات)";

  @override
  String get redditSortNew => "جديد";

  @override
  String get redditInterval => "تغيير كل";

  @override
  String redditIntervalMinutes(int minutes) {
    return "$minutes دقيقة";
  }

  @override
  String get redditInterval1Hour => "1 ساعة";

  @override
  String redditIntervalHours(int hours) {
    return "$hours ساعة";
  }

  @override
  String get redditInterval1Day => "يوم واحد";

  @override
  String redditIntervalDays(int days) {
    return "$days أيام";
  }

  @override
  String get redditClientId => "معرف عميل Reddit (اختياري)";

  @override
  String get redditClientIdHelp =>
      "خياري. قم بإنشاء تطبيق مثبت على reddit.com/prefs/apps والصق معرفه إذا كانت شبكتك تتطلب ذلك.";

  @override
  String get redditChangeNow => "قم بتغيير الخلفية الآن";

  @override
  String get redditAddSubreddit => "إضافة subreddit مخصص";

  @override
  String get redditSubredditName => "اسم Subreddit (بدون r/)";

  @override
  String get redditSubredditAdded => "تمت إضافة موقع رديت الفرعي";

  @override
  String get redditSubredditInvalid => "الرجاء إدخال اسم subreddit صالح";

  @override
  String get redditWallpaperUpdated => "تم تحديث الخلفية بنجاح";

  @override
  String get redditWallpaperFailed =>
      "فشل جلب الخلفية. إذا استمر هذا الأمر، فقم بتكوين معرف عميل Reddit في الإعدادات.";

  @override
  String get addToFavorites => "أضف إلى المفضلة";

  @override
  String get removeFromFavorites => "إزالة من المفضلة";

  @override
  String get addToCategory => "أضف إلى الفئة";

  @override
  String get setCustomBanner => "تعيين لافتة مخصصة";

  @override
  String get clearCustomBanner => "مسح الشعار المخصص";

  @override
  String customBannerSetFailed(String error) {
    return "فشل تعيين البانر: $error";
  }

  @override
  String customBannerClearFailed(String error) {
    return "فشل مسح البانر: $error";
  }

  @override
  String get selectImage => "حدد الصورة";

  @override
  String get selectVideo => "حدد فيديو";

  @override
  String mediaItemCount(int count) {
    return "عناصر $count";
  }

  @override
  String get noImagesFound => "لم يتم العثور على صور على الجهاز";

  @override
  String get noVideosFound => "لم يتم العثور على مقاطع فيديو على الجهاز";

  @override
  String get mediaNavigationHint => "لوحة الاتجاهات: التنقل • الرجوع: إلغاء";

  @override
  String get mediaSelectionHint =>
      "لوحة الاتجاهات: التنقل • تحديد: تعيين خلفية الشاشة • الرجوع: إلغاء";

  @override
  String get mediaPermissionRequired => "مطلوب إذن الوصول إلى الوسائط";

  @override
  String get mediaPermissionHelp =>
      "منح الإذن لتصفح الصور ومقاطع الفيديو";

  @override
  String get preview => "معاينة";

  @override
  String get colorPurple => "أرجواني";

  @override
  String get colorTeal => "البط البري";

  @override
  String get colorBlue => "أزرق";

  @override
  String get colorOrange => "البرتقالي";

  @override
  String get colorPink => "لون القرنفل";

  @override
  String get colorGreen => "أخضر";

  @override
  String get colorWhite => "أبيض";

  @override
  String get colorYellow => "أصفر";

  @override
  String get colorRed => "أحمر";

  @override
  String get colorCyan => "سماوي";

  @override
  String get colorIndigo => "نيلي";

  @override
  String get colorLime => "الجير";

  @override
  String get colorAmber => "العنبر";

  @override
  String get colorRose => "وَردَة";

  @override
  String get colorIceBlue => "الجليد الأزرق";

  @override
  String get clockStyleMinimal => "الحد الأدنى";

  @override
  String get clockStyleMinimalDescription => "خط رفيع وأنيق (افتراضي)";

  @override
  String get clockStyleBold => "عريض";

  @override
  String get clockStyleBoldDescription => "خط سميك ومرئي للغاية";

  @override
  String get clockStyleRetro => "الرجعية";

  @override
  String get clockStyleRetroDescription => "أحادية المسافة، نمط المحطة الرجعية";

  @override
  String get clockStyleElegant => "رائع";

  @override
  String get clockStyleElegantDescription => "الخط الرقيق الكلاسيكي";

  @override
  String get clockStyleNeon => "نيون";

  @override
  String get clockStyleNeonDescription => "رفيع للغاية، طراز متوهج";

  @override
  String get clockStylePixel => "بكسل";

  @override
  String get clockStylePixelDescription => "جريئة أحادية المسافة، تشعر بالممرات";

  @override
  String get clockStyleDigital => "رقمي";

  @override
  String get clockStyleDigitalDescription => "عرض أحادي المسافة نظيف";

  @override
  String get brightnessPermissionRequired => "الإذن مطلوب";

  @override
  String get brightnessPermissionHelp =>
      "للتحكم في السطوع على هذا الجهاز، يجب عليك منح الإذن عبر ADB:";

  @override
  String get brightnessExperimentalNotice =>
      "تجريبية: لم يتم اختبار هذه الميزة وقد تتم إزالتها في الإصدارات المستقبلية بناءً على تعليقات المستخدمين.";

  @override
  String get brightnessDeviceSupportNote =>
      "ملاحظة: قد لا تدعم بعض أجهزة Android TV التحكم في السطوع على مستوى التطبيق.";

  @override
  String get enableBrightnessScheduler => "تمكين المجدول";

  @override
  String currentBrightnessSlot(String slot) {
    return "الحالي: $slot";
  }

  @override
  String get brightnessSlotMorning => "6 صباحًا - 9 صباحًا";

  @override
  String get brightnessSlotDay => "9 صباحًا - 3 مساءً";

  @override
  String get brightnessSlotAfternoon => "3 مساءً - 6 مساءً";

  @override
  String get brightnessSlotEvening => "6 مساءً - 10 مساءً";

  @override
  String get brightnessSlotNight => "10 مساءً - 6 صباحًا";

  @override
  String get imagePresetHistory => 'آثار تاريخية';
  @override
  String get imagePresetBmw => 'سيارات BMW';
  @override
  String get dhikrTitle => 'أذكار';
  @override
  String get dhikrTapHint => 'اختر ذكرًا واضغط لزيادة العدّاد';
  @override
  String get dhikrSubhanallah => 'سبحان الله';
  @override
  String get dhikrAlhamdulillah => 'الحمد لله';
  @override
  String get dhikrAllahuakbar => 'الله أكبر';
}
