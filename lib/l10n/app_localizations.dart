import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi')
  ];

  /// Tên ứng dụng chính
  ///
  /// In vi, this message translates to:
  /// **'Sớ Việt Cổ Truyền'**
  String get appName;

  /// No description provided for @navHome.
  ///
  /// In vi, this message translates to:
  /// **'Đàn Lễ'**
  String get navHome;

  /// No description provided for @navPrayers.
  ///
  /// In vi, this message translates to:
  /// **'Văn Khấn'**
  String get navPrayers;

  /// No description provided for @navPetitions.
  ///
  /// In vi, this message translates to:
  /// **'Tạo Sớ'**
  String get navPetitions;

  /// No description provided for @navCalendar.
  ///
  /// In vi, this message translates to:
  /// **'Lịch Âm Dương'**
  String get navCalendar;

  /// No description provided for @navFamily.
  ///
  /// In vi, this message translates to:
  /// **'Gia Đình - Gia Tiên'**
  String get navFamily;

  /// No description provided for @navCustomers.
  ///
  /// In vi, this message translates to:
  /// **'Danh Bạ Tín Chủ'**
  String get navCustomers;

  /// No description provided for @titleSettings.
  ///
  /// In vi, this message translates to:
  /// **'Cài Đặt Đàn Lễ'**
  String get titleSettings;

  /// No description provided for @labelLanguage.
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ hiển thị'**
  String get labelLanguage;

  /// No description provided for @labelLanguageVi.
  ///
  /// In vi, this message translates to:
  /// **'Tiếng Việt'**
  String get labelLanguageVi;

  /// No description provided for @labelLanguageEn.
  ///
  /// In vi, this message translates to:
  /// **'English'**
  String get labelLanguageEn;

  /// No description provided for @sectionUX.
  ///
  /// In vi, this message translates to:
  /// **'CÀI ĐẶT GIAO DIỆN & HIỂN THỊ'**
  String get sectionUX;

  /// No description provided for @labelUsageMode.
  ///
  /// In vi, this message translates to:
  /// **'Chế độ hiển thị'**
  String get labelUsageMode;

  /// No description provided for @labelUsageModeNormal.
  ///
  /// In vi, this message translates to:
  /// **'Gia chủ (Bản thường)'**
  String get labelUsageModeNormal;

  /// No description provided for @labelUsageModeCaoTuoi.
  ///
  /// In vi, this message translates to:
  /// **'Người cao tuổi (Chữ to)'**
  String get labelUsageModeCaoTuoi;

  /// No description provided for @labelUsageModeThayCung.
  ///
  /// In vi, this message translates to:
  /// **'Thầy cúng / Pháp sư (Đầy đủ)'**
  String get labelUsageModeThayCung;

  /// No description provided for @descUsageModeNormal.
  ///
  /// In vi, this message translates to:
  /// **'Giao diện đơn giản, đầy đủ văn khấn tự làm lễ tại gia.'**
  String get descUsageModeNormal;

  /// No description provided for @descUsageModeCaoTuoi.
  ///
  /// In vi, this message translates to:
  /// **'Cỡ chữ lớn và nút bấm to, phù hợp cho người lớn tuổi.'**
  String get descUsageModeCaoTuoi;

  /// No description provided for @descUsageModeThayCung.
  ///
  /// In vi, this message translates to:
  /// **'Giao diện đầy đủ, quản lý bách gia tín chủ và in sớ nhanh chóng.'**
  String get descUsageModeThayCung;

  /// No description provided for @labelDisplayMode.
  ///
  /// In vi, this message translates to:
  /// **'Màu sắc giao diện'**
  String get labelDisplayMode;

  /// No description provided for @themeModeLight.
  ///
  /// In vi, this message translates to:
  /// **'Sáng (Nhật Quang)'**
  String get themeModeLight;

  /// No description provided for @themeModeDark.
  ///
  /// In vi, this message translates to:
  /// **'Tối (Nguyệt Dạ - Dịu mắt)'**
  String get themeModeDark;

  /// No description provided for @themeModeSystem.
  ///
  /// In vi, this message translates to:
  /// **'Tự động (Theo hệ thống)'**
  String get themeModeSystem;

  /// No description provided for @themeModeAutoTime.
  ///
  /// In vi, this message translates to:
  /// **'Tự động theo giờ cúng'**
  String get themeModeAutoTime;

  /// No description provided for @themeModeAutoTimeSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển tối từ {start}h đến {end}h hôm sau'**
  String themeModeAutoTimeSubtitle(String start, String end);

  /// No description provided for @labelThemeAutoTimeSettings.
  ///
  /// In vi, this message translates to:
  /// **'Cài đặt hẹn giờ tối'**
  String get labelThemeAutoTimeSettings;

  /// No description provided for @labelThemeAutoTimeStart.
  ///
  /// In vi, this message translates to:
  /// **'Giờ bắt đầu tối'**
  String get labelThemeAutoTimeStart;

  /// No description provided for @labelThemeAutoTimeEnd.
  ///
  /// In vi, this message translates to:
  /// **'Giờ bắt đầu sáng'**
  String get labelThemeAutoTimeEnd;

  /// No description provided for @labelThemeAutoTimeRange.
  ///
  /// In vi, this message translates to:
  /// **'Khung giờ tối: Từ {start}:00 đến {end}:00'**
  String labelThemeAutoTimeRange(String start, String end);

  /// No description provided for @labelFontSize.
  ///
  /// In vi, this message translates to:
  /// **'Cỡ chữ văn khấn'**
  String get labelFontSize;

  /// No description provided for @descFontSizeNormal.
  ///
  /// In vi, this message translates to:
  /// **'Điều chỉnh kích thước chữ văn khấn phù hợp với mắt đọc.'**
  String get descFontSizeNormal;

  /// No description provided for @descFontSizeCaoTuoi.
  ///
  /// In vi, this message translates to:
  /// **'Tự động phóng to chữ cho các cụ dễ đọc.'**
  String get descFontSizeCaoTuoi;

  /// No description provided for @labelVoiceReading.
  ///
  /// In vi, this message translates to:
  /// **'Giọng đọc văn khấn (TTS)'**
  String get labelVoiceReading;

  /// No description provided for @descVoiceReadingOn.
  ///
  /// In vi, this message translates to:
  /// **'Đang bật - sử dụng giọng đọc máy'**
  String get descVoiceReadingOn;

  /// No description provided for @descVoiceReadingOff.
  ///
  /// In vi, this message translates to:
  /// **'Đang tắt (Đọc thầm)'**
  String get descVoiceReadingOff;

  /// No description provided for @sectionSupport.
  ///
  /// In vi, this message translates to:
  /// **'HƯỚNG DẪN & THỬ GIỌNG'**
  String get sectionSupport;

  /// No description provided for @btnReplayOnboarding.
  ///
  /// In vi, this message translates to:
  /// **'Xem lại hướng dẫn ban đầu'**
  String get btnReplayOnboarding;

  /// No description provided for @btnReplayOnboardingSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Mở lại hướng dẫn các bước khi mới cài app'**
  String get btnReplayOnboardingSubtitle;

  /// No description provided for @btnTestVoice.
  ///
  /// In vi, this message translates to:
  /// **'Thử giọng đọc'**
  String get btnTestVoice;

  /// No description provided for @btnTestVoiceSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Phát thử giọng đọc văn khấn của máy'**
  String get btnTestVoiceSubtitle;

  /// No description provided for @msgTestVoiceSpeaker.
  ///
  /// In vi, this message translates to:
  /// **'Nam mô A Di Đà Phật. Đây là giọng đọc thử nghiệm văn khấn của ứng dụng Sớ Việt.'**
  String get msgTestVoiceSpeaker;

  /// No description provided for @sectionAppInfo.
  ///
  /// In vi, this message translates to:
  /// **'THÔNG TIN ỨNG DỤNG'**
  String get sectionAppInfo;

  /// No description provided for @labelVersion.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản hiện tại'**
  String get labelVersion;

  /// No description provided for @labelReferences.
  ///
  /// In vi, this message translates to:
  /// **'Tài liệu cổ tham khảo'**
  String get labelReferences;

  /// No description provided for @labelReferencesContent.
  ///
  /// In vi, this message translates to:
  /// **'Văn khấn cổ truyền Việt Nam - Trương Thìn\nViệt Nam phong tục - Phan Kế Bính\nĐất lề quê thói - Nhất Thanh'**
  String get labelReferencesContent;

  /// No description provided for @labelDedication.
  ///
  /// In vi, this message translates to:
  /// **'Lời cảm ơn & Tác giả'**
  String get labelDedication;

  /// No description provided for @labelDedicationContent.
  ///
  /// In vi, this message translates to:
  /// **'Ứng dụng kính dâng Mẹ hiền - Thầy Vũ Thị Minh.\nTác giả: Thầy Vũ Thị Minh - Nội Duệ - Tiên Du - Bắc Ninh.'**
  String get labelDedicationContent;

  /// No description provided for @titleDisclaimer.
  ///
  /// In vi, this message translates to:
  /// **'LƯU Ý THÀNH TÂM'**
  String get titleDisclaimer;

  /// No description provided for @msgResetOnboardingSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã cài lại hướng dẫn ban đầu. Vui lòng mở lại app để xem.'**
  String get msgResetOnboardingSuccess;

  /// No description provided for @onboardSkip.
  ///
  /// In vi, this message translates to:
  /// **'Lướt qua'**
  String get onboardSkip;

  /// No description provided for @onboardBack.
  ///
  /// In vi, this message translates to:
  /// **'← Trở lại'**
  String get onboardBack;

  /// No description provided for @onboardNext.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục →'**
  String get onboardNext;

  /// No description provided for @onboardFinish.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tất ✓'**
  String get onboardFinish;

  /// No description provided for @onboardSelectModeError.
  ///
  /// In vi, this message translates to:
  /// **'Kính xin chọn chế độ sử dụng phù hợp trước khi tiếp tục'**
  String get onboardSelectModeError;

  /// No description provided for @onboard1Title.
  ///
  /// In vi, this message translates to:
  /// **'Chào mừng đến với Sớ Việt Cổ Truyền'**
  String get onboard1Title;

  /// No description provided for @onboard1Desc.
  ///
  /// In vi, this message translates to:
  /// **'Ứng dụng kính dâng Mẹ hiền: Thầy Vũ Thị Minh (Nội Duệ - Tiên Du - Bắc Ninh)'**
  String get onboard1Desc;

  /// No description provided for @onboard1Voice.
  ///
  /// In vi, this message translates to:
  /// **'Kính chào bách gia! Đây là trợ lý Sớ Việt Cổ Truyền. Ứng dụng này kính dâng Mẹ hiền là Thầy Vũ Thị Minh, ngụ tại Nội Duệ, Tiên Du, Bắc Ninh. Trợ lý giúp bách gia soạn sớ điệp và tra cứu văn khấn cổ truyền thành kính.'**
  String get onboard1Voice;

  /// No description provided for @onboard2Title.
  ///
  /// In vi, this message translates to:
  /// **'Chế độ sử dụng mong muốn?'**
  String get onboard2Title;

  /// No description provided for @onboard2Desc.
  ///
  /// In vi, this message translates to:
  /// **'Chọn chế độ phù hợp nhất để hiển thị chữ và tính năng tốt nhất.'**
  String get onboard2Desc;

  /// No description provided for @onboard2Voice.
  ///
  /// In vi, this message translates to:
  /// **'Bách gia sử dụng thế nào? Vui lòng chọn một trong ba chế độ. Tôi sẽ tự động sắp xếp giao diện phù hợp nhất.'**
  String get onboard2Voice;

  /// No description provided for @onboard3Title.
  ///
  /// In vi, this message translates to:
  /// **'Soạn sớ điệp dễ dàng'**
  String get onboard3Title;

  /// No description provided for @onboard3Desc.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ cần ghi thông tin tín chủ, ứng dụng tự viết sớ điệp theo cổ luật và xuất PDF để ấn tống.'**
  String get onboard3Desc;

  /// No description provided for @onboard3Voice.
  ///
  /// In vi, this message translates to:
  /// **'Để lập sớ khấn, bách gia chỉ cần nhập danh tính, bản mệnh tín chủ và gia cảnh. Hệ thống sẽ tự thiết lập sớ điệp theo khuôn mẫu truyền thống cổ xưa.'**
  String get onboard3Voice;

  /// No description provided for @onboard4Title.
  ///
  /// In vi, this message translates to:
  /// **'Thính nghe trì tụng'**
  String get onboard4Title;

  /// No description provided for @onboard4Desc.
  ///
  /// In vi, this message translates to:
  /// **'Khởi nút âm thanh tại mỗi khoa cúng để thính giọng trì tụng rõ ràng từng câu.'**
  String get onboard4Desc;

  /// No description provided for @onboard4Voice.
  ///
  /// In vi, this message translates to:
  /// **'Nếu chưa thuộc lòng khoa cúng bản văn, hãy bấm nút trì tụng màu đỏ. Hệ thống sẽ khởi thanh đọc to rõ ràng từng lời cẩn cáo.'**
  String get onboard4Voice;

  /// No description provided for @onboard5Title.
  ///
  /// In vi, this message translates to:
  /// **'Đàn tràng hoàn mãn!'**
  String get onboard5Title;

  /// No description provided for @onboard5Desc.
  ///
  /// In vi, this message translates to:
  /// **'Bách gia có thể bắt đầu tác pháp hành lễ. Cầu chúc vạn sự cát tường, bình an hộ trì!'**
  String get onboard5Desc;

  /// No description provided for @onboard5Voice.
  ///
  /// In vi, this message translates to:
  /// **'Thiết lập hoàn mãn! Bây giờ bách gia có thể bắt đầu sử dụng. Kính chúc bách gia trăm họ luôn bình an, gia đạo khang thái, vạn sự hanh thông cát tường!'**
  String get onboard5Voice;

  /// No description provided for @homeTitle.
  ///
  /// In vi, this message translates to:
  /// **'VĂN KHẤN VŨ MINH'**
  String get homeTitle;

  /// No description provided for @homeTooltipDedication.
  ///
  /// In vi, this message translates to:
  /// **'Lời Cảm Niệm'**
  String get homeTooltipDedication;

  /// No description provided for @homeToday.
  ///
  /// In vi, this message translates to:
  /// **'Nhật kỳ hôm nay'**
  String get homeToday;

  /// No description provided for @homeSolarLabel.
  ///
  /// In vi, this message translates to:
  /// **'Dương lịch'**
  String get homeSolarLabel;

  /// No description provided for @homeTietKhi.
  ///
  /// In vi, this message translates to:
  /// **'Tiết'**
  String get homeTietKhi;

  /// No description provided for @homeQuickActionLapSo.
  ///
  /// In vi, this message translates to:
  /// **'Soạn Sớ'**
  String get homeQuickActionLapSo;

  /// No description provided for @homeQuickActionVanKhan.
  ///
  /// In vi, this message translates to:
  /// **'Văn Khấn'**
  String get homeQuickActionVanKhan;

  /// No description provided for @homeQuickActionNghiLe.
  ///
  /// In vi, this message translates to:
  /// **'Nghi Lễ'**
  String get homeQuickActionNghiLe;

  /// No description provided for @homeQuickActionLich.
  ///
  /// In vi, this message translates to:
  /// **'Cát Tường'**
  String get homeQuickActionLich;

  /// No description provided for @homeLiturgyPopular.
  ///
  /// In vi, this message translates to:
  /// **'🪷 Bài Văn Khấn Phổ Biến'**
  String get homeLiturgyPopular;

  /// No description provided for @homeLiturgyReference.
  ///
  /// In vi, this message translates to:
  /// **'🏯 Nghi Lễ Tham Khảo'**
  String get homeLiturgyReference;

  /// No description provided for @homeLiturgyInTab.
  ///
  /// In vi, this message translates to:
  /// **'Nghi lễ này đã có sẵn trong mục Văn Khấn'**
  String get homeLiturgyInTab;

  /// No description provided for @dialogDedicationTitle.
  ///
  /// In vi, this message translates to:
  /// **'🪷 LỜI CẢM TÂM THÀNH KÍNH 🪷'**
  String get dialogDedicationTitle;

  /// No description provided for @dialogDedicationSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Ứng dụng \"Sớ Việt Cổ Truyền\" được xây dựng kính dâng lên Mẹ hiền:'**
  String get dialogDedicationSubtitle;

  /// No description provided for @dialogDedicationWish.
  ///
  /// In vi, this message translates to:
  /// **'Kính chúc Mẹ luôn bình an, mạnh khỏe, an lạc, vạn sự cát tường, mãi là bóng mát bồ đề che chở cho con cháu đạo tâm vững bền.'**
  String get dialogDedicationWish;

  /// No description provided for @dialogDedicationButton.
  ///
  /// In vi, this message translates to:
  /// **'Cảm niệm thành kính 🪷'**
  String get dialogDedicationButton;

  /// No description provided for @liturgiesLibrary.
  ///
  /// In vi, this message translates to:
  /// **'Thư viện văn khấn'**
  String get liturgiesLibrary;

  /// No description provided for @tabLiturgy.
  ///
  /// In vi, this message translates to:
  /// **'Văn khấn'**
  String get tabLiturgy;

  /// No description provided for @tabRites.
  ///
  /// In vi, this message translates to:
  /// **'Nghi lễ'**
  String get tabRites;

  /// No description provided for @liturgiesSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm văn khấn...'**
  String get liturgiesSearchHint;

  /// No description provided for @liturgiesFilterAll.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả'**
  String get liturgiesFilterAll;

  /// No description provided for @liturgiesNoResults.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy văn khấn nào'**
  String get liturgiesNoResults;

  /// No description provided for @liturgiesDetailTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bài khấn'**
  String get liturgiesDetailTitle;

  /// No description provided for @liturgiesDetailLeVat.
  ///
  /// In vi, this message translates to:
  /// **'🍎 Lễ vật'**
  String get liturgiesDetailLeVat;

  /// No description provided for @liturgiesDetailVanKhan.
  ///
  /// In vi, this message translates to:
  /// **'📜 Văn khấn'**
  String get liturgiesDetailVanKhan;

  /// No description provided for @liturgiesDetailHuongDanDoc.
  ///
  /// In vi, this message translates to:
  /// **'📖 Hướng dẫn đọc'**
  String get liturgiesDetailHuongDanDoc;

  /// No description provided for @liturgiesDetailKiengKy.
  ///
  /// In vi, this message translates to:
  /// **'⚠️ Kiêng kỵ'**
  String get liturgiesDetailKiengKy;

  /// No description provided for @liturgiesDetailNguon.
  ///
  /// In vi, this message translates to:
  /// **'Nguồn'**
  String get liturgiesDetailNguon;

  /// No description provided for @liturgiesDetailBtnRead.
  ///
  /// In vi, this message translates to:
  /// **'Đọc khấn & Nhắc chữ'**
  String get liturgiesDetailBtnRead;

  /// No description provided for @liturgiesDetailBtnSize.
  ///
  /// In vi, this message translates to:
  /// **'Cỡ chữ'**
  String get liturgiesDetailBtnSize;

  /// No description provided for @liturgiesDetailBtnShare.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ'**
  String get liturgiesDetailBtnShare;

  /// No description provided for @liturgiesDetailBtnCopy.
  ///
  /// In vi, this message translates to:
  /// **'Sao chép'**
  String get liturgiesDetailBtnCopy;

  /// No description provided for @liturgiesDetailCopied.
  ///
  /// In vi, this message translates to:
  /// **'Đã sao chép văn khấn'**
  String get liturgiesDetailCopied;

  /// No description provided for @liturgiesDetailTTSGuide.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có thể bấm nút loa ở góc trên để nghe đọc toàn bộ bài văn khấn bằng giọng nói của hệ điều hành.'**
  String get liturgiesDetailTTSGuide;

  /// No description provided for @calendarTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lịch âm'**
  String get calendarTitle;

  /// No description provided for @calendarToday.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay'**
  String get calendarToday;

  /// No description provided for @calendarLeapMonth.
  ///
  /// In vi, this message translates to:
  /// **'(nhuận)'**
  String get calendarLeapMonth;

  /// No description provided for @calendarMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng {month} Âm'**
  String calendarMonth(String month);

  /// No description provided for @calendarYear.
  ///
  /// In vi, this message translates to:
  /// **'Năm {year}'**
  String calendarYear(String year);

  /// No description provided for @calendarCanChiDay.
  ///
  /// In vi, this message translates to:
  /// **'Can chi ngày'**
  String get calendarCanChiDay;

  /// No description provided for @calendarCanChiMonth.
  ///
  /// In vi, this message translates to:
  /// **'Can chi tháng'**
  String get calendarCanChiMonth;

  /// No description provided for @calendarTietKhi.
  ///
  /// In vi, this message translates to:
  /// **'Tiết khí'**
  String get calendarTietKhi;

  /// No description provided for @calendarVias.
  ///
  /// In vi, this message translates to:
  /// **'🌸 Các ngày vía trong tháng'**
  String get calendarVias;

  /// No description provided for @calendarViaDetail.
  ///
  /// In vi, this message translates to:
  /// **'Ngày {day}/{month} âm'**
  String calendarViaDetail(String day, String month);

  /// No description provided for @calendarGoodDay.
  ///
  /// In vi, this message translates to:
  /// **'CÁT'**
  String get calendarGoodDay;

  /// No description provided for @calendarBadDay.
  ///
  /// In vi, this message translates to:
  /// **'KỴ'**
  String get calendarBadDay;

  /// No description provided for @calendarTrachCatTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đánh giá ngày'**
  String get calendarTrachCatTitle;

  /// No description provided for @calendarHoangDaoTitle.
  ///
  /// In vi, this message translates to:
  /// **'☀️ Giờ hoàng đạo cát lành:'**
  String get calendarHoangDaoTitle;

  /// No description provided for @calendarCrossLiturgyTitle.
  ///
  /// In vi, this message translates to:
  /// **'📜 Khóa lễ & Văn khấn khuyên dùng:'**
  String get calendarCrossLiturgyTitle;

  /// No description provided for @calendarCrossNoLiturgy.
  ///
  /// In vi, this message translates to:
  /// **'Không có nghi lễ gợi ý đặc biệt nào.'**
  String get calendarCrossNoLiturgy;

  /// No description provided for @calendarCrossPrayerLabel.
  ///
  /// In vi, this message translates to:
  /// **'Bài văn khấn đọc lễ:'**
  String get calendarCrossPrayerLabel;

  /// No description provided for @calendarCrossSoLabel.
  ///
  /// In vi, this message translates to:
  /// **'Sớ điền gia chủ tương ứng:'**
  String get calendarCrossSoLabel;

  /// No description provided for @calendarCrossSoPrefilled.
  ///
  /// In vi, this message translates to:
  /// **'Đã thiết lập Tạo sớ: {name} cho ngày {date}'**
  String calendarCrossSoPrefilled(String name, String date);

  /// No description provided for @petitionCreateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tạo sớ'**
  String get petitionCreateTitle;

  /// No description provided for @petitionPreviewTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xem trước sớ tự động 📜'**
  String get petitionPreviewTitle;

  /// No description provided for @petitionDisplayHanTuVaPhienAm.
  ///
  /// In vi, this message translates to:
  /// **'Hán tự + Phiên âm'**
  String get petitionDisplayHanTuVaPhienAm;

  /// No description provided for @petitionDisplayPhienAmOnly.
  ///
  /// In vi, this message translates to:
  /// **'Phiên âm Hán-Việt'**
  String get petitionDisplayPhienAmOnly;

  /// No description provided for @petitionDisplayNghiaVietOnly.
  ///
  /// In vi, this message translates to:
  /// **'Nghĩa Việt'**
  String get petitionDisplayNghiaVietOnly;

  /// No description provided for @petitionQuickAddThanhVien.
  ///
  /// In vi, this message translates to:
  /// **'Thêm nhanh thành viên'**
  String get petitionQuickAddThanhVien;

  /// No description provided for @custGiaQuyen.
  ///
  /// In vi, this message translates to:
  /// **'Gia quyến'**
  String get custGiaQuyen;

  /// No description provided for @custThayCung.
  ///
  /// In vi, this message translates to:
  /// **'Tín chủ'**
  String get custThayCung;

  /// No description provided for @petitionCustLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tín chủ'**
  String get petitionCustLabel;

  /// No description provided for @petitionCustEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có tín chủ trong danh bạ. Bạn vẫn có thể nhập tay thông tin tín chủ để tạo sớ.'**
  String get petitionCustEmpty;

  /// No description provided for @petitionFamilySelect.
  ///
  /// In vi, this message translates to:
  /// **'👨‍👩‍👧 Chọn thành viên ({selected}/{total})'**
  String petitionFamilySelect(String selected, String total);

  /// No description provided for @petitionSelectAll.
  ///
  /// In vi, this message translates to:
  /// **'Chọn tất cả'**
  String get petitionSelectAll;

  /// No description provided for @petitionDeselectAll.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ chọn tất cả'**
  String get petitionDeselectAll;

  /// No description provided for @petitionFormHoTen.
  ///
  /// In vi, this message translates to:
  /// **'Họ và tên tín chủ *'**
  String get petitionFormHoTen;

  /// No description provided for @petitionFormNamSinh.
  ///
  /// In vi, this message translates to:
  /// **'Năm sinh / tuổi *'**
  String get petitionFormNamSinh;

  /// No description provided for @petitionFormDiaChi.
  ///
  /// In vi, this message translates to:
  /// **'Địa chỉ (thôn/xã/huyện/tỉnh) *'**
  String get petitionFormDiaChi;

  /// No description provided for @petitionFormTenNguoi.
  ///
  /// In vi, this message translates to:
  /// **'Tên người được cúng *'**
  String get petitionFormTenNguoi;

  /// No description provided for @petitionFormMucDich.
  ///
  /// In vi, this message translates to:
  /// **'Mục đích cúng'**
  String get petitionFormMucDich;

  /// No description provided for @petitionFormNgayLe.
  ///
  /// In vi, this message translates to:
  /// **'Ngày làm lễ (Xem ngày tốt)'**
  String get petitionFormNgayLe;

  /// No description provided for @petitionActionIn.
  ///
  /// In vi, this message translates to:
  /// **'In sớ'**
  String get petitionActionIn;

  /// No description provided for @petitionActionShare.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ'**
  String get petitionActionShare;

  /// No description provided for @petitionButtonHuy.
  ///
  /// In vi, this message translates to:
  /// **'Hủy'**
  String get petitionButtonHuy;

  /// No description provided for @petitionButtonChon.
  ///
  /// In vi, this message translates to:
  /// **'Chọn'**
  String get petitionButtonChon;

  /// No description provided for @petitionTitleGiaChu.
  ///
  /// In vi, this message translates to:
  /// **'Gia chủ gia quyến'**
  String get petitionTitleGiaChu;

  /// No description provided for @petitionFormHoTenHelper.
  ///
  /// In vi, this message translates to:
  /// **'Nhập họ tên đầy đủ'**
  String get petitionFormHoTenHelper;

  /// No description provided for @petitionFormNamSinhHelper.
  ///
  /// In vi, this message translates to:
  /// **'Nhập năm sinh (ví dụ: 1980) hoặc số tuổi'**
  String get petitionFormNamSinhHelper;

  /// No description provided for @petitionFormDiaChiHelper.
  ///
  /// In vi, this message translates to:
  /// **'Nhập địa chỉ đầy đủ để in vào sớ'**
  String get petitionFormDiaChiHelper;

  /// No description provided for @petitionFormTenNguoiHelper.
  ///
  /// In vi, this message translates to:
  /// **'Tên hương linh hoặc đối tượng cúng lễ'**
  String get petitionFormTenNguoiHelper;

  /// No description provided for @petitionFormHoTenError.
  ///
  /// In vi, this message translates to:
  /// **'Kính xin nhập họ tên tín chủ'**
  String get petitionFormHoTenError;

  /// No description provided for @petitionFormNamSinhError.
  ///
  /// In vi, this message translates to:
  /// **'Kính xin nhập năm sinh hoặc tuổi'**
  String get petitionFormNamSinhError;

  /// No description provided for @petitionFormDiaChiError.
  ///
  /// In vi, this message translates to:
  /// **'Kính xin nhập địa chỉ hành lễ'**
  String get petitionFormDiaChiError;

  /// No description provided for @petitionFormTenNguoiError.
  ///
  /// In vi, this message translates to:
  /// **'Kính xin nhập danh tính người nhận lễ'**
  String get petitionFormTenNguoiError;

  /// No description provided for @petitionTitleChonTinChu.
  ///
  /// In vi, this message translates to:
  /// **'0. Chọn tín chủ'**
  String get petitionTitleChonTinChu;

  /// No description provided for @petitionTitleChonLoaiSo.
  ///
  /// In vi, this message translates to:
  /// **'1. Chọn loại sớ'**
  String get petitionTitleChonLoaiSo;

  /// No description provided for @petitionTitleChiTietLe.
  ///
  /// In vi, this message translates to:
  /// **'3. Chi tiết lễ'**
  String get petitionTitleChiTietLe;

  /// No description provided for @petitionHintCaoTuoi.
  ///
  /// In vi, this message translates to:
  /// **'Mẹo: chỉ cần nhập 3 mục chính là họ tên, năm sinh/tuổi và địa chỉ. Sau đó bấm “Xem trước sớ”.'**
  String get petitionHintCaoTuoi;

  /// No description provided for @petitionActionPreview.
  ///
  /// In vi, this message translates to:
  /// **'XEM TRƯỚC SỚ'**
  String get petitionActionPreview;

  /// No description provided for @petitionActionPreviewThayCung.
  ///
  /// In vi, this message translates to:
  /// **'XEM TRƯỚC SỚ CHO TÍN CHỦ'**
  String get petitionActionPreviewThayCung;

  /// No description provided for @petitionNoMembers.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có thành viên nào.'**
  String get petitionNoMembers;

  /// No description provided for @petitionNoSelectedMembers.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có thành viên gia đình được chọn.'**
  String get petitionNoSelectedMembers;

  /// No description provided for @petitionHintSelectMulti.
  ///
  /// In vi, this message translates to:
  /// **'✅ Đã chọn {count} thành viên. Sẽ tạo {count} sớ trong 1 file PDF.'**
  String petitionHintSelectMulti(String count);

  /// No description provided for @petitionHintSelectPrompt.
  ///
  /// In vi, this message translates to:
  /// **'Mẹo: chọn sẵn tín chủ để tự điền họ tên, tuổi và địa chỉ, giúp viết nhiều sớ nhanh hơn.'**
  String get petitionHintSelectPrompt;

  /// No description provided for @monthShort.
  ///
  /// In vi, this message translates to:
  /// **'Thg'**
  String get monthShort;

  /// No description provided for @catGiaTien.
  ///
  /// In vi, this message translates to:
  /// **'Gia Tiên'**
  String get catGiaTien;

  /// No description provided for @catThoCong.
  ///
  /// In vi, this message translates to:
  /// **'Thổ Công'**
  String get catThoCong;

  /// No description provided for @catThanTai.
  ///
  /// In vi, this message translates to:
  /// **'Thần Tài'**
  String get catThanTai;

  /// No description provided for @catDenPhu.
  ///
  /// In vi, this message translates to:
  /// **'Đền Phủ'**
  String get catDenPhu;

  /// No description provided for @catChua.
  ///
  /// In vi, this message translates to:
  /// **'Chùa chiền'**
  String get catChua;

  /// No description provided for @catTuPhu.
  ///
  /// In vi, this message translates to:
  /// **'Tứ Phủ'**
  String get catTuPhu;

  /// No description provided for @catNghiLeDacBiet.
  ///
  /// In vi, this message translates to:
  /// **'Nghi lễ đặc biệt'**
  String get catNghiLeDacBiet;

  /// No description provided for @catKhoaNghi.
  ///
  /// In vi, this message translates to:
  /// **'Khoa nghi chuyên nghiệp'**
  String get catKhoaNghi;

  /// No description provided for @btnCancel.
  ///
  /// In vi, this message translates to:
  /// **'Hủy'**
  String get btnCancel;

  /// No description provided for @btnSave.
  ///
  /// In vi, this message translates to:
  /// **'Lưu'**
  String get btnSave;

  /// No description provided for @btnDelete.
  ///
  /// In vi, this message translates to:
  /// **'Xóa'**
  String get btnDelete;

  /// No description provided for @btnAdd.
  ///
  /// In vi, this message translates to:
  /// **'Thêm'**
  String get btnAdd;

  /// No description provided for @btnEdit.
  ///
  /// In vi, this message translates to:
  /// **'Sửa'**
  String get btnEdit;

  /// No description provided for @titleFamily.
  ///
  /// In vi, this message translates to:
  /// **'Gia đình - Gia tiên'**
  String get titleFamily;

  /// No description provided for @emptyFamily.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có thông tin gia tiên'**
  String get emptyFamily;

  /// No description provided for @emptyFamilySubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Thêm gia tiên để dễ dàng cúng giỗ và tạo sớ'**
  String get emptyFamilySubtitle;

  /// No description provided for @btnFamilyAdd.
  ///
  /// In vi, this message translates to:
  /// **'Thêm gia tiên'**
  String get btnFamilyAdd;

  /// No description provided for @labelTenHuy.
  ///
  /// In vi, this message translates to:
  /// **'Tên húy: {name}'**
  String labelTenHuy(String name);

  /// No description provided for @labelGioDay.
  ///
  /// In vi, this message translates to:
  /// **'Giỗ: {day}/{month} âm'**
  String labelGioDay(String day, String month);

  /// No description provided for @dialogDeleteFamilyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xóa gia tiên?'**
  String get dialogDeleteFamilyTitle;

  /// No description provided for @dialogDeleteFamilyConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có chắc muốn xóa {name}?'**
  String dialogDeleteFamilyConfirm(String name);

  /// No description provided for @formFamilyHoTen.
  ///
  /// In vi, this message translates to:
  /// **'Họ tên *'**
  String get formFamilyHoTen;

  /// No description provided for @formFamilyTenHuy.
  ///
  /// In vi, this message translates to:
  /// **'Tên húy (nếu có)'**
  String get formFamilyTenHuy;

  /// No description provided for @formFamilyQuanHe.
  ///
  /// In vi, this message translates to:
  /// **'Quan hệ'**
  String get formFamilyQuanHe;

  /// No description provided for @formFamilyNgayGio.
  ///
  /// In vi, this message translates to:
  /// **'Ngày giỗ (âm)'**
  String get formFamilyNgayGio;

  /// No description provided for @formFamilyThangGio.
  ///
  /// In vi, this message translates to:
  /// **'Tháng giỗ (âm)'**
  String get formFamilyThangGio;

  /// No description provided for @relationOngNoi.
  ///
  /// In vi, this message translates to:
  /// **'Ông nội'**
  String get relationOngNoi;

  /// No description provided for @relationBaNoi.
  ///
  /// In vi, this message translates to:
  /// **'Bà nội'**
  String get relationBaNoi;

  /// No description provided for @relationOngNgoai.
  ///
  /// In vi, this message translates to:
  /// **'Ông ngoại'**
  String get relationOngNgoai;

  /// No description provided for @relationBaNgoai.
  ///
  /// In vi, this message translates to:
  /// **'Bà ngoại'**
  String get relationBaNgoai;

  /// No description provided for @relationCha.
  ///
  /// In vi, this message translates to:
  /// **'Cha'**
  String get relationCha;

  /// No description provided for @relationMe.
  ///
  /// In vi, this message translates to:
  /// **'Mẹ'**
  String get relationMe;

  /// No description provided for @relationAnh.
  ///
  /// In vi, this message translates to:
  /// **'Anh'**
  String get relationAnh;

  /// No description provided for @relationChi.
  ///
  /// In vi, this message translates to:
  /// **'Chị'**
  String get relationChi;

  /// No description provided for @relationEm.
  ///
  /// In vi, this message translates to:
  /// **'Em'**
  String get relationEm;

  /// No description provided for @relationBac.
  ///
  /// In vi, this message translates to:
  /// **'Bác'**
  String get relationBac;

  /// No description provided for @relationCo.
  ///
  /// In vi, this message translates to:
  /// **'Cô'**
  String get relationCo;

  /// No description provided for @relationChu.
  ///
  /// In vi, this message translates to:
  /// **'Chú'**
  String get relationChu;

  /// No description provided for @relationCu.
  ///
  /// In vi, this message translates to:
  /// **'Cụ'**
  String get relationCu;

  /// No description provided for @relationKhac.
  ///
  /// In vi, this message translates to:
  /// **'Khác'**
  String get relationKhac;

  /// No description provided for @searchHintDevotees.
  ///
  /// In vi, this message translates to:
  /// **'Tìm theo tên, địa chỉ, SĐT...'**
  String get searchHintDevotees;

  /// No description provided for @totalDevotees.
  ///
  /// In vi, this message translates to:
  /// **'Tổng: {count} tín chủ'**
  String totalDevotees(String count);

  /// No description provided for @emptyDevotees.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có thông tin tín chủ'**
  String get emptyDevotees;

  /// No description provided for @emptyDevoteesSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Thêm thông tin tín chủ để quản lý và tạo sớ dễ dàng hơn.'**
  String get emptyDevoteesSubtitle;

  /// No description provided for @btnAddNew.
  ///
  /// In vi, this message translates to:
  /// **'THÊM NGAY'**
  String get btnAddNew;

  /// No description provided for @labelAge.
  ///
  /// In vi, this message translates to:
  /// **'Tuổi: {age}'**
  String labelAge(String age);

  /// No description provided for @labelSoName.
  ///
  /// In vi, this message translates to:
  /// **'Sớ: {name}'**
  String labelSoName(String name);

  /// No description provided for @labelBanKhoanPhapDanh.
  ///
  /// In vi, this message translates to:
  /// **'Bán khoán: {name}'**
  String labelBanKhoanPhapDanh(String name);

  /// No description provided for @labelFormattedAddress.
  ///
  /// In vi, this message translates to:
  /// **'Sớ ngược: {address}'**
  String labelFormattedAddress(String address);

  /// No description provided for @btnCreatePetitionForCustomer.
  ///
  /// In vi, this message translates to:
  /// **'📜 TẠO SỚ CHO TÍN CHỦ NÀY'**
  String get btnCreatePetitionForCustomer;

  /// No description provided for @titleMembersCount.
  ///
  /// In vi, this message translates to:
  /// **'👨‍👩‍👧 THÀNH VIÊN ({count})'**
  String titleMembersCount(String count);

  /// No description provided for @btnDeselect.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ chọn'**
  String get btnDeselect;

  /// No description provided for @btnSelectAll.
  ///
  /// In vi, this message translates to:
  /// **'Chọn tất cả'**
  String get btnSelectAll;

  /// No description provided for @btnMemberAdd.
  ///
  /// In vi, this message translates to:
  /// **'Thêm thành viên'**
  String get btnMemberAdd;

  /// No description provided for @labelRelation.
  ///
  /// In vi, this message translates to:
  /// **'Mối quan hệ'**
  String get labelRelation;

  /// No description provided for @dialogEditMemberTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sửa thành viên'**
  String get dialogEditMemberTitle;

  /// No description provided for @dialogDeleteMemberConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận xóa thành viên {name}?'**
  String dialogDeleteMemberConfirm(String name);

  /// No description provided for @titleSchedules.
  ///
  /// In vi, this message translates to:
  /// **'LỊCH LỄ SẮP TỚI (7 NGÀY CẬN KỀ)'**
  String get titleSchedules;

  /// No description provided for @emptySchedules.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có lịch lễ nào.'**
  String get emptySchedules;

  /// No description provided for @btnScheduleAdd.
  ///
  /// In vi, this message translates to:
  /// **'Thêm lịch cúng'**
  String get btnScheduleAdd;

  /// No description provided for @dialogAddScheduleTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thêm lịch lễ mới'**
  String get dialogAddScheduleTitle;

  /// No description provided for @labelNote.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú'**
  String get labelNote;

  /// No description provided for @formScheduleDateTime.
  ///
  /// In vi, this message translates to:
  /// **'Ngày giờ làm lễ'**
  String get formScheduleDateTime;

  /// No description provided for @titleAddDevotee.
  ///
  /// In vi, this message translates to:
  /// **'Thêm tín chủ mới'**
  String get titleAddDevotee;

  /// No description provided for @titleEditDevotee.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật thông tin'**
  String get titleEditDevotee;

  /// No description provided for @formHoTenChu.
  ///
  /// In vi, this message translates to:
  /// **'Tên chủ hộ *'**
  String get formHoTenChu;

  /// No description provided for @formNamSinhChu.
  ///
  /// In vi, this message translates to:
  /// **'Năm sinh / Tuổi chủ hộ *'**
  String get formNamSinhChu;

  /// No description provided for @formDiaChi.
  ///
  /// In vi, this message translates to:
  /// **'Địa chỉ (Xã, Huyện, Tỉnh...) *'**
  String get formDiaChi;

  /// No description provided for @formPhone.
  ///
  /// In vi, this message translates to:
  /// **'Số điện thoại'**
  String get formPhone;

  /// No description provided for @formGhiChu.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú chung'**
  String get formGhiChu;

  /// No description provided for @formStructureAddressSwitch.
  ///
  /// In vi, this message translates to:
  /// **'Bật cấu trúc địa chỉ chi tiết (Dành cho In Sớ)'**
  String get formStructureAddressSwitch;

  /// No description provided for @formQuocGia.
  ///
  /// In vi, this message translates to:
  /// **'Quốc gia'**
  String get formQuocGia;

  /// No description provided for @formTinhThanh.
  ///
  /// In vi, this message translates to:
  /// **'Tỉnh / Thành phố'**
  String get formTinhThanh;

  /// No description provided for @formQuanHuyen.
  ///
  /// In vi, this message translates to:
  /// **'Quận / Huyện'**
  String get formQuanHuyen;

  /// No description provided for @formPhuongXa.
  ///
  /// In vi, this message translates to:
  /// **'Phường / Xã'**
  String get formPhuongXa;

  /// No description provided for @formThonXom.
  ///
  /// In vi, this message translates to:
  /// **'Thôn / Xóm / Phố'**
  String get formThonXom;

  /// No description provided for @formSoNha.
  ///
  /// In vi, this message translates to:
  /// **'Số nhà / Ngõ'**
  String get formSoNha;

  /// No description provided for @formHuongGui.
  ///
  /// In vi, this message translates to:
  /// **'Hướng gửi sớ (ví dụ: đầu vu, nghệ vu)'**
  String get formHuongGui;

  /// No description provided for @formBanKhoanSwitch.
  ///
  /// In vi, this message translates to:
  /// **'Tín chủ đã bán khoán tâm linh'**
  String get formBanKhoanSwitch;

  /// No description provided for @formBanKhoanNoi.
  ///
  /// In vi, this message translates to:
  /// **'Nơi bán khoán'**
  String get formBanKhoanNoi;

  /// No description provided for @formBanKhoanPhapDanh.
  ///
  /// In vi, this message translates to:
  /// **'Pháp danh bán khoán'**
  String get formBanKhoanPhapDanh;

  /// No description provided for @formBanKhoanLoai.
  ///
  /// In vi, this message translates to:
  /// **'Loại bán khoán'**
  String get formBanKhoanLoai;

  /// No description provided for @formBanKhoanQuanHe.
  ///
  /// In vi, this message translates to:
  /// **'Quan hệ bán khoán'**
  String get formBanKhoanQuanHe;

  /// No description provided for @formTenTamLinhSwitch.
  ///
  /// In vi, this message translates to:
  /// **'Bật tên tâm linh riêng cho sớ'**
  String get formTenTamLinhSwitch;

  /// No description provided for @formTenTamLinh.
  ///
  /// In vi, this message translates to:
  /// **'Họ tên tâm linh'**
  String get formTenTamLinh;

  /// No description provided for @errorEnterName.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập họ tên'**
  String get errorEnterName;

  /// No description provided for @errorEnterAddress.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập địa chỉ'**
  String get errorEnterAddress;

  /// No description provided for @titleAddMember.
  ///
  /// In vi, this message translates to:
  /// **'Thêm thành viên'**
  String get titleAddMember;

  /// No description provided for @titleEditMember.
  ///
  /// In vi, this message translates to:
  /// **'Sửa thành viên'**
  String get titleEditMember;

  /// No description provided for @formMemberHoTen.
  ///
  /// In vi, this message translates to:
  /// **'Họ và tên *'**
  String get formMemberHoTen;

  /// No description provided for @formMemberNamSinh.
  ///
  /// In vi, this message translates to:
  /// **'Năm sinh / Tuổi *'**
  String get formMemberNamSinh;

  /// No description provided for @formMemberGioiTinh.
  ///
  /// In vi, this message translates to:
  /// **'Giới tính'**
  String get formMemberGioiTinh;

  /// No description provided for @genderNam.
  ///
  /// In vi, this message translates to:
  /// **'Nam'**
  String get genderNam;

  /// No description provided for @genderNu.
  ///
  /// In vi, this message translates to:
  /// **'Nữ'**
  String get genderNu;

  /// No description provided for @errorMemberNameEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Họ tên không được trống'**
  String get errorMemberNameEmpty;

  /// No description provided for @errorMemberNamSinhEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Năm sinh không được trống'**
  String get errorMemberNamSinhEmpty;

  /// No description provided for @homeUpcomingCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} lễ'**
  String homeUpcomingCount(String count);

  /// No description provided for @homeNoSo.
  ///
  /// In vi, this message translates to:
  /// **'Không dùng sớ'**
  String get homeNoSo;

  /// No description provided for @homeNoVanKhan.
  ///
  /// In vi, this message translates to:
  /// **'Không dùng bài khấn'**
  String get homeNoVanKhan;

  /// No description provided for @homeUpcomingLabelGiaChu.
  ///
  /// In vi, this message translates to:
  /// **'Tín chủ: {name}'**
  String homeUpcomingLabelGiaChu(String name);

  /// No description provided for @homeUpcomingLabelDiaChi.
  ///
  /// In vi, this message translates to:
  /// **'Địa chỉ: {address}'**
  String homeUpcomingLabelDiaChi(String address);

  /// No description provided for @homeUpcomingLabelGhiChu.
  ///
  /// In vi, this message translates to:
  /// **'📝 Ghi chú: {note}'**
  String homeUpcomingLabelGhiChu(String note);

  /// No description provided for @homeUpcomingLabelSo.
  ///
  /// In vi, this message translates to:
  /// **'📜 Sớ: {name}'**
  String homeUpcomingLabelSo(String name);

  /// No description provided for @homeUpcomingLabelVanKhan.
  ///
  /// In vi, this message translates to:
  /// **'📿 Bài khấn: {name}'**
  String homeUpcomingLabelVanKhan(String name);

  /// No description provided for @homeUpcomingBtnPrintSo.
  ///
  /// In vi, this message translates to:
  /// **'In Sớ'**
  String get homeUpcomingBtnPrintSo;

  /// No description provided for @homeUpcomingBtnReadKhan.
  ///
  /// In vi, this message translates to:
  /// **'Đọc Khấn'**
  String get homeUpcomingBtnReadKhan;

  /// No description provided for @homeUpcomingErrorNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy bài văn khấn này.'**
  String get homeUpcomingErrorNotFound;

  /// No description provided for @dialogEditScheduleTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật lịch lễ'**
  String get dialogEditScheduleTitle;

  /// No description provided for @permissionContactsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quyền truy cập Danh bạ'**
  String get permissionContactsTitle;

  /// No description provided for @permissionContactsRationale.
  ///
  /// In vi, this message translates to:
  /// **'Ứng dụng cần truy cập danh bạ để giúp bách gia chọn nhanh họ tên tín chủ hoặc người thân khi lập sớ.'**
  String get permissionContactsRationale;

  /// No description provided for @permissionContactsDeniedForever.
  ///
  /// In vi, this message translates to:
  /// **'Quyền truy cập danh bạ bị từ chối vĩnh viễn. Vui lòng cấp quyền trong mục Cài đặt của máy để sử dụng tính năng này.'**
  String get permissionContactsDeniedForever;

  /// No description provided for @btnGoToSettings.
  ///
  /// In vi, this message translates to:
  /// **'Đi tới Cài đặt'**
  String get btnGoToSettings;

  /// No description provided for @contactSuggestionHeader.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý từ danh bạ máy'**
  String get contactSuggestionHeader;

  /// No description provided for @contactQuickPickTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Chọn từ danh bạ'**
  String get contactQuickPickTooltip;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
