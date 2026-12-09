// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'Enjoy Player';

  @override
  String get libraryTitle => 'کتابخانه';

  @override
  String get librarySourceLocal => 'محلی';

  @override
  String get librarySourceCloud => 'ابری';

  @override
  String get librarySourceCloudEyebrow => 'ابری';

  @override
  String get librarySourceSwitchSemantics => 'منبع کتابخانه';

  @override
  String get librarySourceToggleToCloud => 'رفتن به ابری';

  @override
  String get librarySourceToggleToLocal => 'رفتن به محلی';

  @override
  String get homeTitle => 'خانه';

  @override
  String get homeRecentMedia => 'رسانه‌های اخیر';

  @override
  String get homeGreetingMorning => 'صبح بخیر';

  @override
  String get homeGreetingAfternoon => 'بعدازظهر بخیر';

  @override
  String get homeGreetingEvening => 'عصر بخیر';

  @override
  String homeGreetingNamed(String greeting, String name) {
    return '$greeting، $name';
  }

  @override
  String get homeEmptyTitle => 'رسانه‌ای اخیراً پخش نشده';

  @override
  String get homeContinuePracticing => 'ادامه تمرین';

  @override
  String homeContinueProgressSemantics(int percent) {
    return '$percent درصد تکمیل شده';
  }

  @override
  String homeContinueOpenSemantics(String title) {
    return 'ادامه تمرین، $title';
  }

  @override
  String get homeEmptyHint =>
      'برای شروع، رسانه‌ای وارد کنید یا فایلی را اینجا رها کنید.';

  @override
  String get libraryTabAudio => 'صوتی';

  @override
  String get libraryTabVideo => 'تصویری';

  @override
  String get libraryEmptyAudioTitle => 'فایل صوتی‌ای پیدا نشد';

  @override
  String get libraryEmptyAudioHint => 'کتابخانه شما هیچ محتوای صوتی ندارد.';

  @override
  String get libraryEmptyVideoTitle => 'ویدیویی پیدا نشد';

  @override
  String get libraryEmptyVideoHint => 'کتابخانه شما هیچ محتوای تصویری ندارد.';

  @override
  String get librarySearchNoMatchesTitle => 'نتیجه‌ای نیست';

  @override
  String get librarySearchNoMatchesHint =>
      'هیچ موردی در کتابخانه با این جست‌وجو مطابقت ندارد.';

  @override
  String get librarySearchHint => 'جست‌وجو در کتابخانه';

  @override
  String get librarySearchClear => 'پاک‌کردن جست‌وجو';

  @override
  String get libraryDeleteFailed => 'حذف این مورد ممکن نشد. دوباره تلاش کنید.';

  @override
  String get transcriptAccessibilityTranscriptList => 'متن گفتار';

  @override
  String transcriptAccessibilityCue(String time, String snippet) {
    return '$time. $snippet';
  }

  @override
  String get transcriptAccessibilityCurrentLine => 'خط در حال پخش.';

  @override
  String get transcriptAccessibilityEchoRegion => 'محدوده تمرین پژواک.';

  @override
  String get transcriptAccessibilityEchoCurrentLine => 'خط فعلی پژواک.';

  @override
  String transcriptLineRecordingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ضبط',
      one: '۱ ضبط',
    );
    return '$_temp0';
  }

  @override
  String get transcriptErrorFriendlyTitle => 'متن گفتار در دسترس نیست';

  @override
  String get transcriptErrorFriendlyHint =>
      'یک مسیر زیرنویس دیگر انتخاب کنید یا فایل وارد کنید.';

  @override
  String get transcriptFetchingSubtitles => 'دریافت زیرنویس…';

  @override
  String get asrStatusExtracting => 'استخراج صدا…';

  @override
  String get asrStatusUploading => 'بارگذاری صدا…';

  @override
  String get asrLanguageTitle => 'زبان گفتار';

  @override
  String get asrLanguageAutoDetect => 'تشخیص خودکار زبان';

  @override
  String get asrStatusRecognizing => 'تشخیص…';

  @override
  String get asrStatusPolling => 'رونویسی…';

  @override
  String get asrStatusSaving => 'ذخیره…';

  @override
  String get asrStatusSuccess => 'متن گفتار آماده است';

  @override
  String get asrStatusCancelled => 'لغو شد';

  @override
  String get asrErrorGeneric => 'تولید متن گفتار ممکن نشد';

  @override
  String get asrErrorFfmpegUnavailable =>
      'استخراج صدا روی این دستگاه در دسترس نیست';

  @override
  String get asrErrorFfmpegUnavailableHint =>
      'ffmpeg را نصب کنید یا فایل ویدیویی دیگری استفاده کنید.';

  @override
  String get asrErrorNoAudioTrack => 'این فایل صدایی برای رونویسی ندارد';

  @override
  String get asrErrorExtractionFailed =>
      'استخراج صدا ممکن نشد. دوباره تلاش کنید.';

  @override
  String get asrErrorFileTooLarge => 'این فایل برای رونویسی بیش از حد بزرگ است';

  @override
  String get asrErrorUnsupportedSource => 'این منبع پشتیبانی نمی‌شود';

  @override
  String get asrErrorUnsupportedMedia =>
      'این قالب صوتی برای رونویسی طولانی پشتیبانی نمی‌شود';

  @override
  String get asrErrorProviderTimeout =>
      'رونویسی به پایان زمان رسید. دوباره تلاش کنید.';

  @override
  String get asrErrorProviderRetryable =>
      'رونویسی ناموفق بود. دوباره تلاش کنید.';

  @override
  String get asrErrorByokMissing =>
      'برای تولید متن گفتار، ارائه‌دهنده هوش مصنوعی خود را تنظیم کنید';

  @override
  String get asrErrorByokMissingHint =>
      'تنظیمات ← ارائه‌دهندگان هوش مصنوعی را باز کنید و اعتبارنامه بیفزایید.';

  @override
  String get asrErrorCreditsExhausted => 'همه اعتبار Enjoy شما مصرف شده است';

  @override
  String get asrErrorCreditsExhaustedHint =>
      'برای ادامه تولید متن گفتار، طرح خود را ارتقا دهید.';

  @override
  String get asrErrorProviderAuth =>
      'ارائه‌دهنده هوش مصنوعی شما این اعتبارنامه‌ها را رد کرد. تنظیمات ← ارائه‌دهندگان هوش مصنوعی را باز کنید و کلید را بررسی کنید.';

  @override
  String get asrErrorSessionExpired =>
      'نشست شما منقضی شده است. دوباره وارد شوید.';

  @override
  String get asrErrorRateLimited =>
      'درخواست‌ها بیش از حد زیاد است. کمی صبر کنید و دوباره تلاش کنید.';

  @override
  String get asrErrorServiceUnavailable =>
      'سرویس رونویسی موقتاً در دسترس نیست. بعداً دوباره تلاش کنید.';

  @override
  String get asrErrorNetwork =>
      'خطای شبکه. اتصال را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get asrErrorNoSpeech => 'در این صدا گفتاری تشخیص داده نشد';

  @override
  String get asrLongMediaConfirmTitle => 'این کار ممکن است طول بکشد';

  @override
  String asrLongMediaConfirmBody(int minutes) {
    return 'تولید متن گفتار برای $minutes دقیقه صدا ممکن است چند دقیقه طول بکشد و اعتبار قابل‌توجهی مصرف کند. ادامه می‌دهید؟';
  }

  @override
  String get asrLongMediaConfirmContinue => 'ادامه';

  @override
  String get asrLongMediaConfirmCancel => 'لغو';

  @override
  String get actionOpenFiles => 'بازکردن فایل‌ها';

  @override
  String get actionImport => 'واردکردن';

  @override
  String get importFromFile => 'از فایل…';

  @override
  String get importFromYoutube => 'از نشانی YouTube…';

  @override
  String get discoverTitle => 'کاوش';

  @override
  String get discoverBrowseAction => 'مرور کاوش';

  @override
  String get discoverRecommendedHeading => 'پیشنهادی';

  @override
  String get discoverSubscriptionsHeading => 'اشتراک‌ها';

  @override
  String get discoverTimelineHeading => 'بارگذاری‌های اخیر';

  @override
  String get discoverSubscribeTitle => 'اشتراک کانال';

  @override
  String get discoverSubscribeHint =>
      'نشانی کانال YouTube یا @handle را جای‌گذاری کنید.';

  @override
  String get discoverSubscribePlaceholder => 'https://www.youtube.com/@channel';

  @override
  String get discoverSubscribeAction => 'اشتراک';

  @override
  String get discoverSubscribed => 'در کانال مشترک شدید';

  @override
  String get discoverSubscribedLabel => 'مشترک‌شده';

  @override
  String get discoverSubscribeFailed => 'اشتراک در آن کانال ممکن نشد.';

  @override
  String get discoverUnsubscribeAction => 'لغو اشتراک';

  @override
  String get discoverUnsubscribed => 'اشتراک کانال لغو شد';

  @override
  String get discoverViewFeed => 'دیدن خوراک';

  @override
  String get discoverAddToLibrary => 'افزودن به کتابخانه';

  @override
  String get discoverAddedToLibrary => 'به کتابخانه شما افزوده شد';

  @override
  String get discoverAddFailed => 'افزودن این ویدیو ممکن نشد.';

  @override
  String get discoverInLibrary => 'در کتابخانه';

  @override
  String get discoverPlay => 'پخش';

  @override
  String get discoverFeedEmptyTitle => 'هنوز ویدیویی در خوراک نیست';

  @override
  String get discoverFeedEmptyHint =>
      'در یک کانال مشترک شوید و تازه‌سازی کنید تا بارگذاری‌های اخیر بارگذاری شود.';

  @override
  String get discoverFeedErrorTitle => 'بارگذاری خوراک ممکن نشد';

  @override
  String get discoverFeedErrorHint => 'اتصال را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get discoverRetry => 'تلاش دوباره';

  @override
  String get discoverRefreshPartialFailed =>
      'برخی خوراک‌های کانال تازه‌سازی نشدند.';

  @override
  String discoverRefreshPartialFailedDetail(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کانال',
      one: '۱ کانال',
    );
    return 'تازه‌سازی $_temp0 ممکن نشد: $names';
  }

  @override
  String discoverRefreshSingleFailed(Object name) {
    return 'تازه‌سازی $name ممکن نشد.';
  }

  @override
  String get discoverRecommendedLoadFailed =>
      'بارگذاری کانال‌های پیشنهادی ممکن نشد.';

  @override
  String get discoverSubscriptionsLoadFailed => 'بارگذاری اشتراک‌ها ممکن نشد.';

  @override
  String get discoverNoSubscriptionsHint =>
      'در یک کانال پیشنهادی مشترک شوید یا نشانی کانال را جای‌گذاری کنید.';

  @override
  String get discoverManageChannels => 'مدیریت کانال‌ها';

  @override
  String get discoverFilterAll => 'همه';

  @override
  String get discoverYourChannelsHeading => 'کانال‌های شما';

  @override
  String get discoverRecommendedAllSubscribed =>
      'شما در همه کانال‌های پیشنهادی مشترک شده‌اید.';

  @override
  String get discoverSourceNotFound => 'این منبع YouTube پیدا نشد.';

  @override
  String get discoverSourceUnavailable =>
      'این منبع دیگر در دسترس نیست (حذف شده یا خصوصی است).';

  @override
  String get discoverNetworkError =>
      'اتصال اینترنت نیست. شبکه را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get discoverWorkerError =>
      'دسترسی به سرور خوراک ممکن نشد. بعداً تلاش کنید.';

  @override
  String get discoverInvalidUrl =>
      'نشانی معتبر YouTube خوانده نشد. یک کانال، @handle یا پیوند فهرست پخش را امتحان کنید.';

  @override
  String get discoverAlreadySubscribed => 'قبلاً در این منبع مشترک شده‌اید.';

  @override
  String get discoverSourceTypeChannel => 'کانال';

  @override
  String get discoverSourceTypePlaylist => 'فهرست پخش';

  @override
  String get youtubeImportTitle => 'واردکردن ویدیوی YouTube';

  @override
  String get youtubeImportHint =>
      'پیوند YouTube یا شناسه ویدیو را جای‌گذاری کنید';

  @override
  String get youtubeImportInvalid => 'شناسه معتبر ویدیوی YouTube خوانده نشد.';

  @override
  String get youtubeImporting => 'افزودن ویدیو…';

  @override
  String get youtubeBadge => 'YouTube';

  @override
  String get youtubeLoginTooltip => 'حساب YouTube';

  @override
  String get youtubeOpenInBrowser => 'بازکردن در مرورگر';

  @override
  String get youtubeLoginClose => 'بستن';

  @override
  String get youtubeLoginScreenTitle => 'ورود به YouTube';

  @override
  String get youtubeLogout => 'خروج (پاک‌کردن کوکی‌ها)';

  @override
  String get youtubeUnavailableOnDevice =>
      'YouTube روی این دستگاه در دسترس نیست.';

  @override
  String get youtubeUnavailableRuntimeMissing =>
      'زمان‌اجرای پخش YouTube روی این دستگاه نصب نیست.';

  @override
  String get youtubeUnavailableRuntimeInitFailed =>
      'پخش YouTube روی این دستگاه شروع نشد.';

  @override
  String get youtubeUnavailableCodecsMissing =>
      'کدک‌های ویدیوی YouTube روی این دستگاه موجود نیست. افزونه‌های GStreamer (gst-plugins-good، gst-plugins-bad، gst-libav) را نصب کنید و برنامه را دوباره اجرا کنید.';

  @override
  String get youtubeUnavailableDisabledByBuild =>
      'پخش YouTube در این ساخت غیرفعال است.';

  @override
  String get youtubeTapToPlayHint => 'برای پخش، روی ویدیو بزنید';

  @override
  String get youtubeVideoStallRelaunch =>
      'این پردازنده گرافیکی نمی‌تواند ویدیوی YouTube را رندر کند. برنامه را دوباره اجرا کنید تا ویدیو با رندر نرم‌افزاری بازگردد.';

  @override
  String get searchHint => 'جست‌وجو';

  @override
  String get transportRepeat => 'تکرار';

  @override
  String get transportFullscreen => 'تمام‌صفحه';

  @override
  String get transportExitFullscreen => 'خروج از تمام‌صفحه';

  @override
  String get transportMore => 'بیشتر';

  @override
  String get transportCollapse => 'جمع‌کردن پخش‌کننده';

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get importMedia => 'واردکردن رسانه';

  @override
  String get importingMedia => 'واردکردن رسانه…';

  @override
  String get importMediaFailed => 'واردکردن این فایل ممکن نشد.';

  @override
  String get importUnsupportedFileType =>
      'این نوع فایل پشتیبانی نمی‌شود. یک فایل صوتی یا تصویری انتخاب کنید.';

  @override
  String get noMediaYet => 'هنوز رسانه‌ای نیست';

  @override
  String get tapImportToAdd => 'از نوار ابزار صدا یا ویدیو وارد کنید.';

  @override
  String get navMainLabel => 'ناوبری اصلی';

  @override
  String get miniPlayerMediaVideo => 'ویدیو';

  @override
  String get miniPlayerMediaAudio => 'صدا';

  @override
  String get retry => 'تلاش دوباره';

  @override
  String get settingsSectionAppearance => 'ظاهر';

  @override
  String get settingsAppearanceSubtitle =>
      'پوسته از تنظیمات سیستم شما پیروی می‌کند.';

  @override
  String get settingsSectionAbout => 'درباره';

  @override
  String get settingsAboutSubtitle =>
      'Enjoy Player — متن گفتار محلی و خواندن هم‌زمان.';

  @override
  String get settingsThemeRowTitle => 'پوسته';

  @override
  String get settingsThemeDarkLocked => 'از ظاهر سیستم شما پیروی می‌کند.';

  @override
  String get settingsThemeSystem => 'سیستم';

  @override
  String get settingsThemeLight => 'روشن';

  @override
  String get settingsThemeDark => 'تیره';

  @override
  String get play => 'پخش';

  @override
  String get pause => 'توقف';

  @override
  String get previousLine => 'خط قبلی';

  @override
  String get nextLine => 'خط بعدی';

  @override
  String get replayLine => 'پخش دوباره خط';

  @override
  String get echoMode => 'حالت پژواک';

  @override
  String get playerListenModeTitle => 'شنیدن';

  @override
  String get playerDockHideText => 'پنهان‌کردن متن';

  @override
  String playerDockLinePosition(int line, int total) {
    return 'خط $line از $total';
  }

  @override
  String get playerDockLooping => '· در حال تکرار';

  @override
  String playerDockLinesSpanPosition(int start, int end, int total) {
    return 'خطوط $start–$end از $total';
  }

  @override
  String get exitEchoMode => 'خروج از حالت پژواک';

  @override
  String get transcript => 'متن گفتار';

  @override
  String get transcriptNowReading => 'در حال خواندن';

  @override
  String get playerTranscriptResizeHint =>
      'برای تغییر اندازه پنل متن گفتار بکشید';

  @override
  String get importSubtitle => 'واردکردن زیرنویس';

  @override
  String get noTranscript => 'هنوز متن گفتاری نیست';

  @override
  String get transcriptEmptyOverline => 'متن گفتار';

  @override
  String get transcriptEmptyGenerateDesc =>
      'گفتار این مورد را رونویسی کنید. اعتبار مصرف می‌شود.';

  @override
  String get transcriptEmptyExtractDesc =>
      'در صورت وجود، از مسیرهای زیرنویس داخل فایل استفاده کنید.';

  @override
  String get transcriptEmptyImportDesc =>
      'فایل .srt یا .vtt وارد کنید و زبان آن را انتخاب کنید.';

  @override
  String get importSrtOrVtt => 'واردکردن فایل .srt یا .vtt.';

  @override
  String get loading => 'در حال بارگذاری…';

  @override
  String get error => 'خطا';

  @override
  String get playerOpenGenericError => 'بازکردن این مورد ممکن نشد.';

  @override
  String playbackRateTimes(String rate) {
    return '$rate×';
  }

  @override
  String get speed => 'سرعت';

  @override
  String get volume => 'صدا';

  @override
  String get transportMute => 'بی‌صدا';

  @override
  String get transportUnmute => 'باصدا';

  @override
  String get repeatNone => 'تکرار خاموش';

  @override
  String get repeatSegment => 'تکرار بخش';

  @override
  String get settingsPlaceholder =>
      'ترجیحات پخش‌کننده اینجا نمایش داده می‌شود.';

  @override
  String get subtitles => 'زیرنویس';

  @override
  String get subtitlesPrimary => 'اصلی';

  @override
  String get subtitlesTranslation => 'ترجمه (اختیاری)';

  @override
  String get subtitlesNone => 'هیچ';

  @override
  String get subtitlesNotSelected => 'انتخاب نشده';

  @override
  String get subtitlesImportFile => 'واردکردن فایل زیرنویس…';

  @override
  String get subtitlesDeleteTrack => 'حذف مسیر';

  @override
  String get importSubtitleSuccess => 'زیرنویس وارد شد';

  @override
  String get noTranscriptHint =>
      'یک فایل زیرنویس بیفزایید، زیرنویس‌های جاسازی‌شده را استخراج کنید یا متن گفتار هوش مصنوعی بسازید.';

  @override
  String get noTranscriptHintRemote =>
      'زیرنویس‌های ابری در صورت وجود خودکار بارگذاری می‌شوند. برای تازه‌سازی منوی CC را باز کنید.';

  @override
  String get transcriptEmptyExtract => 'استخراج';

  @override
  String get transcriptEmptyAddSubtitle => 'افزودن زیرنویس';

  @override
  String get transcriptEmptyGenerate => 'متن گفتار هوش مصنوعی';

  @override
  String get subtitlesGenerate => 'متن گفتار هوش مصنوعی';

  @override
  String get subtitlesRegenerate => 'تولید دوباره متن گفتار';

  @override
  String get subtitlesExtractEmbedded => 'استخراج زیرنویس‌های جاسازی‌شده';

  @override
  String get subtitlesRefreshCloud => 'تازه‌سازی متن‌های گفتار از ابر';

  @override
  String get subtitlesImportLanguageTitle => 'زبان زیرنویس';

  @override
  String get subtitlesImportLanguageHint =>
      'کد BCP-47 (مثلاً fa، en، zh-TW). اگر نامشخص است از und استفاده کنید.';

  @override
  String get subtitlesImportLanguageFieldLabel => 'کد زبان';

  @override
  String get subtitlesProviderOfficial => 'رسمی';

  @override
  String get subtitlesProviderAuto => 'خودکار';

  @override
  String get subtitlesProviderAi => 'هوش مصنوعی';

  @override
  String get subtitlesProviderUser => 'کاربر';

  @override
  String get subtitlesAutoTranslate => 'ترجمه خودکار';

  @override
  String subtitlesAutoTranslateLanguageChip(String language) {
    return 'به $language';
  }

  @override
  String get subtitlesAutoTranslateRetranslateLine => 'ترجمه دوباره این خط';

  @override
  String get subtitlesAutoTranslateBlockedStalePrimary =>
      'زیرنویس اصلی تغییر کرد. ترجمه خودکار از زیرنویس اصلی جدید بازسازی می‌شود.';

  @override
  String get subtitlesAutoTranslateLineFailed => 'ترجمه این خط ممکن نشد';

  @override
  String get subtitlesAutoTranslatePendingLine => 'در حال ترجمه…';

  @override
  String get subtitlesAutoTranslateBlockedSignedOut =>
      'برای استفاده از ترجمه خودکار وارد شوید.';

  @override
  String get subtitlesAutoTranslateBlockedSameLanguage =>
      'وقتی زبان مادری شما با زیرنویس اصلی یکی است، ترجمه خودکار لازم نیست.';

  @override
  String get subtitlesAutoTranslateBlockedNoPrimary =>
      'ابتدا یک زیرنویس اصلی انتخاب کنید.';

  @override
  String get subtitlesAutoTranslateBlockedCredits =>
      'اعتبار کافی برای ترجمه نیست. اشتراک خود را بررسی کنید.';

  @override
  String get subtitlesExtractNoTracks =>
      'این فایل هیچ مسیر زیرنویس جاسازی‌شده‌ای ندارد (فقط ویدیو و صدا). اگر فایل .srt یا .vtt جداگانه دارید، از واردکردن فایل استفاده کنید.';

  @override
  String subtitlesExtractedCount(int count) {
    return '$count مسیر زیرنویس استخراج شد.';
  }

  @override
  String get subtitlesRefreshDone => 'متن‌های گفتار از ابر به‌روزرسانی شد.';

  @override
  String get transcriptDownloadDialogTitle => 'دانلود متن گفتار';

  @override
  String get transcriptDownloadFormatSrtLabel => 'SRT';

  @override
  String get transcriptDownloadFormatSrtHint => 'فایل زیرنویس SubRip (.srt)';

  @override
  String get transcriptDownloadFormatVttLabel => 'VTT';

  @override
  String get transcriptDownloadFormatVttHint => 'فایل زیرنویس WebVTT (.vtt)';

  @override
  String get transcriptDownloadEmpty => 'هنوز متن گفتاری برای دانلود نیست.';

  @override
  String get transcriptDownloadSuccess => 'متن گفتار دانلود شد.';

  @override
  String get transcriptDownloadError => 'دانلود متن گفتار ممکن نشد.';

  @override
  String get subtitlesNoPlayableUri => 'فایل قابل پخشی برای این مورد پیدا نشد.';

  @override
  String get expandEchoBackward => 'گسترش پژواک به عقب';

  @override
  String get expandEchoForward => 'گسترش پژواک به جلو';

  @override
  String get shrinkEchoBackward => 'کوچک‌کردن پژواک از عقب';

  @override
  String get shrinkEchoForward => 'کوچک‌کردن پژواک از جلو';

  @override
  String echoLoopCaptionLine(String range, String seconds) {
    return 'تکرار · خط $range · $seconds ثانیه';
  }

  @override
  String echoLoopCaptionLines(String range, String seconds) {
    return 'تکرار · خطوط $range · $seconds ثانیه';
  }

  @override
  String echoLoopCaptionRecording(int count) {
    return 'ضبط شماره $count';
  }

  @override
  String get shadowReadingTitle => 'خواندن هم‌زمان';

  @override
  String get shadowReadingHint =>
      'صحبت‌کردن همراه این بخش را تمرین کنید. صدایتان را ضبط کنید و زیروبمی را با نمونه مرجع مقایسه کنید.';

  @override
  String get shadowReadingReferenceSnippet => 'مرجع';

  @override
  String get pitchContourTitle => 'منحنی زیروبمی';

  @override
  String get pitchContourError => 'تحلیل زیروبمی این بخش ممکن نشد.';

  @override
  String get pitchContourWaveform => 'شکل موج';

  @override
  String get pitchContourReference => 'زیروبمی اصلی';

  @override
  String get pitchContourUser => 'زیروبمی شما';

  @override
  String get pitchContourAnalyzing => 'تحلیل زیروبمی…';

  @override
  String get shadowRecordingExisting => 'ضبط‌های ذخیره‌شده';

  @override
  String get shadowRecordingEmpty => 'هنوز ضبطی برای این بخش نیست.';

  @override
  String get shadowRecordingTake => 'برداشت';

  @override
  String get shadowTakesLabel => 'برداشت‌ها';

  @override
  String get shadowTakesEmptyPrefix => 'هنوز ضبطی برای این بخش نیست. فشار دهید';

  @override
  String get shadowTakesEmptySuffix => 'و آن را بازگو کنید.';

  @override
  String get shadowRecordingPlay => 'پخش';

  @override
  String get shadowRecordingPause => 'توقف';

  @override
  String get shadowRecordingChooseTake => 'تغییر برداشت';

  @override
  String get shadowRecordingDelete => 'حذف';

  @override
  String get shadowRecordingDeleteConfirmTitle => 'این برداشت حذف شود؟';

  @override
  String shadowRecordingDeleteConfirmMessage(String takeLabel) {
    return '$takeLabel برای همیشه حذف می‌شود. این کار قابل بازگشت نیست.';
  }

  @override
  String get shadowRecordingRecord => 'ضبط';

  @override
  String get shadowRecordingStop => 'توقف';

  @override
  String get shadowRecordingMicDenied => 'برای ضبط، مجوز میکروفون لازم است.';

  @override
  String shadowRecordingSaveFailed(String reason) {
    return 'ذخیره ضبط ممکن نشد: $reason';
  }

  @override
  String get settingsSectionAi => 'هوش مصنوعی';

  @override
  String get settingsSectionAiHint =>
      'Enjoy AI را انتخاب کنید یا کلیدهای API خودتان را بیاورید.';

  @override
  String get settingsAiProvidersTileTitle => 'ارائه‌دهندگان هوش مصنوعی';

  @override
  String get settingsAiProvidersTileSubtitle =>
      'به‌طور پیش‌فرض Enjoy AI، یا کلیدهای خودتان برای هر قابلیت';

  @override
  String get settingsAiProvidersTitle => 'ارائه‌دهندگان هوش مصنوعی';

  @override
  String get settingsAiProvidersSubtitle =>
      'نحوه فراخوانی هوش مصنوعی توسط Enjoy Player را برای هر قابلیت تنظیم کنید.';

  @override
  String get settingsAiProvidersPrivacyNotice =>
      'کلیدهای API فقط به‌صورت امن روی همین دستگاه ذخیره می‌شوند و هرگز با ابر Enjoy همگام نمی‌شوند.';

  @override
  String get settingsAiProvidersEnjoyAi => 'Enjoy AI';

  @override
  String get settingsAiProvidersByok => 'کلید API شما';

  @override
  String get settingsAiProvidersModalityLlm => 'مدل‌های زبانی';

  @override
  String get settingsAiProvidersModalityLlmHint =>
      'گفت‌وگو، ترجمه، فرهنگ لغت و ترجمه بافتی';

  @override
  String get settingsAiProvidersModalityAsr => 'تشخیص گفتار';

  @override
  String get settingsAiProvidersModalityAsrHint => 'تبدیل صدا به متن';

  @override
  String get settingsAiProvidersModalityTts => 'تبدیل متن به گفتار';

  @override
  String get settingsAiProvidersModalityTtsHint => 'ساخت صدای گفتاری از متن';

  @override
  String get settingsAiProvidersModalityAssessment => 'ارزیابی تلفظ';

  @override
  String get settingsAiProvidersModalityAssessmentHint =>
      'امتیازدهی به ضبط‌های خواندن هم‌زمان با Azure Speech';

  @override
  String get settingsAiProvidersLlmSpecLabel => 'پروتکل';

  @override
  String get settingsAiProvidersLlmSpecOpenAi => 'سازگار با OpenAI';

  @override
  String get settingsAiProvidersLlmSpecAnthropic => 'سازگار با Anthropic';

  @override
  String get settingsAiProvidersLlmSpecGoogle => 'سازگار با Google';

  @override
  String get settingsAiProvidersPresetsLabel => 'پیش‌تنظیم‌ها';

  @override
  String get settingsAiProvidersBaseUrlLabel => 'نشانی پایه';

  @override
  String get settingsAiProvidersBaseUrlHint => 'https://api.example.com/v1';

  @override
  String get settingsAiProvidersApiKeyLabel => 'کلید API';

  @override
  String get settingsAiProvidersApiKeyExistingHint =>
      'برای نگه‌داشتن کلید ذخیره‌شده خالی بگذارید';

  @override
  String get settingsAiProvidersShowApiKey => 'نمایش کلید API';

  @override
  String get settingsAiProvidersHideApiKey => 'پنهان‌کردن کلید API';

  @override
  String get settingsAiProvidersModelLabel => 'مدل';

  @override
  String get settingsAiProvidersFetchModels => 'دریافت مدل‌ها';

  @override
  String get settingsAiProvidersFetchedModelsLabel => 'مدل‌های دریافتی';

  @override
  String get settingsAiProvidersFetchModelsFailed =>
      'دریافت مدل‌ها ممکن نشد. نشانی پایه و کلید API را بررسی کنید.';

  @override
  String get settingsAiProvidersFetchModelsEmpty =>
      'این نقطه پایانی هیچ مدلی برنگرداند.';

  @override
  String get settingsAiProvidersSave => 'ذخیره';

  @override
  String get settingsAiProvidersSaveSuccess =>
      'تنظیمات ارائه‌دهنده هوش مصنوعی ذخیره شد.';

  @override
  String get settingsAiProvidersRemoveByok => 'حذف BYOK';

  @override
  String get settingsAiProvidersRemoveByokTitle => 'اعتبارنامه BYOK حذف شود؟';

  @override
  String get settingsAiProvidersRemoveByokBody =>
      'این کار کلید API ذخیره‌شده روی این دستگاه را پاک می‌کند و قابلیت را به Enjoy AI برمی‌گرداند.';

  @override
  String get settingsAiProvidersRemoveByokSuccess => 'اعتبارنامه BYOK حذف شد.';

  @override
  String get settingsAiProvidersCancel => 'لغو';

  @override
  String get settingsAiProvidersComingSoon =>
      'پیکربندی BYOK برای این قابلیت به‌زودی.';

  @override
  String get settingsAiProvidersSpeechSubscriptionKeyLabel =>
      'کلید اشتراک Azure';

  @override
  String get settingsAiProvidersSpeechRegionLabel => 'منطقه Azure';

  @override
  String get settingsAiProvidersSpeechRegionHint => 'eastus';

  @override
  String get settingsAiProvidersSpeechKindLabel => 'فروشنده';

  @override
  String get settingsAiProvidersSpeechKindOpenAi => 'OpenAI Whisper';

  @override
  String get settingsAiProvidersSpeechKindAzure => 'Azure Speech';

  @override
  String get settingsAiProvidersSpeechWhisperModelLabel => 'مدل Whisper';

  @override
  String get settingsAiProvidersSpeechWhisperModelHint => 'whisper-1';

  @override
  String get settingsAiProvidersSpeechTtsModelLabel => 'مدل TTS';

  @override
  String get settingsAiProvidersSpeechTtsModelHint => 'tts-1';

  @override
  String get settingsAiProvidersApiKeySavedMask => '••••••••••••';

  @override
  String get settingsAiProvidersApiKeyEdit => 'ویرایش کلید';

  @override
  String byokNotConfiguredMessage(String modality) {
    return 'BYOK برای $modality انتخاب شده، اما هیچ کلید API روی این دستگاه ذخیره نشده است.';
  }

  @override
  String get byokNotConfiguredOpenSettings =>
      'تنظیمات ← ارائه‌دهندگان هوش مصنوعی را باز کنید و کلید خود را بیفزایید.';

  @override
  String get byokValidationApiKeyRequired => 'کلید API لازم است.';

  @override
  String get byokValidationBaseUrlRequired => 'نشانی پایه لازم است.';

  @override
  String get byokValidationBaseUrlInvalid =>
      'نشانی پایه باید یک نقطه پایانی HTTPS عمومی باشد.';

  @override
  String get byokValidationModelRequired => 'مدل لازم است.';

  @override
  String get byokValidationRegionRequired => 'منطقه Azure لازم است.';

  @override
  String get byokValidationApiSpecRequired => 'پیکربندی پروتکل ناقص است.';

  @override
  String get byokValidationAzureKindRequired =>
      'BYOK ارزیابی به Azure Speech نیاز دارد.';

  @override
  String get settingsSectionRecording => 'ضبط';

  @override
  String get settingsSectionRecordingHint =>
      'میکروفونی که برای ضبط‌های خواندن هم‌زمان استفاده می‌شود.';

  @override
  String get settingsTranscriptEnrichmentTitle =>
      'غنی‌سازی زمان‌بندی واژه‌های Craft';

  @override
  String get settingsTranscriptEnrichmentSubtitle =>
      'وقتی روشن باشد، ذخیره Craft زمان واژه‌ها و واکه‌ها را از هم‌ترازی روی دستگاه ذخیره می‌کند. خاموش (پیش‌فرض) زمان‌بندی خطوط سنتز امروز را نگه می‌دارد.';

  @override
  String get settingsTranscriptKaraokeTitle => 'برجسته‌کردن واژه جاری';

  @override
  String get settingsTranscriptKaraokeSubtitle =>
      'وقتی زمان‌بندی واژه‌ها موجود است، واژه در حال گفتار را برجسته کنید.';

  @override
  String get settingsTranscriptIpaOverlayTitle => 'نمایش تلفظ (IPA)';

  @override
  String get settingsTranscriptIpaOverlaySubtitle =>
      'IPA را زیر واژه‌ها نشان بده؛ برای پخش بزنید.';

  @override
  String get transcriptDisplaySettingsTitle => 'نمایش متن گفتار';

  @override
  String get transcriptIpaUnavailableHint => 'ابتدا تلفظ را تولید کنید.';

  @override
  String get transcriptKaraokeUnavailableHint =>
      'ابتدا زمان‌بندی واژه‌ها را تولید کنید.';

  @override
  String get transcriptKaraokeUnavailableRemoteHint =>
      'کارائوکه به زمان‌بندی واژه‌ها از یک فایل محلی نیاز دارد.';

  @override
  String get transcriptEnrichOwnedTitle => 'تولید زمان‌بندی واژه‌ها و تلفظ';

  @override
  String get transcriptEnrichOwnedSubtitle =>
      'از صدای این مورد استفاده می‌کند. پخش در دسترس می‌ماند.';

  @override
  String get transcriptEnrichYoutubeTitle => 'تولید تلفظ';

  @override
  String get transcriptEnrichYoutubeSubtitle =>
      'کارائوکه در دسترس نمی‌ماند. ویدیو دانلود نمی‌شود.';

  @override
  String get transcriptEnrichCancel => 'لغو تولید';

  @override
  String get transcriptEnrichRetry => 'تلاش دوباره برای تولید';

  @override
  String get transcriptEnrichFailed =>
      'تولید ممکن نشد. برای تلاش دوباره بزنید.';

  @override
  String get transcriptEnrichWorking => 'در حال تولید…';

  @override
  String transcriptEnrichProgress(int completed, int total) {
    return '$completed از $total';
  }

  @override
  String get settingsRecordingMicTitle => 'میکروفون';

  @override
  String settingsRecordingMicAuto(String label) {
    return 'خودکار · $label';
  }

  @override
  String get settingsRecordingMicAutoNoDevice => 'خودکار · پیش‌فرض سیستم';

  @override
  String get settingsRecordingMicAutoShort => 'خودکار';

  @override
  String get settingsRecordingMicEmpty => 'میکروفونی شناسایی نشد';

  @override
  String get settingsRecordingMicAutoOption =>
      'خودکار (رد کردن میکروفون‌های مجازی)';

  @override
  String get settingsRecordingMicDialogTitle => 'انتخاب میکروفون';

  @override
  String get shadowRecordingSilentWarning =>
      'سیگنالی از میکروفون دریافت نشد. تنظیمات ← ضبط را باز کنید و میکروفون دیگری انتخاب کنید.';

  @override
  String get shadowRecordingPlaybackFailed => 'پخش این برداشت ممکن نشد.';

  @override
  String shadowRecordingOverTarget(String seconds) {
    return '$seconds ثانیه بیش از هدف';
  }

  @override
  String shadowRecordingElapsedSemantics(String elapsed, String target) {
    return '$elapsed ثانیه از $target ثانیه هدف سپری شده';
  }

  @override
  String shadowRecordingElapsedCountdown(String elapsed, String target) {
    return '$elapsed ثانیه / $target ثانیه';
  }

  @override
  String shadowRecordingElapsedSeconds(String elapsed) {
    return '$elapsed ثانیه';
  }

  @override
  String get shadowRecordingFileNotFound => 'فایل ضبط پیدا نشد.';

  @override
  String get hotkeysTitle => 'میانبرهای صفحه‌کلید';

  @override
  String get hotkeysHintFooter =>
      'برای بازکردن این فهرست Shift+/ (?) را فشار دهید.';

  @override
  String get hotkeysCustomizedBadge => 'سفارشی';

  @override
  String get hotkeysSectionKeyboard => 'میانبرهای صفحه‌کلید';

  @override
  String get hotkeysResetBinding => 'بازنشانی';

  @override
  String get hotkeysResetAll => 'بازنشانی همه میانبرها';

  @override
  String get hotkeysResetAllConfirmTitle => 'همه میانبرها بازنشانی شوند؟';

  @override
  String get hotkeysResetAllConfirmMessage =>
      'این کار همه میانبرها را به ترکیب پیش‌فرض برمی‌گرداند. ترکیب‌های سفارشی قابل بازیابی نیستند.';

  @override
  String get hotkeysCaptureTitle => 'میانبر جدید را فشار دهید';

  @override
  String get hotkeysCaptureHint =>
      'یک ترکیب کلید فشار دهید. Escape لغو می‌کند.';

  @override
  String get hotkeysConflictError => 'این میانبر قبلاً استفاده شده است.';

  @override
  String get hotkeysScopeGlobal => 'سراسری';

  @override
  String get hotkeysScopePlayer => 'پخش‌کننده';

  @override
  String get hotkeysScopeLibrary => 'کتابخانه';

  @override
  String get hotkeysScopeModal => 'پنجره';

  @override
  String get hotkeysDescHelp => 'نمایش میانبرهای صفحه‌کلید';

  @override
  String get hotkeysDescSearch => 'بازکردن جست‌وجو';

  @override
  String get hotkeysDescSettings => 'بازکردن تنظیمات';

  @override
  String get hotkeysDescCraft => 'بازکردن Craft';

  @override
  String get hotkeysDescTogglePlay => 'پخش / توقف';

  @override
  String get hotkeysDescToggleExpand => 'باز و بسته کردن پخش‌کننده';

  @override
  String get hotkeysDescToggleFullscreen => 'تغییر تمام‌صفحه';

  @override
  String get hotkeysDescPrevLine => 'پخش خط قبلی';

  @override
  String get hotkeysDescNextLine => 'پخش خط بعدی';

  @override
  String get hotkeysDescReplayLine => 'پخش دوباره خط جاری';

  @override
  String get hotkeysDescToggleEchoMode => 'تغییر حالت پژواک';

  @override
  String get hotkeysDescToggleBlurPractice => 'دیکته (پنهان‌کردن متن)';

  @override
  String get hotkeysDescToggleRecording => 'شروع/توقف ضبط';

  @override
  String get hotkeysDescToggleAssessment => 'نمایش/پنهان‌کردن ارزیابی تلفظ';

  @override
  String get hotkeysDescTogglePitchContour => 'نمایش/پنهان‌کردن منحنی زیروبمی';

  @override
  String get hotkeysDescPlayRecording => 'پخش/توقف ضبط';

  @override
  String get hotkeysDescSlowDown => 'کندکردن سرعت پخش';

  @override
  String get hotkeysDescSpeedUp => 'تندکردن سرعت پخش';

  @override
  String get hotkeysDescExpandEchoBackward => 'افزودن خط بالایی به حلقه';

  @override
  String get hotkeysDescExpandEchoForward => 'افزودن خط پایینی به حلقه';

  @override
  String get hotkeysDescShrinkEchoBackward => 'حذف اولین خط حلقه';

  @override
  String get hotkeysDescShrinkEchoForward => 'حذف آخرین خط حلقه';

  @override
  String get hotkeysDescLibrarySearch => 'تمرکز روی جست‌وجو';

  @override
  String get hotkeysDescCloseModal => 'بستن لایه، خروج از تمام‌صفحه یا لغو ضبط';

  @override
  String get assessmentTitle => 'ارزیابی تلفظ';

  @override
  String get assessmentDescription => 'امتیازدهی دقیق برای خواندن شما.';

  @override
  String get assessmentRun => 'اجرای ارزیابی تلفظ';

  @override
  String get assessmentView => 'مشاهده ارزیابی تلفظ';

  @override
  String get assessmentReassess => 'ارزیابی دوباره';

  @override
  String get assessmentScoring => 'امتیازدهی…';

  @override
  String get assessmentScoreAction => 'امتیاز';

  @override
  String get assessmentOverallScore => 'امتیاز کلی';

  @override
  String get assessmentAccuracy => 'دقت';

  @override
  String get assessmentCompleteness => 'کامل‌بودن';

  @override
  String get assessmentFluency => 'روانی';

  @override
  String get assessmentProsody => 'آهنگ گفتار';

  @override
  String get assessmentPronunciationAnalysis => 'تحلیل تلفظ';

  @override
  String get assessmentAccuracyScore => 'امتیاز دقت';

  @override
  String get assessmentSyllables => 'هجاها';

  @override
  String get assessmentPhonemes => 'واج‌ها';

  @override
  String get assessmentNoRecording => 'فایل ضبط موجود نیست یا خالی است.';

  @override
  String get assessmentNoResultSummary =>
      'برای این برداشت امتیاز مفصلی در دسترس نیست.';

  @override
  String assessmentRunFailed(String reason) {
    return 'اجرای ارزیابی ممکن نشد: $reason';
  }

  @override
  String get assessmentErrorTypeOmission => 'حذف';

  @override
  String get assessmentErrorTypeInsertion => 'افزودن';

  @override
  String get assessmentErrorTypeMispronunciation => 'تلفظ نادرست';

  @override
  String get assessmentErrorTypeUnexpectedBreak => 'وقفه نابجا';

  @override
  String get assessmentErrorTypeMissingBreak => 'وقفه ازدست‌رفته';

  @override
  String get assessmentErrorTypeMonotone => 'یکنواخت';

  @override
  String get assessmentErrorTypeCorrect => 'درست';

  @override
  String get assessmentErrorExplOmission =>
      'این واژه انتظار می‌رفت اما تشخیص داده نشد.';

  @override
  String get assessmentErrorExplInsertion =>
      'واژه اضافه‌ای تشخیص داده شد که در مرجع نبود.';

  @override
  String get assessmentErrorExplMispronunciation =>
      'این واژه احتمالاً نادرست تلفظ شده است.';

  @override
  String get assessmentErrorExplUnexpectedBreak =>
      'وقفه نابجایی پیش از این واژه تشخیص داده شد.';

  @override
  String get assessmentErrorExplMissingBreak =>
      'وقفه مورد انتظار پیش از این واژه تشخیص داده نشد.';

  @override
  String get assessmentErrorExplMonotone =>
      'تغییر زیروبمی کمتر از حد انتظار بود.';

  @override
  String get assessmentErrorExplCorrect =>
      'هیچ مشکلی برای این واژه تشخیص داده نشد.';

  @override
  String get assessmentEmptyReference => 'متن مرجع خالی است.';

  @override
  String get assessmentInvalidStored => 'داده ارزیابی ذخیره‌شده خوانده نشد.';

  @override
  String get authSignInTitle => 'به Enjoy خوش آمدید';

  @override
  String get authSignInSubtitle =>
      'وارد شوید تا کتابخانه‌تان همگام شود، پیشرفت یادگیری پیگیری شود و از همان‌جا که رها کردید ادامه دهید.';

  @override
  String get authBrandHeadline => 'اول صدای اصلی. بعد صدای شما.';

  @override
  String get authBrandBody =>
      'خط‌به‌خط گوش کنید، هر جمله را بازگو کنید و بشنوید چقدر نزدیک هستید.';

  @override
  String get authSignInCta => 'ادامه';

  @override
  String get authContinueWithGoogle => 'ادامه با Google';

  @override
  String get authContinueWithApple => 'ادامه با Apple';

  @override
  String get authContinueWithEmail => 'ادامه با ایمیل';

  @override
  String get authOtherSignInOptions => 'گزینه‌های دیگر ورود';

  @override
  String get authOrDivider => 'یا';

  @override
  String get authEmailPrompt => 'کد یکبارمصرف به ایمیل شما ارسال می‌شود.';

  @override
  String get authEmailLabel => 'ایمیل';

  @override
  String get authEmailInvalid => 'یک نشانی ایمیل معتبر وارد کنید.';

  @override
  String get authSendOtp => 'ارسال کد';

  @override
  String get authOtpTitle => 'کد تأیید را وارد کنید';

  @override
  String authOtpSentTo(String email) {
    return 'کد به $email ارسال شد';
  }

  @override
  String get authOtpLabel => 'کد ۶ رقمی';

  @override
  String get authOtpInputSemantics => 'گذرواژه یکبارمصرف';

  @override
  String get authVerifyOtp => 'تأیید';

  @override
  String get authOtpResend => 'ارسال دوباره کد';

  @override
  String authOtpResendIn(int seconds) {
    return 'ارسال دوباره تا $seconds ثانیه';
  }

  @override
  String get authChangeEmail => 'تغییر ایمیل';

  @override
  String get authOtpResumeTitle => 'تکمیل ورود';

  @override
  String authOtpResumeSubtitle(String email) {
    return 'کد تأیید ارسال‌شده به $email را وارد کنید';
  }

  @override
  String get authOtpResumeAction => 'ادامه تأیید';

  @override
  String get authWebSignInWaiting => 'ورود را در مرورگر کامل کنید…';

  @override
  String get authWaitingForApproval => 'در حال تکمیل ورود…';

  @override
  String get authCancel => 'لغو';

  @override
  String get authSignedInSuccess => 'با موفقیت وارد شدید';

  @override
  String get authReloadSignInPage => 'بارگذاری دوباره صفحه ورود';

  @override
  String get authOpenInSystemBrowser => 'بازکردن در مرورگر سیستم';

  @override
  String get authSignOut => 'خروج';

  @override
  String get profileTitle => 'نمایه';

  @override
  String get profileRefreshTooltip => 'تازه‌سازی نمایه';

  @override
  String get profileFieldName => 'نام کاربری';

  @override
  String get profileFieldEmail => 'ایمیل';

  @override
  String get profileFieldEnjoyId => 'شناسه Enjoy';

  @override
  String get profileFieldMixinId => 'شناسه Mixin';

  @override
  String get profileMixinNotLinked => 'پیوند نشده';

  @override
  String get profileEditTitle => 'ویرایش نمایه';

  @override
  String get profileEditEntry => 'ویرایش نمایه';

  @override
  String get profileEditEntryHint => 'نام کاربری، تصویر نمایه و شناسه‌های حساب';

  @override
  String get profileChangeAvatar => 'تغییر تصویر نمایه';

  @override
  String get profileAvatarTooLarge => 'تصویر نمایه باید ۲ مگابایت یا کمتر باشد';

  @override
  String get profileAvatarUnsupportedType =>
      'تصویر نمایه باید JPEG، PNG یا WebP باشد';

  @override
  String get profileAvatarEmpty => 'تصویری برای بارگذاری انتخاب کنید';

  @override
  String get profileAvatarUploadFailed =>
      'بارگذاری تصویر نمایه ممکن نشد. دوباره تلاش کنید.';

  @override
  String get profileCopied => 'کپی شد';

  @override
  String get profileFieldGoal => 'هدف روزانه (دقیقه)';

  @override
  String get profileFieldLearningLanguage => 'زبان یادگیری';

  @override
  String get profileFieldNativeLanguage => 'زبان مادری';

  @override
  String get profileFieldRequired => 'الزامی';

  @override
  String get profileSave => 'ذخیره';

  @override
  String get profileSaveSuccess => 'نمایه ذخیره شد';

  @override
  String get profileSubscriptionFree => 'رایگان';

  @override
  String get profileSubscriptionPro => 'Pro';

  @override
  String profileCreditsAvailable(String available, String limit) {
    return 'اعتبار امروز: $available / $limit';
  }

  @override
  String get profileStatTodayTitle => 'امروز';

  @override
  String get profileStatWeekTitle => 'این هفته';

  @override
  String get profileStatMonthTitle => 'این ماه';

  @override
  String get profileSectionPractice => 'تمرین';

  @override
  String get profileSectionPracticeHint => 'زمان تمرین همگام‌شده از حساب شما';

  @override
  String get profileCreditsUsageTile => 'مصرف اعتبار';

  @override
  String get profileCreditsUsageSubtitle =>
      'مصرف اعتبار هوش مصنوعی را از حساب خود ببینید';

  @override
  String get profileSectionAccount => 'حساب';

  @override
  String get profileSectionAccountHint => 'اعتبار روزانه و تاریخچه مصرف';

  @override
  String get profileSectionPreferences => 'ترجیحات';

  @override
  String get profileSectionPreferencesHint => 'هدف روزانه و تنظیمات زبان';

  @override
  String get profileSignOutConfirmTitle => 'خارج می‌شوید؟';

  @override
  String get profileSignOutConfirmMessage =>
      'برای همگام‌سازی و استفاده از قابلیت‌های هوش مصنوعی باید دوباره وارد شوید.';

  @override
  String get profileSubscriptionTile => 'اشتراک';

  @override
  String get profileSubscriptionSubtitle =>
      'طرح خود را ببینید و به Pro ارتقا دهید';

  @override
  String get subscriptionTitle => 'اشتراک';

  @override
  String get subscriptionDescription =>
      'طرح اشتراک و مزایای Pro خود را مدیریت کنید.';

  @override
  String get subscriptionErrorLoading => 'بارگذاری وضعیت اشتراک ناموفق بود';

  @override
  String get subscriptionStatusCardTitle => 'وضعیت اشتراک';

  @override
  String get subscriptionCurrentPlan => 'طرح فعلی';

  @override
  String get subscriptionStatusTier => 'سطح';

  @override
  String get subscriptionStatusActive => 'وضعیت';

  @override
  String get subscriptionActive => 'فعال';

  @override
  String get subscriptionInactive => 'غیرفعال';

  @override
  String get subscriptionStatusExpiration => 'انقضا';

  @override
  String get subscriptionNeverExpires => 'هرگز منقضی نمی‌شود';

  @override
  String subscriptionExpiresOn(String date) {
    return 'انقضا در $date';
  }

  @override
  String get subscriptionStatusCreditsLimit => 'سقف اعتبار روزانه';

  @override
  String subscriptionDailyCredits(String count) {
    return '$count اعتبار';
  }

  @override
  String get subscriptionTierComparisonTitle => 'طرح خود را انتخاب کنید';

  @override
  String get subscriptionTierFreeName => 'رایگان';

  @override
  String get subscriptionTierFreeDescription => 'مناسب استفاده سبک';

  @override
  String get subscriptionTierFreePrice => 'رایگان';

  @override
  String get subscriptionTierFreeDailyCredits => '۱٬۰۰۰ اعتبار در روز';

  @override
  String get subscriptionTierLiteName => 'Lite';

  @override
  String get subscriptionTierLiteDescription => 'برای زبان‌آموزان روزانه';

  @override
  String get subscriptionTierLitePrice => '۱٫۹۹ دلار در ماه';

  @override
  String get subscriptionTierLiteDailyCredits =>
      '۱۲٬۰۰۰ اعتبار در روز (۱۲× رایگان)';

  @override
  String get subscriptionTierProName => 'Pro';

  @override
  String get subscriptionTierProDescription => 'برای زبان‌آموزان جدی';

  @override
  String get subscriptionTierProPrice => '۹٫۹۹ دلار در ماه';

  @override
  String get subscriptionTierProDailyCredits =>
      '۶۰٬۰۰۰ اعتبار در روز (۶۰× رایگان)';

  @override
  String get subscriptionFeatureTranslation => 'ترجمه';

  @override
  String get subscriptionFeatureSmartTranslation => 'ترجمه هوشمند';

  @override
  String get subscriptionFeatureDictionary => 'فرهنگ لغت';

  @override
  String get subscriptionFeatureAsr => 'تشخیص گفتار';

  @override
  String get subscriptionFeatureTts => 'ساخت گفتار';

  @override
  String get subscriptionFeatureAssessment => 'ارزیابی تلفظ';

  @override
  String get subscriptionFeaturePaidFlashcards => 'دانلود فلش‌کارت واژگان';

  @override
  String get subscriptionFeaturePaidMoreComing => 'قابلیت‌های بیشتر در راه است';

  @override
  String get subscriptionUpgrade => 'ارتقا به Pro';

  @override
  String get subscriptionUpgradeShort => 'ارتقا';

  @override
  String get subscriptionRecommendedPlan => 'پیشنهادی';

  @override
  String get subscriptionExtend => 'تمدید اشتراک';

  @override
  String get subscriptionPurchaseTitle => 'خرید اشتراک Pro';

  @override
  String get subscriptionPurchaseSelectDuration => 'انتخاب مدت';

  @override
  String get subscriptionPurchaseDuration => 'مدت';

  @override
  String get subscriptionPurchaseOneMonth => '۱ ماه';

  @override
  String get subscriptionPurchaseOneSeason => '۱ فصل';

  @override
  String get subscriptionPurchaseOneYear => '۱ سال';

  @override
  String get subscriptionPurchaseCustomDuration => 'سفارشی';

  @override
  String get subscriptionPurchaseCustomMonthsLabel => 'تعداد ماه‌ها';

  @override
  String get subscriptionPurchaseCustomMonthsHint => '۱ تا ۱۲';

  @override
  String get subscriptionPurchaseCustomMonthsHelper =>
      'بین ۱ تا ۱۲ ماه وارد کنید';

  @override
  String subscriptionPurchaseMonths(int count) {
    return '$count ماه';
  }

  @override
  String get subscriptionPurchasePaymentMethod => 'روش پرداخت';

  @override
  String get subscriptionProcessorStripe => 'Stripe';

  @override
  String get subscriptionProcessorMixin => 'ارز دیجیتال';

  @override
  String get subscriptionPaymentMethodCard => 'کارت';

  @override
  String get subscriptionPaymentMethodWechat => 'WeChat';

  @override
  String get subscriptionPaymentMethodAlipay => 'Alipay';

  @override
  String get subscriptionPaymentMethodGooglePay => 'Google Pay';

  @override
  String get subscriptionPaymentMethodUsdt => 'USDT';

  @override
  String get subscriptionPaymentMethodUsdc => 'USDC';

  @override
  String get subscriptionPaymentMethodBtc => 'BTC';

  @override
  String get subscriptionPaymentMethodEth => 'ETH';

  @override
  String get subscriptionPaymentMethodDoge => 'Doge';

  @override
  String get subscriptionPaymentMethodAndMore => 'و بیشتر';

  @override
  String get subscriptionTotalPriceLabel => 'مجموع';

  @override
  String subscriptionTotalPrice(String amount) {
    return '$amount دلار';
  }

  @override
  String get subscriptionContinueToPayment => 'ادامه به پرداخت';

  @override
  String get subscriptionRedirectingToPayment => 'هدایت به درگاه پرداخت…';

  @override
  String get subscriptionPaymentUrlMissing => 'نشانی پرداخت در دسترس نیست';

  @override
  String get subscriptionPaymentLaunchFailed => 'بازکردن صفحه پرداخت ممکن نشد';

  @override
  String get subscriptionPurchaseFailed => 'خرید ناموفق بود';

  @override
  String get subscriptionMobilePurchaseTitle => 'خرید درون‌برنامه‌ای به‌زودی';

  @override
  String get subscriptionMobilePurchaseMessage =>
      'خرید درون‌برنامه‌ای در iOS و Android هنوز در دسترس نیست. اگر از وب یا نسخه دسکتاپ Pro دارید، وضعیت شما در بالا نمایش داده می‌شود.';

  @override
  String get subscriptionCreditsLimitMessage =>
      'سقف اعتبار هوش مصنوعی رسید. برای سقف بالاتر ارتقا دهید.';

  @override
  String get subscriptionViewPlans => 'دیدن طرح‌ها';

  @override
  String get subscriptionUpgradedToPro => 'اکنون Pro هستید — لذت ببرید!';

  @override
  String get subscriptionVerifyingUpgrade => 'در حال بررسی ارتقای شما…';

  @override
  String get subscriptionVerifyTimeout =>
      'هنوز ارتقای شما تأیید نشد — در پس‌زمینه بررسی را ادامه می‌دهیم.';

  @override
  String get creditsUsageTitle => 'مصرف اعتبار';

  @override
  String get creditsUsageDescription =>
      'سوابق بررسی اعتبار روی کارگر Enjoy AI (تاریخ‌های UTC).';

  @override
  String get creditsUsageStartDate => 'تاریخ شروع';

  @override
  String get creditsUsageEndDate => 'تاریخ پایان';

  @override
  String get creditsUsageServiceType => 'سرویس';

  @override
  String get creditsUsageClearFilters => 'پاک‌کردن فیلترها';

  @override
  String get creditsUsageError => 'بارگذاری مصرف ممکن نشد';

  @override
  String get creditsUsageErrorDescription =>
      'شبکه و نشانی پایه API هوش مصنوعی را در تنظیمات بررسی کنید.';

  @override
  String get creditsUsageRetry => 'تلاش دوباره';

  @override
  String get creditsUsageNoRecords => 'سابقه‌ای نیست';

  @override
  String get creditsUsageNoRecordsWithFilters =>
      'تغییر یا پاک‌کردن فیلترها را امتحان کنید.';

  @override
  String get creditsUsageNoRecordsDescription =>
      'مصرف پس از استفاده از قابلیت‌های هوش مصنوعی در حالت ورود، اینجا نمایش داده می‌شود.';

  @override
  String get creditsUsageTableDate => 'تاریخ';

  @override
  String get creditsUsageTableTime => 'زمان';

  @override
  String get creditsUsageTableService => 'سرویس';

  @override
  String get creditsUsageTableTier => 'سطح';

  @override
  String get creditsUsageTableRequired => 'موردنیاز';

  @override
  String get creditsUsageTableUsedBefore => 'مصرف قبلی';

  @override
  String get creditsUsageTableUsedAfter => 'مصرف بعدی';

  @override
  String get creditsUsageTableStatus => 'وضعیت';

  @override
  String get creditsUsageAllowed => 'مجاز';

  @override
  String get creditsUsageDenied => 'ردشده';

  @override
  String creditsUsagePageInfo(int page) {
    return 'صفحه $page';
  }

  @override
  String creditsUsageTotalRecords(int count) {
    return '$count نمایش داده شد';
  }

  @override
  String get creditsUsagePrevious => 'قبلی';

  @override
  String get creditsUsageNext => 'بعدی';

  @override
  String get creditsServiceTypeAll => 'همه';

  @override
  String get creditsServiceTypeTts => 'TTS';

  @override
  String get creditsServiceTypeAsr => 'ASR';

  @override
  String get creditsServiceTypeTranslation => 'ترجمه';

  @override
  String get creditsServiceTypeLlm => 'LLM';

  @override
  String get creditsServiceTypeAssessment => 'ارزیابی';

  @override
  String get settingsSectionSyncHint =>
      'صف بارگذاری، وضعیت آفلاین و همگام‌سازی دستی';

  @override
  String get settingsSectionAppearanceLanguageHint =>
      'پوسته و زبان‌هایی که می‌خوانید، یاد می‌گیرید و صحبت می‌کنید';

  @override
  String get hotkeysSectionKeyboardHint => 'مرجع و سفارشی‌سازی میانبرها';

  @override
  String get settingsSectionAdvancedHint => 'نقاط پایانی API و کلیدهای آزمایشی';

  @override
  String get settingsSectionDeveloperHint => 'عیب‌یابی و ابزارهای داخلی';

  @override
  String get settingsSectionAboutHint => 'نسخه، مجوزها و پیوندها';

  @override
  String get settingsSectionSync => 'همگام‌سازی ابری';

  @override
  String get syncSettingsTileTitle => 'وضعیت همگام‌سازی';

  @override
  String get syncSettingsTileSubtitleSignedOut =>
      'برای همگام‌سازی کتابخانه و ضبط‌ها وارد شوید';

  @override
  String get syncSettingsTileSubtitleUpToDate => 'به‌روز است';

  @override
  String syncSettingsTileSubtitleCounts(int retryable, int failed) {
    return '$retryable در انتظار · $failed ناموفق';
  }

  @override
  String get syncScreenTitle => 'وضعیت همگام‌سازی';

  @override
  String get syncScreenLastSyncLabel => 'آخرین همگام‌سازی موفق';

  @override
  String get syncScreenLastSyncNever => 'هرگز';

  @override
  String get syncScreenStatRetryable => 'در انتظار بارگذاری';

  @override
  String get syncScreenStatFailed => 'ناموفق دائمی';

  @override
  String get syncScreenSyncNow => 'همگام‌سازی اکنون';

  @override
  String get syncScreenRetryFailed => 'تلاش دوباره برای موارد ناموفق';

  @override
  String get syncScreenRepullVocabulary => 'دریافت دوباره واژگان';

  @override
  String get syncScreenSignedOutBody =>
      'با حساب Enjoy خود وارد شوید تا فراداده بین دستگاه‌ها همگام شود.';

  @override
  String get syncScreenGoSignIn => 'ورود';

  @override
  String get cloudScreenTitle => 'ابر';

  @override
  String get cloudTabAudio => 'صوتی';

  @override
  String get cloudTabVideo => 'تصویری';

  @override
  String get cloudSignedOutBody =>
      'برای مرور رسانه‌های ذخیره‌شده در حساب Enjoy خود وارد شوید.';

  @override
  String get cloudAddToLibrary => 'افزودن به کتابخانه';

  @override
  String get cloudAlreadyInLibrary => 'از قبل در کتابخانه';

  @override
  String get cloudAddedToLibrary => 'به کتابخانه محلی شما افزوده شد.';

  @override
  String get cloudEmpty => 'هیچ موردی در این فهرست نیست.';

  @override
  String get cloudHasMediaUrlHint =>
      'هنگام بازکردن از نشانی ذخیره‌شده شما پخش می‌شود.';

  @override
  String get cloudNoMediaUrlHint =>
      'نشانی فایل از راه دور نیست — هنگام بازکردن این مورد، در پخش‌کننده از «یافتن فایل» استفاده کنید.';

  @override
  String get cloudRefreshTooltip => 'تازه‌سازی این زبانه';

  @override
  String get cloudAddToLibraryTooltip => 'افزودن به کتابخانه';

  @override
  String get cloudEmptyAudioTitle => 'هنوز صدای ابری نیست';

  @override
  String get cloudEmptyAudioSubtitle =>
      'مواردی که در حالت ورود ذخیره کنید اینجا نمایش داده می‌شوند.';

  @override
  String get cloudEmptyVideoTitle => 'هنوز ویدیوی ابری نیست';

  @override
  String get cloudEmptyVideoSubtitle =>
      'مواردی که در حالت ورود ذخیره کنید اینجا نمایش داده می‌شوند.';

  @override
  String get syncSnackSuccess => 'همگام‌سازی با موفقیت پایان یافت.';

  @override
  String syncSnackIssues(int synced, int failed) {
    return 'همگام‌سازی پایان یافت: $synced موفق، $failed ناموفق.';
  }

  @override
  String get syncQueueDetails => 'جزئیات صف';

  @override
  String get syncQueueEmpty => 'چیزی در صف نیست.';

  @override
  String get settingsSectionAdvanced => 'پیشرفته';

  @override
  String get settingsApiBaseUrl => 'نشانی پایه API';

  @override
  String get settingsApiBaseUrlHint => 'نمونه: https://enjoy.bot';

  @override
  String get settingsApiBaseUrlSave => 'ذخیره نشانی API';

  @override
  String get settingsAiApiBaseUrl => 'نشانی پایه API هوش مصنوعی';

  @override
  String get settingsAiApiBaseUrlHint => 'نمونه: https://enjoy.bot';

  @override
  String get settingsAiApiBaseUrlSave => 'ذخیره نشانی API هوش مصنوعی';

  @override
  String get settingsAiApiBaseUrlUseDefault => 'استفاده از نشانی API';

  @override
  String get settingsAiApiBaseUrlCleared =>
      'API هوش مصنوعی اکنون از نشانی API اصلی پیروی می‌کند.';

  @override
  String get settingsAccountSignedOut => 'وارد نشده‌اید';

  @override
  String get settingsAccountOpenProfile => 'بازکردن نمایه';

  @override
  String sidebarPlanSubtitle(String tier) {
    return 'طرح $tier';
  }

  @override
  String get settingsAccountSignIn => 'ورود';

  @override
  String get errorNetwork => 'خطای شبکه';

  @override
  String get errorUnauthorized => 'نشست منقضی شد — دوباره وارد شوید';

  @override
  String get communityActivity => 'فعالیت جامعه';

  @override
  String get communityToday => 'جامعه امروز';

  @override
  String get homeRecordingsToday => 'ضبط‌ها';

  @override
  String get homePracticeTime => 'زمان تمرین';

  @override
  String get homeActiveLearners => 'زبان‌آموزان فعال';

  @override
  String homePeopleLearning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نفر در حال یادگیری',
      one: '$count نفر در حال یادگیری',
    );
    return '$_temp0';
  }

  @override
  String get homeNoActiveUsers => 'کاربر فعالی نیست';

  @override
  String get homeTodaysGoal => 'هدف امروز';

  @override
  String get homeMinutes => 'دقیقه';

  @override
  String get homeCompleted => 'تکمیل شد';

  @override
  String get homeGoalCompleted => 'هدف کامل شد! عالی بود!';

  @override
  String get homeGoalAlmostThere => 'تقریباً رسیدید! ادامه دهید!';

  @override
  String get homeGoalHalfway => 'نیمه راه! می‌توانید!';

  @override
  String get homeGoalGoodStart => 'شروع خوبی بود! به تمرین ادامه دهید!';

  @override
  String get homeGoalJustStarted => 'تازه شروع کردید! هر دقیقه مهم است!';

  @override
  String get homeGoalStartNow => 'همین حالا تمرین را شروع کنید!';

  @override
  String get mediaLocateTitle => 'یافتن فایل رسانه';

  @override
  String get mediaLocateBody =>
      'این مورد روی دستگاه دیگری افزوده شده است. همان فایل را روی این رایانه انتخاب کنید. با اثر انگشت امن بررسی می‌کنیم که با کتابخانه شما مطابقت دارد.';

  @override
  String get mediaLocateChooseFile => 'انتخاب فایل';

  @override
  String get mediaLocateHashMismatch =>
      'این فایل با این مورد مطابقت ندارد. مطمئن شوید فایل درست را انتخاب کرده‌اید.';

  @override
  String mediaLocateExpectedSize(String sizeLabel) {
    return 'اندازه مورد انتظار: $sizeLabel';
  }

  @override
  String get mediaLocateSizeUnknown => 'اندازه مورد انتظار: نامشخص';

  @override
  String get libraryDeleteMediaTitle => 'از کتابخانه حذف شود؟';

  @override
  String libraryDeleteMediaMessage(String title) {
    return '«$title» از این دستگاه حذف می‌شود. این کار قابل بازگشت نیست.';
  }

  @override
  String get libraryDeleteMediaTooltip => 'حذف از کتابخانه';

  @override
  String get libraryMediaDeleted => 'از کتابخانه حذف شد.';

  @override
  String get libraryDeleteMediaFailed => 'حذف این مورد ممکن نشد.';

  @override
  String get cloudSyncBadgeSynced => 'همگام‌شده با ابر';

  @override
  String get cloudSyncBadgePending => 'در انتظار همگام‌سازی';

  @override
  String get cloudSyncBadgeLocalOnly => 'فقط محلی';

  @override
  String get settingsSectionDeveloper => 'توسعه‌دهنده';

  @override
  String get settingsAiPlaygroundTileTitle => 'زمین بازی هوش مصنوعی';

  @override
  String get settingsAiPlaygroundTileSubtitle =>
      'آزمایش APIهای ASR، گفت‌وگو، ترجمه و فرهنگ لغت';

  @override
  String get aiPlaygroundTitle => 'زمین بازی هوش مصنوعی';

  @override
  String get aiPlaygroundIntro =>
      'قابلیت‌های هوش مصنوعی را با ابر Enjoy یا اعتبارنامه BYOK خود از تنظیمات ← ارائه‌دهندگان هوش مصنوعی آزمایش کنید. ترجمه و فرهنگ لغت از ارائه‌دهنده مدل زبانی پیروی می‌کنند.';

  @override
  String get aiPlaygroundActiveProviders => 'ارائه‌دهندگان فعال';

  @override
  String aiPlaygroundProviderByokDetail(String detail) {
    return 'BYOK · $detail';
  }

  @override
  String get aiPlaygroundPickAudio => 'انتخاب فایل صوتی';

  @override
  String get aiPlaygroundTranscribe => 'رونویسی';

  @override
  String get aiPlaygroundChatSystem => 'نقش سیستم (اختیاری)';

  @override
  String get aiPlaygroundChatUser => 'پیام کاربر';

  @override
  String get aiPlaygroundSendChat => 'ارسال گفت‌وگو';

  @override
  String get aiPlaygroundTranslateSource => 'زبان مبدأ';

  @override
  String get aiPlaygroundTranslateTarget => 'زبان مقصد';

  @override
  String get aiPlaygroundTranslateText => 'متن برای ترجمه';

  @override
  String get aiPlaygroundTranslate => 'ترجمه';

  @override
  String get aiPlaygroundDictWord => 'واژه';

  @override
  String get aiPlaygroundDictSource => 'زبان مبدأ';

  @override
  String get aiPlaygroundDictTarget => 'زبان مقصد';

  @override
  String get aiPlaygroundDictLookup => 'جست‌وجو در فرهنگ لغت';

  @override
  String get aiPlaygroundAssessmentReference => 'متن مرجع (آنچه گفتید)';

  @override
  String get aiPlaygroundAssessmentLanguage => 'زبان (مثلاً en، en-US)';

  @override
  String get aiPlaygroundAssess => 'اجرای ارزیابی تلفظ';

  @override
  String get aiPlaygroundAssessmentTtsNote =>
      'TTS در Enjoy هنوز متصل نیست؛ برای ساخت گفتار، BYOK مربوط به TTS را در ارائه‌دهندگان هوش مصنوعی تنظیم کنید. ارزیابی از ارائه‌دهنده نشان داده‌شده در بالا استفاده می‌کند.';

  @override
  String get aiPlaygroundOutput => 'خروجی';

  @override
  String get aiPlaygroundClearOutput => 'پاک‌کردن خروجی';

  @override
  String get aiPlaygroundSectionAsr => 'ASR';

  @override
  String get aiPlaygroundSectionChat => 'گفت‌وگو';

  @override
  String get aiPlaygroundSectionTranslation => 'ترجمه';

  @override
  String get aiPlaygroundSectionDictionary => 'فرهنگ لغت';

  @override
  String get aiPlaygroundSectionTtsAssessment => 'TTS / ارزیابی';

  @override
  String get youtubePasteFromClipboard => 'جای‌گذاری';

  @override
  String get settingsSubtitle =>
      'Enjoy را متناسب با روش مطالعه خود تنظیم کنید.';

  @override
  String get settingsAuthLoadFailed =>
      'حساب شما تازه‌سازی نشد. اتصال را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get settingsSectionAppearanceLanguage => 'ظاهر و زبان';

  @override
  String get settingsAppearanceTheme => 'پوسته';

  @override
  String get settingsAppearanceThemeValue => 'تیره · سینمایی';

  @override
  String get settingsAppearanceThemeSystem => 'سیستم';

  @override
  String get settingsAppearanceThemeLight => 'روشن';

  @override
  String get settingsAppearanceThemeDark => 'تیره';

  @override
  String get settingsAppearanceDisplayLanguage => 'زبان رابط';

  @override
  String get settingsAppearanceLearningLanguage => 'زبان یادگیری';

  @override
  String get settingsAppearanceNativeLanguage => 'زبان مادری';

  @override
  String get settingsAppearanceSyncedFromProfile =>
      'همگام‌شده از نمایه حساب شما';

  @override
  String get settingsLanguageSubtitleSignedIn =>
      'در حالت آنلاین، نمایه Enjoy شما هم به‌روز می‌شود.';

  @override
  String get settingsLanguageSubtitleDeviceOnly =>
      'تا زمان ورود، روی این دستگاه ذخیره می‌شود.';

  @override
  String get settingsNativeLanguageGateSubtitle =>
      'برای زبان یادگیری شما فقط یک زبان مادری در دسترس است.';

  @override
  String get settingsLanguageOptionEnUs => 'انگلیسی (آمریکا)';

  @override
  String get settingsLanguageOptionEnGb => 'انگلیسی (بریتانیا)';

  @override
  String get settingsLanguageOptionJaJp => 'ژاپنی';

  @override
  String get settingsLanguageOptionKoKr => 'کره‌ای';

  @override
  String get settingsLanguageOptionEsEs => 'اسپانیایی (اسپانیا)';

  @override
  String get settingsLanguageOptionEsMx => 'اسپانیایی (مکزیک)';

  @override
  String get settingsLanguageOptionFrFr => 'فرانسوی (فرانسه)';

  @override
  String get settingsLanguageOptionFrCa => 'فرانسوی (کانادا)';

  @override
  String get settingsLanguageOptionZhCn => 'چینی (ساده‌شده)';

  @override
  String get settingsLanguageOptionNbNo => 'نروژی (بوکمال)';

  @override
  String get settingsLanguageOptionFa => 'فارسی';

  @override
  String get settingsLearningLanguageSubtitle =>
      'پیش‌فرض برای پیشنهادهای کاوش و واردکردن.';

  @override
  String get settingsLanguagePickerTitleLearning => 'زبان یادگیری';

  @override
  String get mediaLanguageUnknown => 'نامشخص';

  @override
  String get mediaLanguagePickerTitle => 'زبان محتوا';

  @override
  String get mediaEditLanguage => 'ویرایش زبان';

  @override
  String get mediaLanguageUpdated => 'زبان به‌روزرسانی شد.';

  @override
  String get mediaLanguageUpdateFailed => 'به‌روزرسانی زبان ممکن نشد.';

  @override
  String get mediaEditDetails => 'ویرایش مشخصات';

  @override
  String get mediaDetailsTitleLabel => 'عنوان';

  @override
  String get mediaDetailsSave => 'ذخیره';

  @override
  String get mediaDetailsUpdated => 'مشخصات به‌روزرسانی شد.';

  @override
  String get mediaDetailsUpdateFailed => 'به‌روزرسانی مشخصات ممکن نشد.';

  @override
  String get mediaDetailsMissing => 'این مورد دیگر در کتابخانه شما نیست.';

  @override
  String get assessmentUnavailableLanguage =>
      'ارزیابی تلفظ برای این زبان در دسترس نیست.';

  @override
  String get discoverLanguageFilterAll => 'همه زبان‌ها';

  @override
  String get discoverLanguageFilterLabel => 'زبان';

  @override
  String get settingsNativeMustDifferHint =>
      'باید با زبان یادگیری شما متفاوت باشد.';

  @override
  String get settingsLanguagePickerTitleDisplay => 'زبان رابط';

  @override
  String get settingsLanguagePickerTitleNative => 'زبان مادری';

  @override
  String get profileFieldDisplayLanguage => 'زبان رابط';

  @override
  String get profileLearningLanguageReadOnly =>
      'زبانی که یاد می‌گیرید را انتخاب کنید.';

  @override
  String get settingsKeyboardOpenCheatsheet => 'بازکردن برگه میانبرها';

  @override
  String get settingsKeyboardOpenCheatsheetSubtitle =>
      'مرور و سفارشی‌سازی همه میانبرها';

  @override
  String get settingsKeyboardCustomizeTitle => 'سفارشی‌سازی میانبرها';

  @override
  String hotkeysHelpSubtitle(String key) {
    return 'برای بازکردن این فهرست هر زمان $key را فشار دهید.';
  }

  @override
  String get hotkeysHelpSearchHint => 'جست‌وجو در میانبرها';

  @override
  String get hotkeysHelpEmpty => 'میانبری مطابقت ندارد';

  @override
  String get hotkeysHelpCustomize => 'سفارشی‌سازی میانبرها';

  @override
  String hotkeysSettingsSubtitle(String key) {
    return 'برای تغییر روی یک ردیف بزنید. هر زمان $key را فشار دهید.';
  }

  @override
  String get hotkeysFilterHint => 'فیلتر میانبرها';

  @override
  String get hotkeysResetTooltip => 'بازنشانی این میانبر';

  @override
  String get hotkeysEditTooltip => 'تغییر میانبر';

  @override
  String get settingsAboutMadeWithCare =>
      'با دقت برای زبان‌آموزان ساخته شده است.';

  @override
  String settingsAboutVersion(String version) {
    return 'نسخه $version';
  }

  @override
  String get settingsAboutOpenSourceTitle => 'متن‌باز';

  @override
  String get settingsAboutOpenSourceSubtitle => 'مشاهده کد منبع در GitHub';

  @override
  String get settingsAboutContactTitle => 'تماس با توسعه‌دهنده';

  @override
  String get settingsAboutContactSubtitle =>
      'بازخورد بفرستید یا اشکال را مستقیم گزارش کنید';

  @override
  String get settingsAboutContactEmailLabel => 'ایمیل';

  @override
  String get settingsAboutContactWeChatLabel => 'WeChat';

  @override
  String get settingsAboutContactMixinLabel => 'Mixin';

  @override
  String get settingsAboutContactCopiedEmail => 'ایمیل در کلیپ‌بورد کپی شد';

  @override
  String get settingsAboutContactCopiedWeChat =>
      'شناسه WeChat در کلیپ‌بورد کپی شد';

  @override
  String get settingsAboutContactCopiedMixin =>
      'شناسه Mixin در کلیپ‌بورد کپی شد';

  @override
  String get settingsDiagnosticsLoggingTitle => 'گزارش عیب‌یابی';

  @override
  String get settingsDiagnosticsLoggingSubtitle =>
      'ثبت جزئیات بیشتر برای مشکلات YouTube، همگام‌سازی و ورود';

  @override
  String get settingsDiagnosticsPrivacyNote =>
      'گزارش‌ها تا زمان خروجی‌سازی روی این دستگاه می‌مانند. توکن‌ها و کوکی‌ها پنهان می‌شوند.';

  @override
  String get settingsDiagnosticsExportTitle => 'خروجی گزارش عیب‌یابی';

  @override
  String get settingsDiagnosticsExportSubtitle =>
      'ذخیره فشرده گزارش‌های اخیر برای پشتیبانی';

  @override
  String get settingsDiagnosticsExportSuccess => 'گزارش عیب‌یابی ذخیره شد.';

  @override
  String get settingsDiagnosticsExportError => 'خروجی گزارش عیب‌یابی ممکن نشد.';

  @override
  String get settingsCheckForUpdatesTitle => 'بررسی به‌روزرسانی';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'ببینید نسخه جدیدتر دانلود مستقیم موجود است';

  @override
  String get updateAvailableTitle => 'به‌روزرسانی موجود است';

  @override
  String get updateAvailableBadgeSemantics => 'به‌روزرسانی موجود است';

  @override
  String get updateMandatoryTitle => 'به‌روزرسانی لازم است';

  @override
  String updateVersionLine(String current, String latest) {
    return 'نصب‌شده $current ← $latest';
  }

  @override
  String get updateNow => 'به‌روزرسانی اکنون';

  @override
  String get updateLater => 'بعداً';

  @override
  String get updateDismiss => 'رد کردن';

  @override
  String get updateCancel => 'لغو';

  @override
  String get updateRetry => 'تلاش دوباره';

  @override
  String get updatePreparing => 'آماده‌سازی دانلود…';

  @override
  String updateDownloading(int percent) {
    return 'دانلود به‌روزرسانی… $percent٪';
  }

  @override
  String get updateVerifying => 'بررسی دانلود…';

  @override
  String get updateOpeningInstaller => 'بازکردن نصب‌کننده…';

  @override
  String get updateErrorDownload =>
      'دانلود ناموفق بود. اتصال را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get updateErrorChecksum =>
      'فایل دانلودشده خراب است. دوباره تلاش کنید.';

  @override
  String get updateErrorPermission =>
      'مجوز نصب رد شد. در تنظیمات سیستم اجازه نصب از این برنامه را بدهید و دوباره تلاش کنید.';

  @override
  String get updateErrorAlreadyRunning =>
      'دانلود به‌روزرسانی از قبل در جریان است.';

  @override
  String get updateErrorInstallation =>
      'بازکردن نصب‌کننده ممکن نشد. دوباره تلاش کنید.';

  @override
  String get updateErrorGeneric => 'به‌روزرسانی ناموفق بود. دوباره تلاش کنید.';

  @override
  String get updateUpToDate => 'شما روی آخرین نسخه هستید.';

  @override
  String get updateCheckOffline =>
      'بررسی به‌روزرسانی ممکن نشد. اتصال را بررسی کنید.';

  @override
  String get updateStoreChannelHint =>
      'این ساخت از TestFlight یا Play Store است — به‌روزرسانی‌ها توسط فروشگاه انجام می‌شود.';

  @override
  String get lookupSheetTitle => 'جست‌وجو';

  @override
  String get lookupSectionTranslation => 'ترجمه';

  @override
  String get lookupSectionContextualTranslation => 'ترجمه بافتی';

  @override
  String get lookupSectionDictionary => 'تعریف';

  @override
  String get lookupLoading => 'در حال بارگذاری…';

  @override
  String get lookupErrorRetry => 'تلاش دوباره';

  @override
  String get lookupEmpty => 'نتیجه‌ای نیست.';

  @override
  String get lookupLemma => 'بن‌واژه';

  @override
  String get lookupIpa => 'IPA';

  @override
  String get lookupExamples => 'نمونه‌ها';

  @override
  String get lookupClose => 'بستن';

  @override
  String get lookupCopy => 'کپی';

  @override
  String get lookupCopySuccess => 'در کلیپ‌بورد کپی شد';

  @override
  String get lookupTapToExpand => 'برای بارگذاری باز کنید';

  @override
  String get lookupSourceLanguage => 'زبان مبدأ';

  @override
  String get lookupTargetLanguage => 'زبان مقصد';

  @override
  String get lookupSwapLanguages => 'جابه‌جایی زبان‌ها';

  @override
  String get lookupPickSourceTitle => 'انتخاب زبان مبدأ';

  @override
  String get lookupPickTargetTitle => 'انتخاب زبان مقصد';

  @override
  String get lookupRefresh => 'تازه‌سازی';

  @override
  String get lookupCloudRequiresSignIn =>
      'برای استفاده از فرهنگ لغت ابری، ترجمه و ترجمه بافتی، در تنظیمات وارد شوید.';

  @override
  String get lookupLanguageEnUs => 'انگلیسی';

  @override
  String get lookupLanguageEnGb => 'انگلیسی (بریتانیا)';

  @override
  String get lookupLanguageZhCn => '中文';

  @override
  String get lookupLanguageJaJp => '日本語';

  @override
  String get lookupLanguageKoKr => '한국어';

  @override
  String get lookupLanguageEsEs => 'Español (España)';

  @override
  String get lookupLanguageEsMx => 'Español (México)';

  @override
  String get lookupLanguageFrFr => 'Français (France)';

  @override
  String get lookupLanguageFrCa => 'Français (Canada)';

  @override
  String get lookupLanguageDeDe => 'Deutsch';

  @override
  String get lookupLanguageItIt => 'Italiano';

  @override
  String get lookupLanguagePtBr => 'Português (Brasil)';

  @override
  String get lookupLanguagePtPt => 'Português (Portugal)';

  @override
  String get lookupLanguageRuRu => 'Русский';

  @override
  String get lookupSourceResetToLearning =>
      'زبان مبدأ به پیش‌فرض یادگیری بازگشت';

  @override
  String lookupCreditsRemainingLabel(String n) {
    return '$n باقی‌مانده امروز';
  }

  @override
  String lookupCreditsRunningLowLabel(String n) {
    return 'تقریباً تمام شد — $n باقی‌مانده امروز';
  }

  @override
  String get vocabularyAddToVocabulary => 'افزودن به واژگان';

  @override
  String get vocabularyAddContext => 'افزودن بافت';

  @override
  String get vocabularyAlreadyInVocabulary => 'از قبل در واژگان';

  @override
  String get vocabularyAdding => 'در حال افزودن…';

  @override
  String get vocabularyAddWord => 'افزودن واژه';

  @override
  String get vocabularyAddWordDescription =>
      'واژه‌ای بیفزایید تا بعداً مرور شود — نیازی به بافت نیست.';

  @override
  String get vocabularyAddWordPlaceholder => 'واژه‌ای بنویسید…';

  @override
  String get vocabularyWordAdded => 'واژه افزوده شد';

  @override
  String get vocabularyAddWordFailed => 'افزودن واژه ممکن نشد.';

  @override
  String get vocabularyRemoving => 'در حال حذف…';

  @override
  String get vocabularyConfirmDeleteTitle => 'از واژگان حذف شود؟';

  @override
  String get vocabularyConfirmDeleteBody =>
      'این کار واژه و همه بافت‌هایش را پاک می‌کند.';

  @override
  String get vocabularyCancel => 'لغو';

  @override
  String get vocabularyDelete => 'حذف';

  @override
  String get vocabularyTitle => 'واژگان';

  @override
  String get vocabularyProfileEntry => 'واژگان';

  @override
  String get vocabularyProfileEntryHint =>
      'مرور واژه‌های ذخیره‌شده و فلش‌کارت‌ها';

  @override
  String get vocabularyReview => 'مرور';

  @override
  String get vocabularyAllWords => 'همه واژه‌ها';

  @override
  String get vocabularyTotal => 'مجموع';

  @override
  String get vocabularyDue => 'سررسید';

  @override
  String get vocabularyStatusNew => 'نو';

  @override
  String get vocabularyStatusLearning => 'در حال یادگیری';

  @override
  String get vocabularyStatusReviewing => 'در حال مرور';

  @override
  String get vocabularyStatusMastered => 'مسلط';

  @override
  String get vocabularyNoWords => 'هنوز واژه‌ای نیست';

  @override
  String get vocabularyNoWordsDescription =>
      'خودتان واژه‌ای بنویسید، یا متنی را در متن گفتار انتخاب کنید تا با بافتش ذخیره شود.';

  @override
  String get vocabularyNoDueItems => 'اکنون چیزی سررسید نیست';

  @override
  String get vocabularyNoDueItemsDescription =>
      'می‌توانید مرور سفارشی از همه واژه‌ها، بر اساس وضعیت، زبان یا مجموعه‌ای تصادفی شروع کنید.';

  @override
  String get vocabularyNoMatches => 'واژه‌ای مطابقت ندارد';

  @override
  String get vocabularyNoMatchesDescription =>
      'جست‌وجوی دیگری امتحان کنید یا فیلترهای وضعیت و زبان را پاک کنید.';

  @override
  String get vocabularyListLoadFailed => 'بارگذاری واژگان ممکن نشد.';

  @override
  String get vocabularyCustomReview => 'مرور سفارشی';

  @override
  String get vocabularySelectReviewItems => 'انتخاب موارد برای مرور';

  @override
  String get vocabularyReviewDueItems => 'موارد سررسید';

  @override
  String get vocabularyReviewDueHint =>
      'واژه‌های زمان‌بندی‌شده برای امروز یا پیش‌تر';

  @override
  String get vocabularyReviewAll => 'همه واژه‌ها';

  @override
  String get vocabularyReviewAllHint => 'مرور هر واژه در دفتر شما';

  @override
  String get vocabularyReviewByStatus => 'بر اساس وضعیت';

  @override
  String get vocabularyReviewByStatusHint =>
      'تمرکز روی نو، در حال یادگیری، در حال مرور یا مسلط';

  @override
  String get vocabularyReviewByLanguage => 'بر اساس زبان';

  @override
  String get vocabularyReviewByLanguageHint => 'محدودکردن نشست به یک زبان مبدأ';

  @override
  String get vocabularyReviewRandom => 'تصادفی';

  @override
  String get vocabularyReviewRandomHint => 'درهم‌ریزی و تمرین کوتاه';

  @override
  String get vocabularyNumberOfWords => 'تعداد واژه‌ها';

  @override
  String vocabularyQueueCount(int count) {
    return '$count واژه';
  }

  @override
  String get vocabularyStartReview => 'شروع مرور';

  @override
  String get vocabularyEmptyQueue => 'واژه‌ای با این انتخاب مطابقت ندارد.';

  @override
  String get vocabularyExitReview => 'خروج از مرور';

  @override
  String get vocabularyHowWellDoYouKnow => 'چقدر این را می‌دانید؟';

  @override
  String get vocabularyDontKnow => 'نمی‌دانم';

  @override
  String get vocabularyKnow => 'می‌دانم';

  @override
  String get vocabularyKnowWell => 'خوب می‌دانم';

  @override
  String get vocabularySkip => 'رد کردن';

  @override
  String get vocabularyUndo => 'واگرد';

  @override
  String vocabularyProgress(int current, int total) {
    return '$current / $total';
  }

  @override
  String vocabularyRemaining(int count) {
    return '$count باقی‌مانده';
  }

  @override
  String get vocabularyFlipBack => 'برگشت';

  @override
  String get vocabularyReviewComplete => 'مرور کامل شد';

  @override
  String get vocabularyReviewCompleteDescription =>
      'آفرین. امتیازهای شما ذخیره شد.';

  @override
  String get vocabularyDone => 'تمام';

  @override
  String get vocabularySearchPlaceholder => 'جست‌وجوی واژه‌ها';

  @override
  String get vocabularyFilterStatus => 'وضعیت';

  @override
  String get vocabularyFilterLanguage => 'زبان';

  @override
  String get vocabularyFilterAll => 'همه';

  @override
  String get vocabularyFilters => 'فیلترها';

  @override
  String get vocabularyContext => 'بافت';

  @override
  String get vocabularyDictionary => 'فرهنگ لغت';

  @override
  String get vocabularyNotes => 'یادداشت‌ها';

  @override
  String get vocabularyNotesPlaceholder => 'یادداشت‌ها به‌زودی';

  @override
  String get vocabularyNoContextAvailable => 'بافتی در دسترس نیست';

  @override
  String get vocabularyDictionaryNotAvailable =>
      'فرهنگ لغت در حالت آفلاین در دسترس نیست';

  @override
  String get vocabularyOverdue => 'گذشته از موعد';

  @override
  String get vocabularyToday => 'امروز';

  @override
  String get vocabularyTomorrow => 'فردا';

  @override
  String vocabularyInDays(int days) {
    return 'در $days روز';
  }

  @override
  String get vocabularyKeyboardShortcuts =>
      'میانبرها: Space برگشت · ۱/۲/۳ امتیاز · ← قبلی · → رد کردن · Esc خروج';

  @override
  String vocabularyContextsCount(int count) {
    return '$count بافت';
  }

  @override
  String vocabularyReviewsCount(int count) {
    return '$count مرور';
  }

  @override
  String get vocabularyFlipHint => 'برای برگشت بزنید';

  @override
  String get vocabularyPronounce => 'تلفظ';

  @override
  String get vocabularyFlipHintShortcuts =>
      'Space برای برگشت · ۱ / ۲ / ۳ برای امتیاز';

  @override
  String get vocabularyPlaySegment => 'پخش بخش';

  @override
  String get vocabularyOpenInPlayer => 'بازکردن در پخش‌کننده';

  @override
  String get vocabularyOpenInPlayerDescription =>
      'بازکردن پخش‌کننده این نشست مرور را پایان می‌دهد. امتیازهای تاکنون شما ذخیره شده‌اند.';

  @override
  String get vocabularyShadowReading => 'خواندن هم‌زمان';

  @override
  String get vocabularyShadowReadingDescription =>
      'برای خواندن هم‌زمان به پخش‌کننده بروید؟ این کار نشست مرور را پایان می‌دهد. امتیازهای تاکنون شما ذخیره شده‌اند.';

  @override
  String get vocabularyEchoReading => 'خواندن پژواکی';

  @override
  String get vocabularyPracticeDismiss => 'بستن تمرین';

  @override
  String get vocabularyPracticePause => 'توقف';

  @override
  String get vocabularyStatsExpand => 'نمایش تفکیک وضعیت';

  @override
  String get vocabularyStatsCollapse => 'پنهان‌کردن تفکیک وضعیت';

  @override
  String get vocabularyPreviousContext => 'بافت قبلی';

  @override
  String get vocabularyNextContext => 'بافت بعدی';

  @override
  String vocabularyContextOfTotal(int current, int total) {
    return '$current از $total';
  }

  @override
  String get vocabularyContextualTranslation => 'ترجمه بافتی';

  @override
  String get vocabularyFetchDictionary => 'جست‌وجو در فرهنگ لغت';

  @override
  String get vocabularyFetchContextual => 'ترجمه بافت';

  @override
  String get vocabularyFetching => 'در حال بارگذاری…';

  @override
  String get vocabularyAiUnavailable =>
      'برای استفاده از جست‌وجوی هوش مصنوعی وارد شوید';

  @override
  String get vocabularyAiFetchFailed =>
      'بارگذاری ممکن نشد. وقتی آنلاین شدید دوباره تلاش کنید.';

  @override
  String get vocabularyMediaUnavailable =>
      'اقدامات رسانه‌ای برای این بافت در دسترس نیست';

  @override
  String get vocabularyMediaPlayFailed => 'پخش این بخش ممکن نشد';

  @override
  String get vocabularyMediaOpenFailed => 'بازکردن این رسانه ممکن نشد';

  @override
  String get vocabularyConfirmContinue => 'ادامه';

  @override
  String get vocabularySourceLabel => 'منبع';

  @override
  String get vocabularyUnknownSource => 'منبع نامشخص';

  @override
  String vocabularyLocatorLabel(String start, String duration) {
    return '$start ثانیه · $duration ثانیه';
  }

  @override
  String get vocabularyExportToAnki => 'خروجی به Anki';

  @override
  String get vocabularyExportDialogTitle => 'خروجی به Anki';

  @override
  String get vocabularyExport => 'خروجی';

  @override
  String get vocabularyNoItemsToExport => 'موردی برای خروجی نیست';

  @override
  String get vocabularyProRequired => 'نیازمند Pro';

  @override
  String get vocabularyProRequiredDescription =>
      'خروجی Anki در Enjoy Pro در دسترس است. برای خروجی واژگان به‌صورت کارت‌های CSV آنکی ارتقا دهید.';

  @override
  String get vocabularyUpgradeToPro => 'ارتقا به Pro';

  @override
  String get vocabularyExportSuccess => 'واژگان خروجی گرفته شد.';

  @override
  String get vocabularyExportError => 'خروجی واژگان ممکن نشد.';

  @override
  String get vocabularyExportCancelled => 'خروجی لغو شد.';

  @override
  String get vocabularyExportSparseCacheHint =>
      'وقتی ترجمه‌های فرهنگ لغت و بافتی در حین مرور ذخیره شده باشند، پشت کارت‌ها غنی‌تر است.';

  @override
  String get vocabularyExportProgress => 'در حال خروجیگیری…';

  @override
  String get authRequiredCloudFeaturesTitle => 'حساب لازم است';

  @override
  String get practicePosterShareTooltip => 'اشتراک پوستر تمرین';

  @override
  String get practicePosterPreviewTitle => 'تمرین خود را به اشتراک بگذارید';

  @override
  String get practicePosterTagline => 'خواندن هم‌زمان';

  @override
  String get practicePosterStatTakes => 'برداشت‌ها';

  @override
  String get practicePosterStatSentences => 'جمله‌ها';

  @override
  String get practicePosterStatSpoken => 'گفتار';

  @override
  String get practicePosterQrHint => 'برای دانلود Enjoy Player اسکن کنید';

  @override
  String get practicePosterShareAction => 'اشتراک پوستر';

  @override
  String get practicePosterShareLabel => 'اشتراک';

  @override
  String get practicePosterShareSuccess => 'پوستر به اشتراک گذاشته شد.';

  @override
  String get practicePosterSaveSuccess => 'پوستر ذخیره شد.';

  @override
  String get practicePosterExportError => 'اشتراک پوستر تمرین ممکن نشد.';

  @override
  String get practicePosterLoadError =>
      'بارگذاری داده تمرین این ویدیو ممکن نشد.';

  @override
  String get notFoundTitle => 'صفحه پیدا نشد';

  @override
  String notFoundSubtitle(String uri) {
    return '$uri پیدا نشد.';
  }

  @override
  String get notFoundBackHome => 'بازگشت به خانه';

  @override
  String get recoveryTitle => 'داده محلی نیاز به توجه دارد';

  @override
  String get recoverySubtitle =>
      'Enjoy Player نتوانست پایگاه داده محلی را باز کند. شایع‌ترین علت به‌روزرسانی ناقص است. داده‌های شما هنوز روی دیسک است؛ می‌توانید خطا را قبل از ادامه کپی کنید.';

  @override
  String get recoveryOpenLogs => 'بازکردن پوشه گزارش‌ها';

  @override
  String get recoveryOpenLogsError => 'بازکردن پوشه گزارش‌ها ممکن نشد.';

  @override
  String get recoveryCopyError => 'کپی خطا';

  @override
  String get recoveryCopiedToClipboard => 'جزئیات خطا در کلیپ‌بورد کپی شد.';

  @override
  String get recoveryResetLibrary => 'بازنشانی کتابخانه محلی';

  @override
  String get recoveryResetLibrarySubtitle =>
      'پایگاه داده محلی را پاک کنید و از نو شروع کنید. کتابخانه ابری شما تحت تأثیر قرار نمی‌گیرد. قبل از پاک‌کردن، نسخه پشتیبان از وضعیت فعلی در پوشه پشتیبانی برنامه نوشته می‌شود.';

  @override
  String get recoveryResetLibraryConfirmTitle => 'کتابخانه محلی بازنشانی شود؟';

  @override
  String get recoveryResetLibraryConfirmBody =>
      'این کار کتابخانه محلی، ضبط‌ها، متن‌های گفتار و صف همگام‌سازی شما را برای همیشه حذف می‌کند. کتابخانه ابری (در صورت ورود) حفظ می‌شود. نخست نسخه پشتیبان در پوشه پشتیبانی برنامه نوشته می‌شود.';

  @override
  String get recoveryResetLibraryConfirmAction => 'بازنشانی همه';

  @override
  String get recoveryResetLibraryBackupError =>
      'پشتیبان‌گیری ناموفق بود — پایگاه داده محلی پاک نشد. خطا ثبت شد.';

  @override
  String get recoveryResetLibrarySuccess =>
      'کتابخانه محلی بازنشانی شد. بارگذاری دوباره داده‌ها…';

  @override
  String get recoveryResetLibraryError => 'بازنشانی کتابخانه محلی ممکن نشد.';

  @override
  String get widgetErrorTitle => 'چیزی اشتباه شد';

  @override
  String get widgetErrorSubtitle =>
      'این صفحه با خطای غیرمنتظره روبه‌رو شد. می‌توانید جزئیات زیر را کپی کنید و به جای دیگری بروید.';

  @override
  String get settingsSearchHint => 'جست‌وجو در تنظیمات';

  @override
  String get settingsSearchNoResultsTitle => 'تنظیمی مطابقت ندارد';

  @override
  String get settingsSearchNoResultsHint =>
      'واژه دیگری امتحان کنید، یا جست‌وجو را پاک کنید تا همه‌چیز را مرور کنید.';

  @override
  String get settingsSearchClear => 'پاک‌کردن جست‌وجو';

  @override
  String get settingsSectionExpandSemantics => 'بازکردن بخش';

  @override
  String get settingsSectionCollapseSemantics => 'بستن بخش';

  @override
  String get settingsSectionNeedsAttention => 'نیاز به توجه';

  @override
  String get transcriptBlurDisplayTitle => 'پنهان‌کردن متن گفتار';

  @override
  String get transcriptBlurToggleTooltip => 'تمرین محو (تمرکز روی شنیدن)';

  @override
  String get transcriptBlurToggleOn => 'حالت تمرکز بر شنیدن روشن';

  @override
  String get transcriptBlurToggleOff => 'حالت تمرکز بر شنیدن خاموش';

  @override
  String get transcriptBlurEmptyTooltip => 'خطی از متن گفتار برای تمرین نیست';

  @override
  String get transcriptBlurSemanticsOn =>
      'تمرین محو روشن. برای نمایش یک خط بزنید یا نشانگر را روی آن ببرید.';

  @override
  String get transcriptBlurSemanticsOff => 'تمرین محو خاموش.';

  @override
  String get importCraftFromText => 'Craft…';

  @override
  String get homeCraftAction => 'Craft';

  @override
  String get craftHistoryTooltip => 'تاریخچه';

  @override
  String get craftHistoryTitle => 'تاریخچه Craft';

  @override
  String get craftHistoryEmptyTitle => 'هنوز موردی در Craft نیست';

  @override
  String get craftHistoryEmptyHint =>
      'در Craft صدا بسازید تا اینجا نمایش داده شود.';

  @override
  String get craftHistoryEmptyAction => 'شروع ساخت';

  @override
  String get craftHistoryRemoveTooltip => 'حذف سابقه Craft';

  @override
  String get craftHistoryRemoveTitle => 'سابقه Craft حذف شود؟';

  @override
  String craftHistoryRemoveMessage(String title) {
    return 'سابقه Craft برای «$title» حذف شود. صدای تمرین در کتابخانه شما می‌ماند.';
  }

  @override
  String get craftHistoryRemoveConfirm => 'حذف';

  @override
  String get craftHistoryRemoved => 'سابقه Craft حذف شد';

  @override
  String get craftHistoryRemoveFailed => 'حذف این سابقه Craft ممکن نشد.';

  @override
  String get craftEditUnavailable => 'این مورد Craft دیگر در دسترس نیست.';

  @override
  String get craftSheetTitle => 'ساخت صدا از متن';

  @override
  String get craftModeTranslateThenSpeak => 'ترجمه سپس گفتار';

  @override
  String get craftModeSpeakDirectly => 'گفتار مستقیم';

  @override
  String get craftSourceLanguageLabel => 'زبان مبدأ';

  @override
  String get craftTargetLanguageLabel => 'زبان یادگیری';

  @override
  String get craftTextInputHint => 'متن را جای‌گذاری یا تایپ کنید…';

  @override
  String get craftPasteFromClipboard => 'جای‌گذاری از کلیپ‌بورد';

  @override
  String get craftAction => 'Craft';

  @override
  String get craftCraftingProgress => 'در حال ساخت صدای شما…';

  @override
  String get craftEmptyTextHint => 'حداقل یک جمله برای ساخت وارد کنید.';

  @override
  String get craftSameLanguageHint =>
      'به‌نظر می‌رسد این متن از قبل به زبان یادگیری شماست.';

  @override
  String get craftSameLanguageSwitch => 'گفتار مستقیم';

  @override
  String get craftOfflineBanner =>
      'آفلاین هستید. Craft به اتصال اینترنت نیاز دارد.';

  @override
  String get craftSignInRequired => 'برای استفاده از Craft وارد شوید';

  @override
  String get craftSignInCta => 'ورود';

  @override
  String get craftFailureTts =>
      'تبدیل متن به صدا ممکن نشد. تنظیمات ارائه‌دهنده TTS را بررسی کنید یا دوباره تلاش کنید.';

  @override
  String get craftFailureTranslate =>
      'ترجمه متن ممکن نشد. دوباره تلاش کنید یا به گفتار مستقیم بروید.';

  @override
  String get craftFailureSave =>
      'صدا تولید شد اما ذخیره نشد. فضا آزاد کنید و دوباره تلاش کنید.';

  @override
  String get craftAlreadyInLibrary => 'از قبل در کتابخانه شما';

  @override
  String get craftOpenExisting => 'بازکردن';

  @override
  String get craftRetry => 'تلاش دوباره';

  @override
  String get craftOpenAiSettings => 'بازکردن تنظیمات هوش مصنوعی';

  @override
  String get craftLengthCapNotice => '۵۰۰۰ نویسه نخست ساخته شد؛ بقیه سنتز نشد.';

  @override
  String get libraryProviderCraftBadge => 'Craft';

  @override
  String get craftTtsSettingsHint =>
      'Craft از ارائه‌دهنده TTS زیر استفاده می‌کند.';

  @override
  String get craftScreenTitle => 'Craft';

  @override
  String get craftOverline => 'صدای تمرین از واژه‌های خودتان';

  @override
  String get craftTranslateTool => 'ترجمه';

  @override
  String get craftSynthesizeTool => 'سنتز';

  @override
  String get craftStyleLabel => 'سبک';

  @override
  String get craftStyleLiteral => 'تحت‌اللفظی';

  @override
  String get craftStyleNatural => 'طبیعی';

  @override
  String get craftStyleCasual => 'محاوره‌ای';

  @override
  String get craftStyleFormal => 'رسمی';

  @override
  String get craftStyleSimplified => 'ساده‌شده';

  @override
  String get craftStyleDetailed => 'مفصل';

  @override
  String get craftStyleCustom => 'سفارشی';

  @override
  String get craftCustomPromptHint => 'راهنمای ترجمه سفارشی خود را وارد کنید…';

  @override
  String get craftSwapLanguages => 'جابه‌جایی زبان‌ها';

  @override
  String get craftTranslateButton => 'ترجمه';

  @override
  String get craftReTranslateButton => 'ترجمه دوباره';

  @override
  String get craftCopyTranslation => 'کپی';

  @override
  String get craftCopiedToClipboard => 'در کلیپ‌بورد کپی شد';

  @override
  String get craftTranslatedText => 'متن ترجمه‌شده';

  @override
  String get craftUseTranslatedText => 'استفاده از متن ترجمه‌شده';

  @override
  String get craftVoiceLabel => 'صدا';

  @override
  String get craftNoVoicesForLanguage => 'برای این زبان صدایی در دسترس نیست.';

  @override
  String get craftSynthesizeButton => 'سنتز';

  @override
  String get craftReSynthesizeButton => 'سنتز دوباره';

  @override
  String get craftSaveToLibrary => 'ذخیره در کتابخانه';

  @override
  String get craftSavingProgress => 'ذخیره در کتابخانه…';

  @override
  String get craftPreviewLabel => 'پیش‌نمایش';

  @override
  String get craftSourceText => 'متن مبدأ';

  @override
  String get craftSynthText => 'متن برای سنتز';

  @override
  String get craftModeExpress => 'سریع';

  @override
  String get craftModeAdvanced => 'پیشرفته';

  @override
  String get craftStageCapture => 'ضبط';

  @override
  String get craftStageRewrite => 'بازنویسی';

  @override
  String get craftStageAudio => 'صدا';

  @override
  String get craftCaptureTitle => 'آنچه در ذهن دارید بگویید';

  @override
  String get craftCaptureSubtitle =>
      'برای ضبط بزنید. به زبان خودتان طبیعی صحبت کنید.';

  @override
  String get craftCaptureStop => 'توقف';

  @override
  String get craftCaptureCancel => 'لغو';

  @override
  String get craftCaptureTypeInstead => 'تایپ کنید';

  @override
  String get craftLoadingTranscribing => 'رونویسی…';

  @override
  String get craftLoadingRewriting => 'در حال ساخت…';

  @override
  String get craftLoadingSynthesizing => 'تولید صدا…';

  @override
  String get craftRewriteYourWords => 'واژه‌های شما';

  @override
  String get craftRewriteTargetLabel => 'به زبان مقصد شما';

  @override
  String get craftRewriteRegenerate => 'تولید دوباره';

  @override
  String get craftRewriteReRecord => 'ضبط دوباره';

  @override
  String get craftRewriteGenerateAudio => 'تولید صدا';

  @override
  String get craftAudioPreview => 'پیش‌نمایش';

  @override
  String get craftAudioSaySomethingElse => 'ذخیره و گفتن مورد دیگر';

  @override
  String get craftAudioPracticeNow => 'ذخیره و تمرین';

  @override
  String get craftAudioUnsavedHint =>
      'هنوز ذخیره نشده. اگر اکنون بروید این صدا دور انداخته می‌شود — در تاریخچه ظاهر نمی‌شود.';

  @override
  String get craftAudioDiscardTitle => 'این صدا دور انداخته شود؟';

  @override
  String get craftAudioDiscardMessage =>
      'صدای تولیدشده فقط پس از ذخیره نگه داشته می‌شود. اگر اکنون بروید دور انداخته می‌شود و اعتبار مصرف‌شده برای این پیش‌نمایش بازگردانده نمی‌شود.';

  @override
  String get craftAudioDiscardConfirm => 'دور انداختن';

  @override
  String get craftSavedToLibrary => 'در کتابخانه ذخیره شد';

  @override
  String get craftSolidTranscriptSttHint =>
      'اگر زمان‌بندی خطوط نادرست به‌نظر می‌رسد، آن را از پنل متن گفتار با تبدیل گفتار به متن دوباره تولید کنید.';

  @override
  String get craftStyleAuto => '✨ خودکار';

  @override
  String get craftFailureAsr =>
      'صدای شما را واضح نشنیدیم. ضبط دوباره را امتحان کنید.';

  @override
  String get craftFailureEmptyTranscript =>
      'خیلی کوتاه بود. کمی طولانی‌تر صحبت کنید.';

  @override
  String get craftRecordingMicDenied =>
      'دسترسی میکروفون رد شد. آن را در تنظیمات فعال کنید.';

  @override
  String get errorGenericLoadFailed => 'چیزی اشتباه شد. دوباره تلاش کنید.';

  @override
  String get subscriptionAutoRenewTitle => 'تمدید خودکار Pro';

  @override
  String get subscriptionAutoRenewMonthly => 'ماهانه';

  @override
  String get subscriptionAutoRenewYearly => 'سالانه';

  @override
  String subscriptionAutoRenewPriceMonth(String amount) {
    return '$amount دلار در ماه';
  }

  @override
  String subscriptionAutoRenewPriceYear(String amount) {
    return '$amount دلار در سال';
  }

  @override
  String get subscriptionAutoRenewSubscribe => 'اشتراک با تمدید خودکار';

  @override
  String get subscriptionAutoRenewOn => 'تمدید خودکار روشن';

  @override
  String get subscriptionAutoRenewOff => 'تمدید خودکار خاموش';

  @override
  String get subscriptionAutoRenewIntervalMonth => 'طرح ماهانه';

  @override
  String get subscriptionAutoRenewIntervalYear => 'طرح سالانه';

  @override
  String subscriptionAutoRenewProvider(String provider) {
    return 'صورت‌حساب از طریق $provider';
  }

  @override
  String get subscriptionAutoRenewCancel => 'لغو تمدید خودکار';

  @override
  String get subscriptionAutoRenewCancelConfirmTitle => 'تمدید خودکار لغو شود؟';

  @override
  String subscriptionAutoRenewCancelConfirmMessage(String date) {
    return 'تا $date Pro می‌مانید. برای این اشتراک دیگر هزینه‌ای از شما گرفته نمی‌شود.';
  }

  @override
  String get subscriptionAutoRenewCancelConfirmAction => 'لغو تمدید خودکار';

  @override
  String get subscriptionAutoRenewCancelKeep => 'نگه‌داشتن تمدید خودکار';

  @override
  String subscriptionAutoRenewCancelSuccess(String date) {
    return 'تمدید خودکار لغو شد. Pro تا $date باقی می‌ماند.';
  }

  @override
  String get subscriptionAutoRenewCancelFailed =>
      'لغو تمدید خودکار ممکن نشد. دوباره تلاش کنید.';

  @override
  String get subscriptionAutoRenewConflict =>
      'شما از قبل یک اشتراک تمدید خودکار فعال دارید.';

  @override
  String get subscriptionAutoRenewPlansUnavailable =>
      'طرح‌های تمدید خودکار اکنون در دسترس نیستند.';

  @override
  String get subscriptionProMemberTitle => 'شما Pro هستید';

  @override
  String subscriptionRenewsOn(String date) {
    return 'تمدید در $date';
  }

  @override
  String subscriptionAccessUntil(String date) {
    return 'دسترسی تا $date';
  }

  @override
  String get subscriptionAutoRenewEndingSoon =>
      'تمدید خودکار خاموش است — Pro تا تاریخ بالا ادامه دارد';

  @override
  String get subscriptionIncludedWithPro => 'همراه با Pro';

  @override
  String get subscriptionPayOnceTitle => 'پرداخت یک‌جای چند ماه';

  @override
  String get subscriptionPayOnceSubtitle =>
      'ماه‌های پیش‌پرداخت یک‌باره (بدون تمدید خودکار)';

  @override
  String get creditsPackagesTitle => 'بسته‌های اعتبار';

  @override
  String get creditsPackagesSubtitle => 'اعتبار دائمی یک‌بار — نه اشتراک';

  @override
  String creditsPackagePriceCredits(String price, String credits) {
    return '$price دلار · $credits اعتبار دائمی';
  }

  @override
  String get creditsPackageBuy => 'خرید اعتبار';

  @override
  String get creditsPackageConfirmTitle => 'بسته اعتبار خریداری شود؟';

  @override
  String creditsPackageConfirmMessage(String price, String credits) {
    return '$price دلار برای $credits اعتبار دائمی بپردازید. این کار اشتراک شما را تغییر نمی‌دهد.';
  }

  @override
  String get creditsPackageConfirmAction => 'ادامه به پرداخت';

  @override
  String get creditsPackageVerifying => 'در حال بررسی خرید اعتبار شما…';

  @override
  String get creditsPackageVerifyTimeout =>
      'اعتبار هنوز تأیید نشد — برای تازه‌سازی بکشید یا کمی بعد بررسی کنید.';

  @override
  String get creditsPackagePurchaseSuccess => 'اعتبار دائمی به‌روزرسانی شد.';

  @override
  String get creditsPackagePurchaseFailed => 'خرید بسته اعتبار ناموفق بود';

  @override
  String creditsPermanentAvailable(String count) {
    return '$count اعتبار دائمی در دسترس';
  }

  @override
  String get subscriptionCreditsLimitMessageWithPackages =>
      'سقف اعتبار هوش مصنوعی رسید. برای ادامه به Pro ارتقا دهید یا بسته اعتبار بخرید.';

  @override
  String get subscriptionViewPlansAndPackages => 'دیدن طرح‌ها و بسته‌ها';

  @override
  String creditsExhaustedDetailed(int required, int remaining) {
    return 'این اقدام به $required اعتبار نیاز دارد، اما امروز فقط $remaining باقی مانده است.';
  }

  @override
  String creditsExhaustedResets(String time) {
    return 'اعتبار در $time بازنشانی می‌شود.';
  }

  @override
  String get byokProviderBillingMessage =>
      'ارائه‌دهنده هوش مصنوعی شما این درخواست را رد کرد. صورت‌حساب یا طرح ارائه‌دهنده خود را بررسی کنید.';

  @override
  String get pronouncePlay => 'پخش تلفظ';

  @override
  String get pronounceStop => 'توقف تلفظ';

  @override
  String get pronounceLoading => 'بارگذاری تلفظ…';

  @override
  String get pronounceUnavailableLanguage => 'تلفظ برای این زبان در دسترس نیست';

  @override
  String get pronounceTextTooLong => 'متن برای تلفظ بیش از حد طولانی است';

  @override
  String get pronounceFailed => 'پخش تلفظ ممکن نشد';

  @override
  String get pronounceCreditsExhausted => 'اعتبار کافی برای تولید تلفظ نیست';

  @override
  String get pronounceSignInRequired => 'برای شنیدن تلفظ وارد شوید';

  @override
  String get assessmentPlayMyRecording => 'پخش ضبط من';

  @override
  String get assessmentStopMyRecording => 'توقف ضبط من';

  @override
  String get assessmentRecordingUnavailable => 'فایل ضبط در دسترس نیست';

  @override
  String get assessmentPlayMyClip => 'پخش ضبط من از این واژه';

  @override
  String get assessmentStopMyClip => 'توقف ضبط من از این واژه';

  @override
  String get assessmentClipUnavailable => 'برای این واژه کلیپ ضبطی نیست';

  @override
  String get subscriptionTierCatalogTitle => 'طرح خود را انتخاب کنید';

  @override
  String get subscriptionTierCatalogDescription =>
      'همه سطوح قابلیت‌های هوش مصنوعی یکسانی دارند. سهمیه اعتبار و چرخه صورت‌حساب را انتخاب کنید، سپس روش پرداخت را برگزینید.';

  @override
  String get subscriptionTierCatalogRecommended => 'پیشنهادی';

  @override
  String get subscriptionTierCatalogChoosePro => 'انتخاب Pro';

  @override
  String get subscriptionTierCatalogExtendPro => 'تمدید Pro';

  @override
  String get subscriptionTierCatalogChooseLite => 'انتخاب Lite';

  @override
  String get subscriptionTierCatalogExtendLite => 'تمدید Lite';

  @override
  String get subscriptionTierCatalogNotSelected => 'کاهش سطح در دسترس نیست';

  @override
  String get subscriptionUpgradedToLite => 'اکنون Lite هستید — لذت ببرید!';

  @override
  String subscriptionTierCatalogSelectedInterval(String amount, String unit) {
    return '$amount / $unit — صورت‌حساب از طریق Stripe';
  }

  @override
  String subscriptionTierCatalogIntervalYearSavings(String percent) {
    return '$percent٪ صرفه‌جویی';
  }

  @override
  String get subscriptionTierCatalogPerMonth => 'ماه';

  @override
  String get subscriptionTierCatalogPerYear => 'سال';

  @override
  String subscriptionPurchaseModalUnifiedTitle(String tier, String interval) {
    return 'روش پرداخت برای $tier · $interval را انتخاب کنید';
  }

  @override
  String get subscriptionPurchaseModalUnifiedDescription =>
      'تمدید خودکار دسترسی Pro را پیوسته نگه می‌دارد و خودکار تمدید می‌کند. پرداخت یک‌جا یک دوره پیش‌پرداخت ثابت بدون تمدید خودکار می‌خرد.';

  @override
  String get subscriptionPurchaseModalAutoRenewActiveWarning =>
      'شما از قبل اشتراک تمدید خودکار فعال دارید. برای تغییر گزینه‌های صورت‌حساب آن را لغو کنید.';

  @override
  String get subscriptionPurchaseModalOptionAutoRenew => 'تمدید خودکار';

  @override
  String get subscriptionPurchaseModalOptionAutoRenewSubtitle =>
      'پیشنهادی — خودکار تمدید می‌شود. هر زمان می‌توانید لغو کنید.';

  @override
  String get subscriptionPurchaseModalOptionAutoRenewFootnote =>
      'صورت‌حساب از طریق Stripe';

  @override
  String get subscriptionPurchaseModalOptionPrepaid => 'پرداخت یک‌جا';

  @override
  String get subscriptionPurchaseModalOptionPrepaidSubtitle =>
      'بدون تمدید خودکار. هزینه یک دوره ثابت را از پیش بپردازید.';

  @override
  String get subscriptionPurchaseModalOptionPrepaidFootnote => 'پرداخت یک‌باره';

  @override
  String get subscriptionPurchaseModalSubscribeAutoRenewCta =>
      'اشتراک با تمدید خودکار';

  @override
  String get subscriptionBalanceToCreditsTitle =>
      'تبدیل موجودی به اعتبار دائمی';

  @override
  String subscriptionBalanceToCreditsDescriptionWithPreview(
    String usd,
    String credits,
  ) {
    return 'موجودی قدیمی $usd خود را در صفحه اعتبار به حدود $credits اعتبار دائمی تبدیل کنید.';
  }

  @override
  String get subscriptionBalanceToCreditsDescriptionEmpty =>
      'وقتی از واریزهای قبلی موجودی دارید، آن را اینجا به اعتبار دائمی تبدیل کنید.';

  @override
  String get subscriptionBalanceToCreditsCta => 'تبدیل به اعتبار';

  @override
  String get subscriptionBalanceToCreditsComingSoonTitle =>
      'انتقال موجودی به‌زودی';

  @override
  String subscriptionBalanceToCreditsComingSoonMessage(String usd) {
    return '$usd موجودی قدیمی دارید. جریان انتقال به اعتبار در به‌روزرسانی آینده برای نسخه دسکتاپ عرضه می‌شود. تا آن زمان موجودی را در نسخه وب مدیریت کنید.';
  }

  @override
  String get onboardingTipSkip => 'رد کردن';

  @override
  String get onboardingTipHomeImportTitle => 'واردکردن رسانه';

  @override
  String get onboardingTipHomeImportBody =>
      'یک فایل محلی یا ویدیوی YouTube برای تمرین بیاورید.';

  @override
  String get onboardingTipHomeCraftTitle => 'Craft';

  @override
  String get onboardingTipHomeCraftBody =>
      'وقتی هنوز ویدیویی ندارید، از متن صدای تمرین بسازید.';

  @override
  String get onboardingTipEmptyTranscriptLocalTitle => 'افزودن متن گفتار';

  @override
  String get onboardingTipEmptyTranscriptLocalBody =>
      'زیرنویس را از فایل استخراج کنید یا فایل زیرنویس وارد کنید تا خط‌به‌خط تمرین کنید.';

  @override
  String get onboardingTipEmptyTranscriptYoutubeTitle => 'دریافت متن گفتار';

  @override
  String get onboardingTipEmptyTranscriptYoutubeBody =>
      'زیرنویس این ویدیوی YouTube را از ابر بگیرید تا تمرین فعال شود.';

  @override
  String get onboardingTipEchoTitle => 'حالت پژواک';

  @override
  String get onboardingTipEchoBody =>
      'پژواک را روشن کنید تا هر خط را بازگو کنید و همراه صدا صحبت کنید.';

  @override
  String get onboardingTipRecordTitle => 'خودتان را ضبط کنید';

  @override
  String get onboardingTipRecordBody =>
      'صدای خود را روی یک خط ضبط کنید، سپس با اصل مقایسه کنید.';

  @override
  String get onboardingTipAssessTitle => 'ارزیابی تلفظ';

  @override
  String get onboardingTipAssessBody =>
      'پس از ضبط، بازخورد تلفظ آن برداشت را ببینید.';

  @override
  String get settingsResetProductTipsTitle => 'بازنشانی نکته‌های محصول';

  @override
  String get settingsResetProductTipsSubtitle =>
      'نکته‌های خانه و پخش‌کننده را دوباره مثل کاربر تازه نشان بده.';

  @override
  String get settingsResetProductTipsConfirmTitle =>
      'نکته‌های محصول بازنشانی شوند؟';

  @override
  String get settingsResetProductTipsConfirmBody =>
      'نکته‌های Craft، واردکردن، متن گفتار و تمرین دوباره نمایش داده می‌شوند. کتابخانه و حساب شما تغییر نمی‌کنند.';

  @override
  String get settingsResetProductTipsConfirmAction => 'بازنشانی نکته‌ها';

  @override
  String get settingsResetProductTipsDone => 'نکته‌های محصول بازنشانی شد';

  @override
  String get settingsAnalyticsCaptureTitle => 'تحلیل استفاده';

  @override
  String get settingsAnalyticsCaptureSubtitle =>
      'داده استفاده ناشناس را برای بهبود Enjoy به اشتراک بگذارید. هرگز رسانه، متن گفتار یا یادداشت‌های شما را شامل نمی‌شود.';

  @override
  String get transcriptEmptyFetchYoutube => 'دریافت متن گفتار';

  @override
  String homeGoalOfMinutes(int minutes) {
    return 'از $minutes دقیقه';
  }

  @override
  String homeGoalProgressRemaining(int done, int goal, int left) {
    return '$done / $goal دقیقه · $left دقیقه باقی مانده';
  }

  @override
  String homeGoalProgressDone(int done, int goal) {
    return '$done / $goal دقیقه';
  }

  @override
  String get homeContinueAction => 'ادامه';

  @override
  String get homeOpenLibrary => 'بازکردن کتابخانه';

  @override
  String homeContinueLine(int line, int total) {
    return 'خط $line از $total';
  }

  @override
  String get homeContinueEchoOn => 'پژواک روشن';

  @override
  String get mediaRelativeToday => 'امروز';

  @override
  String get mediaRelativeYesterday => 'دیروز';

  @override
  String libraryTileAdded(String date) {
    return 'افزوده‌شده $date';
  }

  @override
  String get vocabularyOverline => 'دفتر واژگان شما';

  @override
  String vocabularyReviewDueAction(int count) {
    return 'مرور $count سررسید';
  }

  @override
  String get vocabularyDueToday => 'سررسید امروز';

  @override
  String vocabularyDueEstimate(int minutes) {
    return 'واژه‌های زمان‌بندی‌شده برای امروز یا پیش‌تر · حدود $minutes دقیقه';
  }

  @override
  String get vocabularyByStatus => 'بر اساس وضعیت';

  @override
  String vocabularyDueWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count واژه در انتظارند',
      one: '$count واژه در انتظار است',
    );
    return '$_temp0';
  }

  @override
  String get vocabularyDueReviewBody =>
      'واژه‌های زمان‌بندی‌شده برای امروز یا پیش‌تر. Space کارت را برمی‌گرداند؛ ۱، ۲ و ۳ آن را امتیاز می‌دهند.';

  @override
  String vocabularyFilterValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get vocabularyFewer => 'کمتر';

  @override
  String get vocabularyMore => 'بیشتر';

  @override
  String get vocabularyProBadge => 'Pro';

  @override
  String get libraryOverlineLocal => 'روی این دستگاه';

  @override
  String get libraryOverlineCloud => 'ذخیره‌شده در حساب Enjoy شما';

  @override
  String librarySearchResults(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتیجه برای «$query»',
      one: '۱ نتیجه برای «$query»',
    );
    return '$_temp0';
  }

  @override
  String get profileSyncedFromAccount => 'همگام‌شده از حساب شما';

  @override
  String get profileCreditsToday => 'اعتبار امروز';

  @override
  String get profileCreditsUsageLink => 'مصرف';

  @override
  String get profileCreditsResetsDaily => 'روزانه بازنشانی می‌شود';

  @override
  String profileCreditsResetsWithPermanent(String count) {
    return 'روزانه بازنشانی می‌شود · به‌علاوه $count اعتبار دائمی';
  }

  @override
  String get profileCreditsRunningLow => 'اعتبار امروز تقریباً تمام شده است';

  @override
  String get profilePracticeEmptyHint =>
      'نخستین نشست پژواک خود را شروع کنید تا این‌ها پر شوند';

  @override
  String get profileMinutesUnit => 'دقیقه';

  @override
  String get profileSettingsHint =>
      'ظاهر، ارائه‌دهندگان هوش مصنوعی، ضبط، میانبرها';

  @override
  String vocabularyReviewDueValue(int count) {
    return '$count سررسید';
  }

  @override
  String get settingsSectionAccount => 'حساب';

  @override
  String get settingsSectionAccountHint => 'هویت Enjoy شما و خروج';

  @override
  String settingsAccountCreditsTodayValue(String used, String limit) {
    return '$used / $limit امروز';
  }

  @override
  String get discoverOverline => 'کانال‌های YouTube که دنبال می‌کنید';

  @override
  String get discoverRecentUploads => 'بارگذاری‌های اخیر';

  @override
  String discoverUpdatedAgo(String age) {
    return 'به‌روزشده $age';
  }

  @override
  String discoverHoursAgo(int count) {
    return '$count ساعت پیش';
  }

  @override
  String discoverDaysAgo(int count) {
    return '$count روز پیش';
  }

  @override
  String discoverMinutesAgo(int count) {
    return '$count دقیقه پیش';
  }

  @override
  String get discoverJustNow => 'همین حالا';

  @override
  String get discoverAddToLibraryAction => 'افزودن به کتابخانه';

  @override
  String get discoverStripSubscribe => 'اشتراک';

  @override
  String get subscriptionSummaryCurrentPlan => 'طرح فعلی';

  @override
  String get subscriptionSummaryStatus => 'وضعیت';

  @override
  String get subscriptionSummaryExpiration => 'انقضا';

  @override
  String get subscriptionSummaryDailyCredits => 'سقف اعتبار روزانه';

  @override
  String get subscriptionChoosePlan => 'طرح خود را انتخاب کنید';

  @override
  String get creditsUsageUtcDates => 'تاریخ‌های UTC';

  @override
  String get subscriptionPackagesLink => 'بسته‌های اعتبار';

  @override
  String get playerEchoShort => 'پژواک';

  @override
  String playerLineOfTotal(Object line, Object total) {
    return 'خط $line از $total';
  }

  @override
  String syncLastSyncToday(String time) {
    return 'امروز، $time';
  }

  @override
  String get syncRowWaiting => 'در انتظار';

  @override
  String get syncRowFailed => 'ناموفق';

  @override
  String syncRowRetries(int count) {
    return '$count تلاش';
  }

  @override
  String get syncEntityRecording => 'ضبط';

  @override
  String get syncEntityVocabulary => 'مورد واژگان';

  @override
  String get assessmentWordsSection => 'واژه‌ها';

  @override
  String get assessmentMarginOverline => 'تلفظ';

  @override
  String get assessmentLevelExcellent => 'عالی';

  @override
  String get assessmentLevelGood => 'خوب';

  @override
  String get assessmentLevelFair => 'متوسط';

  @override
  String get assessmentLevelPoor => 'نیاز به تمرین';

  @override
  String get playerMore => 'بیشتر';

  @override
  String get playerMoreTranscriptSection => 'متن گفتار';

  @override
  String get playerMoreAddSubtitleFile => 'افزودن فایل زیرنویس…';

  @override
  String get playerMoreUseEmbeddedSubtitles =>
      'استفاده از زیرنویس‌های جاسازی‌شده…';

  @override
  String get playerMoreCreateAiTranscript => 'ساخت متن گفتار هوش مصنوعی…';

  @override
  String get playerMoreTranscribeAgain => 'رونویسی دوباره…';

  @override
  String get playerMoreAddWordTimings => 'افزودن زمان‌بندی واژه‌ها و IPA';

  @override
  String get playerMoreAddIpa => 'افزودن تلفظ (IPA)';

  @override
  String get playerMoreRefreshFromCloud => 'تازه‌سازی از ابر';

  @override
  String get playerMoreEditTranscript => 'ویرایش متن گفتار';

  @override
  String get transcriptEditorTitle => 'ویرایش متن گفتار';

  @override
  String get transcriptEditorSave => 'ذخیره';

  @override
  String get transcriptEditorSaved => 'متن گفتار به‌روزرسانی شد';

  @override
  String get transcriptEditorSaveFailed =>
      'ذخیره متن گفتار ممکن نشد. دوباره تلاش کنید.';

  @override
  String get transcriptEditorInvalidTiming =>
      'شروع و مدت باید زمان‌هایی به ثانیه باشند، مثل ۱٫۲۵.';

  @override
  String get transcriptEditorEmpty => 'این رسانه متنی برای ویرایش ندارد.';

  @override
  String get transcriptEditorNoCues => 'این متن گفتار خطی برای ویرایش ندارد.';

  @override
  String get transcriptEditorDiscardTitle =>
      'ویرایش‌های ذخیره‌نشده دور انداخته شوند؟';

  @override
  String get transcriptEditorDiscardMessage =>
      'ویرایش‌های شما در این متن گفتار ذخیره نشده است.';

  @override
  String get transcriptEditorDiscardConfirm => 'دور انداختن';

  @override
  String transcriptEditorLineLabel(int index) {
    return 'خط $index';
  }

  @override
  String get transcriptEditorFieldStart => 'شروع (ثانیه)';

  @override
  String get transcriptEditorFieldDuration => 'مدت (ثانیه)';

  @override
  String get playerMoreDownloadTranscript => 'دانلود متن گفتار…';

  @override
  String get playerMoreMediaSection => 'رسانه';

  @override
  String get playerMoreEditDetails => 'ویرایش مشخصات';

  @override
  String get playerMoreExportLoopClip => 'خروجی حلقه به‌صورت کلیپ…';

  @override
  String get playerMoreExportLoopClipSuccess => 'کلیپ حلقه خروجی گرفته شد';

  @override
  String get playerMoreExportLoopClipFailed => 'خروجی کلیپ حلقه ممکن نشد';

  @override
  String get playerMoreExportLoopClipFfmpegMissing =>
      'FFmpeg روی این دستگاه در دسترس نیست';

  @override
  String get playerMoreKeyboardShortcuts => 'میانبرهای صفحه‌کلید';

  @override
  String get subtitlesPanelTitle => 'زیرنویس و نمایش';

  @override
  String get subtitlesSectionSubtitles => 'زیرنویس';

  @override
  String get subtitlesSectionDisplay => 'نمایش';

  @override
  String get transcriptTypefaceLabel => 'نوع متن';

  @override
  String get transcriptTypefaceBook => 'کتابی';

  @override
  String get transcriptTypefaceClean => 'تمیز';

  @override
  String get subtitlesHighlightSpokenWord => 'برجسته‌کردن واژه در حال گفتار';

  @override
  String get subtitlesHighlightSpokenWordHint =>
      'هر واژه را هنگام گفته‌شدن زیرخط بکش.';

  @override
  String get subtitlesIpaUnderWords => 'IPA زیر واژه‌ها';

  @override
  String get subtitlesIpaUnderWordsHint => 'برای شنیدن، روی یک واژه بزنید.';

  @override
  String get subtitlesNeedsWordTimingsMore =>
      'ابتدا زمان‌بندی واژه‌ها و IPA را بیفزایید (··· بیشتر).';

  @override
  String get subtitlesNeedsWordTimingsBelow =>
      'ابتدا زمان‌بندی واژه‌ها و IPA را بیفزایید (پایین).';

  @override
  String get subtitlesManageFromMore =>
      'متن گفتار را از ··· بیشتر بیفزایید یا جایگزین کنید.';

  @override
  String get transcriptEnrichRunningOwned => 'تولید زمان‌بندی واژه‌ها و تلفظ';

  @override
  String get transcriptEnrichRunningYoutube => 'تولید تلفظ';

  @override
  String get playerDictateShort => 'دیکته';

  @override
  String get playerDictateHintHover =>
      'دیکته · گوش کنید، سپس برای نگاه اجمالی روی خط ببرید';

  @override
  String get playerDictateHintHold => 'برای نمایش فشار دهید و نگه دارید';

  @override
  String playerDockPractisedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط تمرین شده',
      one: '۱ خط تمرین شده',
      zero: 'هنوز خطی تمرین نشده',
    );
    return '$_temp0';
  }

  @override
  String playerDockLoopingLine(int line) {
    return 'تکرار خط $line';
  }

  @override
  String playerDockLoopingLines(int start, int end) {
    return 'تکرار خطوط $start–$end';
  }

  @override
  String playerDockLoopHint(String seconds) {
    return '$seconds ثانیه · + یک خط می‌افزاید، − یکی را حذف می‌کند';
  }

  @override
  String playerDockRecordingProgress(String elapsed, String total) {
    return 'ضبط · $elapsed ثانیه از $total ثانیه';
  }

  @override
  String playerDockDictatingLine(int line) {
    return 'دیکته خط $line';
  }

  @override
  String get playerDockDictateHover => 'برای نگاه اجمالی روی خط ببرید';

  @override
  String get playerDockDictateHold => 'برای نمایش نگه دارید';

  @override
  String get playerRepeatOff => 'تکرار: خاموش';

  @override
  String get playerRepeatItem => 'تکرار این مورد';

  @override
  String get playerRepeatLoop => 'تکرار حلقه پژواک';

  @override
  String playerMarginCloseTooltip(String close) {
    return '$close · Esc';
  }

  @override
  String takeNumbered(int number) {
    return 'برداشت $number';
  }

  @override
  String takesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count برداشت',
      one: '۱ برداشت',
    );
    return '$_temp0';
  }

  @override
  String get takeNotScoredClick => 'هنوز امتیاز نگرفته · برای امتیاز کلیک کنید';

  @override
  String get takeNotScoredTap => 'هنوز امتیاز نگرفته · برای امتیاز بزنید';

  @override
  String get takesMarginTitleClick => 'برداشت‌های شما · برای پخش کلیک کنید';

  @override
  String get takesMarginTitleTap => 'برداشت‌های شما · برای پخش بزنید';

  @override
  String get takesPitchOnLoop => 'منحنی زیروبمی روی حلقه';

  @override
  String lookupInThisAudio(String time) {
    return 'در این صدا · $time';
  }

  @override
  String lookupInThisVideo(String time) {
    return 'در این ویدیو · $time';
  }

  @override
  String takeAssessmentTitle(int number) {
    return 'برداشت $number · ارزیابی';
  }

  @override
  String get settingsSectionNetwork => 'شبکه';

  @override
  String get settingsSectionNetworkHint => 'مسیریابی پروکسی و VPN';

  @override
  String get settingsNetworkProxyModeTitle => 'حالت پروکسی';

  @override
  String get settingsNetworkProxyModeSystem => 'سیستم';

  @override
  String get settingsNetworkProxyModeManual => 'دستی';

  @override
  String get settingsNetworkProxyModeDirect => 'مستقیم';

  @override
  String get settingsNetworkProxyModeHint =>
      'سیستم از پروکسی سیستم‌عامل شما پیروی می‌کند (Clash، sing-box و مانند آن). دستی از نشانی زیر استفاده می‌کند. مستقیم همه پروکسی‌ها را دور می‌زند.';

  @override
  String get settingsNetworkProxyUrlLabel => 'نشانی پروکسی';

  @override
  String get settingsNetworkProxyUrlHint =>
      '127.0.0.1:7890 یا http://host:port';

  @override
  String get settingsNetworkProxyUrlInvalid =>
      'پروکسی HTTP را به صورت host:port وارد کنید. پروکسی‌های SOCKS پشتیبانی نمی‌شوند.';

  @override
  String get settingsNetworkProxySave => 'ذخیره پروکسی';

  @override
  String get settingsNetworkProxySaved => 'تنظیمات پروکسی ذخیره شد.';

  @override
  String get settingsNetworkEffectiveTitle => 'پروکسی مؤثر';

  @override
  String get settingsNetworkEffectiveDirect => 'مستقیم (بدون پروکسی)';

  @override
  String settingsNetworkEffectiveProxy(String endpoint, String source) {
    return '$endpoint ($source)';
  }

  @override
  String get settingsNetworkTestButton => 'آزمایش اتصال';

  @override
  String get settingsNetworkTestRunning => 'در حال آزمایش…';

  @override
  String get settingsNetworkTestApi => 'Enjoy API';

  @override
  String get settingsNetworkTestYoutube => 'YouTube';

  @override
  String settingsNetworkTestOk(String label, int ms, String route) {
    return '$label: در $ms میلی‌ثانیه از $route در دسترس';
  }

  @override
  String settingsNetworkTestFail(String label, String route, String error) {
    return '$label: ناموفق از $route ($error)';
  }

  @override
  String get playerDictationVoiceMode => 'صدا';

  @override
  String get playerDictationTextMode => 'متن';

  @override
  String get playerDictationVoiceHint =>
      'گوش کنید و با صدا بازگو کنید. آماده بودید روی ضبط بزنید.';

  @override
  String get playerDictationVoiceHintHotkey =>
      'گوش کنید و با صدا بازگو کنید. آماده بودید روی ضبط بزنید یا R را فشار دهید.';

  @override
  String get playerDictationTextPlaceholder => 'آنچه می‌شنوید را تایپ کنید…';

  @override
  String playerDictationWordCountProgress(int typed, int total) {
    return '$typed از حدود $total واژه';
  }

  @override
  String get playerDictationCheckAnswer => 'بررسی پاسخ';

  @override
  String get playerDictationCheckingVoice => 'رونویسی گفتار…';

  @override
  String get playerDictationTryAgain => 'تلاش دوباره';

  @override
  String get playerDictationNextLine => 'خط بعدی';

  @override
  String get playerDictationRetryTranscription => 'تلاش دوباره برای رونویسی';

  @override
  String get playerDictationLegendCorrect => 'درست';

  @override
  String get playerDictationLegendMissed => 'ازدست‌رفته';

  @override
  String get playerDictationLegendExtra => 'اضافه';

  @override
  String playerDictationStatsCorrect(int count) {
    return '$count درست';
  }

  @override
  String playerDictationStatsMissed(int count) {
    return '$count ازدست‌رفته';
  }

  @override
  String playerDictationStatsExtra(int count) {
    return '$count اضافه';
  }

  @override
  String playerDictationPreviousAttempts(int count) {
    return 'دیکته‌های قبلی ($count)';
  }

  @override
  String playerDictationAttemptAccuracy(int accuracy) {
    return 'دقت $accuracy٪';
  }

  @override
  String get playerDictationRecordAgain => 'ضبط دوباره';

  @override
  String get playerDictationRecordRetelling => 'ضبط بازگویی';

  @override
  String get playerDictationRecordRetellingHotkey => 'ضبط بازگویی (R)';

  @override
  String get playerDictationHeaderListen => 'دیکته — گوش کنید و بازگو کنید';

  @override
  String get playerDictationHeaderChecked => 'دیکته — بررسی‌شده';

  @override
  String get playerDictationNoSpeechDetected => 'گفتاری تشخیص داده نشد';

  @override
  String get settingsAiProvidersCraftCloudNotice =>
      'Craft به‌صورت بومی روی Enjoy Cloud اجرا می‌شود (نیازی به کلید API سفارشی نیست).';

  @override
  String get craftV2Subtitle =>
      'آنچه می‌خواهید بگویید را بگویید یا بنویسید — بیان بومی فوری';

  @override
  String craftEchoToday(int count) {
    return 'پژواک امروز ($count)';
  }

  @override
  String craftDailyEchoProgress(int current, int total) {
    return 'پژواک روزانه $current / $total';
  }

  @override
  String get craftDailyEchoNext => 'بعدی';

  @override
  String get craftVariantNatural => 'طبیعی';

  @override
  String get craftVariantConcise => 'مختصر';

  @override
  String get craftVariantFormal => 'رسمی';

  @override
  String get craftUpgradeDiffLabel => 'ارتقایافته از عبارت شما';

  @override
  String craftChunkSaved(String phrase) {
    return '«$phrase» در واژگان ذخیره شد';
  }

  @override
  String get craftChunkSaveHint => 'برای ذخیره در واژگان بزنید';

  @override
  String get craftInputPlaceholder =>
      'تایپ کنید یا برای صحبت میکروفون را نگه دارید…';

  @override
  String get craftLongTextHint =>
      'متن طولانی مستقیماً در Echo Player باز می‌شود';

  @override
  String get craftEmptyTitle => 'افکار روزمره را به گفتار بومی تبدیل کنید';

  @override
  String get craftEmptyChip1 =>
      'This schedule feels too tight, let\'s push it back two days.';

  @override
  String get craftEmptyChip2 =>
      'Thanks for looking into this so quickly — I really appreciate it.';

  @override
  String get craftEmptyChip3 =>
      'Could we grab a coffee and sync up for five minutes?';

  @override
  String get craftStreamingTranscribing => 'رونویسی گفتار…';

  @override
  String get craftStreamingRewriting => 'ساخت بیان‌های بومی…';

  @override
  String get craftStreamingSynthesizing => 'سنتز صدا…';

  @override
  String get craftEntryDeletedUndo => 'ورودی حذف شد';

  @override
  String get craftUndoAction => 'واگرد';

  @override
  String get craftEditSourceTitle => 'ویرایش و ساخت دوباره';

  @override
  String get craftVoicePickerTitle => 'انتخاب صدا';

  @override
  String get craftVoiceProLocked => 'همراه با Enjoy Pro';

  @override
  String get craftMiniEchoTooltip => 'تمرین مینی‌پژواک';

  @override
  String get craftTodayLabel => 'امروز';

  @override
  String get craftYesterdayLabel => 'دیروز';

  @override
  String get craftSendAction => 'ارسال';

  @override
  String get craftDeleteAction => 'حذف';

  @override
  String get progressTitle => 'پیشرفت';

  @override
  String get progressStreakLabel => 'روز پیوسته';

  @override
  String progressBestStreak(String days) {
    return 'بهترین: $days';
  }

  @override
  String get progressPracticeTime => 'زمان تمرین';

  @override
  String get progressLast30Days => '۳۰ روز گذشته';

  @override
  String get progressRecordingsLabel => 'ضبط‌ها';

  @override
  String get progressDictationsLabel => 'دیکته‌ها';

  @override
  String get progressWordsReviewedLabel => 'واژه‌های مرورشده';

  @override
  String get progressAccuracyTitle => 'دقت دیکته';

  @override
  String get progressAccuracyEmpty =>
      'برای دیدن دقت خود، یک دیکته را کامل کنید.';

  @override
  String get progressActiveDays => 'روزهای فعال';

  @override
  String get progressEmptyTitle => 'هنوز تمرینی ثبت نشده است';

  @override
  String get progressEmptyHint =>
      'یک خط را ضبط کنید، یک دیکته را کامل کنید یا واژه‌ای را مرور کنید تا پیشرفت شما اینجا نمایش داده شود.';

  @override
  String get progressEmptyAction => 'رفتن به کتابخانه';

  @override
  String get progressToday => 'امروز';

  @override
  String progressDurationHoursMinutes(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$hoursString ساعت و $minutesString دقیقه';
  }

  @override
  String progressDurationMinutesSeconds(int minutes, int seconds) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$minutesString دقیقه و $secondsString ثانیه';
  }

  @override
  String progressDurationSeconds(int seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString ثانیه';
  }

  @override
  String get progressHistoryTitle => 'فعالیت‌های اخیر';

  @override
  String get progressHistoryRecording => 'ضبط';

  @override
  String get progressHistoryDictation => 'دیکته';

  @override
  String get progressHistoryReview => 'مرور واژه';

  @override
  String get progressMistakesTitle => 'اشتباه‌ها';

  @override
  String get progressMistakesHint =>
      'دیکته‌هایی که کامل درست نبوده‌اند، از جدید به قدیم.';

  @override
  String get progressMistakesEmptyTitle => 'اشتباهی برای مرور نیست';

  @override
  String get progressMistakesEmptyHint =>
      'یک دیکته را کامل کنید؛ هر چیزی که از دست برود اینجا فهرست می‌شود.';

  @override
  String get progressMistakesAction => 'مرور اشتباه‌ها';
}
