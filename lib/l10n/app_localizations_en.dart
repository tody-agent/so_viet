// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Văn Khấn Vũ Minh';

  @override
  String get navHome => 'Sanctuary';

  @override
  String get navPrayers => 'Liturgies';

  @override
  String get navPetitions => 'Petitions';

  @override
  String get navCalendar => 'Lunar';

  @override
  String get navFamily => 'Household';

  @override
  String get navCustomers => 'Devotees';

  @override
  String get titleSettings => 'Altar Settings';

  @override
  String get labelLanguage => 'Liturgical Language';

  @override
  String get labelLanguageVi => 'Tiếng Việt (Vietnamese)';

  @override
  String get labelLanguageEn => 'English';

  @override
  String get sectionUX => 'OPERATION & ALTAR MODE';

  @override
  String get labelUsageMode => 'Operation Mode';

  @override
  String get labelUsageModeNormal => 'Standard Householder';

  @override
  String get labelUsageModeCaoTuoi => 'Elderly Mode (Large Text)';

  @override
  String get labelUsageModeThayCung => 'Priest Master';

  @override
  String get descUsageModeNormal =>
      'Standard interface with full liturgies for home worship.';

  @override
  String get descUsageModeCaoTuoi =>
      'Enlarged sutra text and button layout for elderly users.';

  @override
  String get descUsageModeThayCung =>
      'Professional setup for managing devotee petitions quickly.';

  @override
  String get labelDisplayMode => 'Altar Appearance';

  @override
  String get themeModeLight => 'Bright Day (Light)';

  @override
  String get themeModeDark => 'Lunar Night (Dark)';

  @override
  String get themeModeSystem => 'Cosmic Alignment';

  @override
  String get themeModeAutoTime => 'Auto by Time';

  @override
  String themeModeAutoTimeSubtitle(String start, String end) {
    return 'Switch to Dark from ${start}h to ${end}h next day';
  }

  @override
  String get labelThemeAutoTimeSettings => 'Auto Time Configuration';

  @override
  String get labelThemeAutoTimeStart => 'Dark mode start hour';

  @override
  String get labelThemeAutoTimeEnd => 'Dark mode end hour';

  @override
  String labelThemeAutoTimeRange(String start, String end) {
    return 'Dark hour window: From $start:00 to $end:00';
  }

  @override
  String get labelFontSize => 'Sutra Text Size';

  @override
  String get descFontSizeNormal =>
      'You can adjust text scale to make sutra reading clearer.';

  @override
  String get descFontSizeCaoTuoi =>
      'Auto-enlarged text sizes for honored elderly users.';

  @override
  String get labelVoiceReading => 'Acoustic Chanting (TTS)';

  @override
  String get descVoiceReadingOn =>
      'Chanting active - utilizing system text to speech';

  @override
  String get descVoiceReadingOff => 'Silent (Chanting disabled)';

  @override
  String get sectionSupport => 'GUIDANCE & SOUND TEST';

  @override
  String get btnReplayOnboarding => 'Review Initiated Guidance';

  @override
  String get btnReplayOnboardingSubtitle =>
      'Re-run step-by-step altar configuration instructions';

  @override
  String get btnTestVoice => 'Test Chant Tone';

  @override
  String get btnTestVoiceSubtitle =>
      'Initialize OS text-to-speech engine of the altar tool';

  @override
  String get msgTestVoiceSpeaker =>
      'Sớ Việt Cổ Truyền greeting. This is the testing voice reading for the altar setup.';

  @override
  String get sectionAppInfo => 'APP CHRONICLE';

  @override
  String get labelVersion => 'Current Edition';

  @override
  String get labelReferences => 'Referenced Classics';

  @override
  String get labelReferencesContent =>
      'Vietnamese Traditional Prayers - Truong Thin\nVietnamese Customs - Phan Ke Binh\nTraditional Customs & Norms - Nhat Thanh';

  @override
  String get labelDedication => 'Authorship Dedication';

  @override
  String get labelDedicationContent =>
      'Dedicated to my beloved mother - Vu Thi Minh.\nAuthor: Priest Vu Thi Minh - Noi Due - Tien Du - Box Ninh.';

  @override
  String get titleDisclaimer => 'SINCERE NOTICE';

  @override
  String get msgResetOnboardingSuccess =>
      'Initiated guidance reset. Please restart the tool to view.';

  @override
  String get onboardSkip => 'Skip';

  @override
  String get onboardBack => '← Back';

  @override
  String get onboardNext => 'Next →';

  @override
  String get onboardFinish => 'Finish ✓';

  @override
  String get onboardSelectModeError =>
      'Please select a suitable operation mode to proceed';

  @override
  String get onboard1Title => 'Welcome to So Viet Co Truyen';

  @override
  String get onboard1Desc =>
      'Dedicated to my beloved mother: Priest Vu Thi Minh (Noi Due - Tien Du - Box Ninh)';

  @override
  String get onboard1Voice =>
      'Welcome! I am the So Viet Co Truyen assistant. This application is dedicated to my beloved mother Priest Vu Thi Minh, in Noi Due, Tien Du, Bac Ninh. I will help you write traditional petitions and search liturgy texts.';

  @override
  String get onboard2Title => 'Liturgy Operation Mode?';

  @override
  String get onboard2Desc =>
      'Select a mode to setup the best layout for the altar interface.';

  @override
  String get onboard2Voice =>
      'How do you perform worship? Please select one of the three modes. I will auto-layout the altar interface for you.';

  @override
  String get onboard3Title => 'Write Petitions Easily';

  @override
  String get onboard3Desc =>
      'Input devotee information to generate traditional petitions in PDF for printing.';

  @override
  String get onboard3Voice =>
      'To write a petition, just input devotee names, birth years, and home address. The application automatically generates classical petitions.';

  @override
  String get onboard4Title => 'Listen to Chanting';

  @override
  String get onboard4Desc =>
      'Tap the speaker icon on any liturgy text to listen to loud and clear chanting.';

  @override
  String get onboard4Voice =>
      'If you have not memorized the liturgy, tap the speaker icon. I will read it aloud for you clearly.';

  @override
  String get onboard5Title => 'Altar Ready!';

  @override
  String get onboard5Desc =>
      'You are ready to begin worship. Wishing you peace, health and prosperity!';

  @override
  String get onboard5Voice =>
      'All settings completed! You can start using the application now. Wishing you and your household peace, health, and cosmic alignment!';

  @override
  String get homeTitle => 'VĂN KHẤN VŨ MINH';

  @override
  String get homeTooltipDedication => 'Dedication Note';

  @override
  String get homeToday => 'Today\'s Date';

  @override
  String get homeSolarLabel => 'Solar Calendar';

  @override
  String get homeTietKhi => 'Solar Terms';

  @override
  String get homeQuickActionLapSo => 'Petitions';

  @override
  String get homeQuickActionVanKhan => 'Liturgies';

  @override
  String get homeQuickActionNghiLe => 'Rites';

  @override
  String get homeQuickActionLich => 'Lunar';

  @override
  String get homeLiturgyPopular => '🪷 Popular Liturgies';

  @override
  String get homeLiturgyReference => '🏯 Reference Rites';

  @override
  String get homeLiturgyInTab => 'Rites are available in Liturgies tab';

  @override
  String get dialogDedicationTitle => '🪷 SINCERE DEDICATION NOTE 🪷';

  @override
  String get dialogDedicationSubtitle =>
      'This tool is built and dedicated to my beloved mother:';

  @override
  String get dialogDedicationWish =>
      'Wishing Mother sound health, peace, and auspiciousness, continuing to be the bodhi shade protecting descendants and devotees.';

  @override
  String get dialogDedicationButton => 'Bow 🪷';

  @override
  String get liturgiesLibrary => 'Liturgy Library';

  @override
  String get tabLiturgy => 'Liturgy';

  @override
  String get tabRites => 'Rites';

  @override
  String get liturgiesSearchHint => 'Search liturgies...';

  @override
  String get liturgiesFilterAll => 'All';

  @override
  String get liturgiesNoResults => 'No liturgy found';

  @override
  String get liturgiesDetailTitle => 'Liturgy';

  @override
  String get liturgiesDetailLeVat => '🍎 Offerings';

  @override
  String get liturgiesDetailVanKhan => '📜 Liturgy';

  @override
  String get liturgiesDetailHuongDanDoc => '📖 Recital Guide';

  @override
  String get liturgiesDetailKiengKy => '⚠️ Taboos';

  @override
  String get liturgiesDetailNguon => 'Source';

  @override
  String get liturgiesDetailBtnRead => 'Recite & Prompt';

  @override
  String get liturgiesDetailBtnSize => 'Font Size';

  @override
  String get liturgiesDetailBtnShare => 'Share';

  @override
  String get liturgiesDetailBtnCopy => 'Copy';

  @override
  String get liturgiesDetailCopied => 'Liturgy text copied';

  @override
  String get liturgiesDetailTTSGuide =>
      'You can tap the speaker icon at the top right to listen to the liturgy read by the system voice.';

  @override
  String get calendarTitle => 'Lunar Calendar';

  @override
  String get calendarToday => 'Today';

  @override
  String get calendarLeapMonth => '(leap)';

  @override
  String calendarMonth(String month) {
    return 'Month $month Lunar';
  }

  @override
  String calendarYear(String year) {
    return 'Year $year';
  }

  @override
  String get calendarCanChiDay => 'Can chi day';

  @override
  String get calendarCanChiMonth => 'Can chi month';

  @override
  String get calendarTietKhi => 'Solar term';

  @override
  String get calendarVias => '🌸 Sacred Days in Month';

  @override
  String calendarViaDetail(String day, String month) {
    return 'Day $day/$month Lunar';
  }

  @override
  String get calendarGoodDay => 'GOOD';

  @override
  String get calendarBadDay => 'BAD';

  @override
  String get calendarTrachCatTitle => 'Day Evaluation';

  @override
  String get calendarHoangDaoTitle => '☀️ Auspicious Hours:';

  @override
  String get calendarCrossLiturgyTitle =>
      '📜 Recommended Liturgies & Petitions:';

  @override
  String get calendarCrossNoLiturgy => 'No specific recommended rites.';

  @override
  String get calendarCrossPrayerLabel => 'Liturgy texts:';

  @override
  String get calendarCrossSoLabel => 'Associated petition templates:';

  @override
  String calendarCrossSoPrefilled(String name, String date) {
    return 'Set Petition: $name for date $date';
  }

  @override
  String get petitionCreateTitle => 'Write Petitions';

  @override
  String get petitionPreviewTitle => 'Auto Petition Preview 📜';

  @override
  String get petitionDisplayHanTuVaPhienAm => 'Han & Transliteration';

  @override
  String get petitionDisplayPhienAmOnly => 'Transliteration Only';

  @override
  String get petitionDisplayNghiaVietOnly => 'Translation Only';

  @override
  String get petitionQuickAddThanhVien => 'Quick Add Family Member';

  @override
  String get custGiaQuyen => 'Household';

  @override
  String get custThayCung => 'Devotees';

  @override
  String get petitionCustLabel => 'Devotee';

  @override
  String get petitionCustEmpty =>
      'No devotees in directory. You can still input details manually.';

  @override
  String petitionFamilySelect(String selected, String total) {
    return '👨‍👩‍👧 Select Members ($selected/$total)';
  }

  @override
  String get petitionSelectAll => 'Select All';

  @override
  String get petitionDeselectAll => 'Deselect All';

  @override
  String get petitionFormHoTen => 'Devotee Full Name *';

  @override
  String get petitionFormNamSinh => 'Birth Year / Age *';

  @override
  String get petitionFormDiaChi => 'Address (village/township/province) *';

  @override
  String get petitionFormTenNguoi => 'Prayed Beneficiary Name *';

  @override
  String get petitionFormMucDich => 'Purpose of Rite';

  @override
  String get petitionFormNgayLe => 'Rite Date (View Auspicious)';

  @override
  String get petitionActionIn => 'Print Petition';

  @override
  String get petitionActionShare => 'Share';

  @override
  String get petitionButtonHuy => 'Cancel';

  @override
  String get petitionButtonChon => 'Select';

  @override
  String get petitionTitleGiaChu => 'Devotee Information';

  @override
  String get petitionFormHoTenHelper => 'Enter full name';

  @override
  String get petitionFormNamSinhHelper => 'Enter birth year (e.g. 1980) or age';

  @override
  String get petitionFormDiaChiHelper => 'Enter full ritual address';

  @override
  String get petitionFormTenNguoiHelper => 'Beneficiary name';

  @override
  String get petitionFormHoTenError => 'Please enter devotee name';

  @override
  String get petitionFormNamSinhError => 'Please enter birth year or age';

  @override
  String get petitionFormDiaChiError => 'Please enter ritual address';

  @override
  String get petitionFormTenNguoiError => 'Please enter beneficiary name';

  @override
  String get petitionTitleChonTinChu => '0. Select Devotee';

  @override
  String get petitionTitleChonLoaiSo => '1. Select Petition Type';

  @override
  String get petitionTitleChiTietLe => '3. Ritual Details';

  @override
  String get petitionHintCaoTuoi =>
      'Tip: just enter name, age, and address. Then tap \'Preview\'.';

  @override
  String get petitionActionPreview => 'PREVIEW PETITION';

  @override
  String get petitionActionPreviewThayCung => 'PREVIEW DEVOTEE PETITION';

  @override
  String get petitionNoMembers => 'No members found.';

  @override
  String get petitionNoSelectedMembers => 'No family members selected.';

  @override
  String petitionHintSelectMulti(String count) {
    return '✅ Selected $count members. Will generate $count petitions in 1 PDF file.';
  }

  @override
  String get petitionHintSelectPrompt =>
      'Tip: select devotee to auto-fill name, age and address for faster writing.';

  @override
  String get monthShort => 'Mth';

  @override
  String get catGiaTien => 'Ancestors';

  @override
  String get catThoCong => 'Earth Deity';

  @override
  String get catThanTai => 'Wealth Deity';

  @override
  String get catDenPhu => 'Shrines & Temples';

  @override
  String get catChua => 'Pagodas';

  @override
  String get catTuPhu => 'Four Palaces';

  @override
  String get catNghiLeDacBiet => 'Special Rites';

  @override
  String get catKhoaNghi => 'Professional Liturgies';

  @override
  String get btnCancel => 'Cancel';

  @override
  String get btnSave => 'Save';

  @override
  String get btnDelete => 'Delete';

  @override
  String get btnAdd => 'Add';

  @override
  String get btnEdit => 'Edit';

  @override
  String get titleFamily => 'Family - Ancestors';

  @override
  String get emptyFamily => 'No ancestor information found';

  @override
  String get emptyFamilySubtitle =>
      'Add ancestors for easier death anniversary rites and petitions';

  @override
  String get btnFamilyAdd => 'Add Ancestor';

  @override
  String labelTenHuy(String name) {
    return 'Taboo name: $name';
  }

  @override
  String labelGioDay(String day, String month) {
    return 'Anniversary: $day/$month Lunar';
  }

  @override
  String get dialogDeleteFamilyTitle => 'Delete ancestor?';

  @override
  String dialogDeleteFamilyConfirm(String name) {
    return 'Are you sure you want to delete $name?';
  }

  @override
  String get formFamilyHoTen => 'Full Name *';

  @override
  String get formFamilyTenHuy => 'Taboo name (if any)';

  @override
  String get formFamilyQuanHe => 'Relationship';

  @override
  String get formFamilyNgayGio => 'Death anniversary day (lunar)';

  @override
  String get formFamilyThangGio => 'Death anniversary month (lunar)';

  @override
  String get relationOngNoi => 'Paternal Grandfather';

  @override
  String get relationBaNoi => 'Paternal Grandmother';

  @override
  String get relationOngNgoai => 'Maternal Grandfather';

  @override
  String get relationBaNgoai => 'Maternal Grandmother';

  @override
  String get relationCha => 'Father';

  @override
  String get relationMe => 'Mother';

  @override
  String get relationAnh => 'Older Brother';

  @override
  String get relationChi => 'Older Sister';

  @override
  String get relationEm => 'Sibling';

  @override
  String get relationBac => 'Uncle/Aunt (Older)';

  @override
  String get relationCo => 'Aunt';

  @override
  String get relationChu => 'Uncle';

  @override
  String get relationCu => 'Great Grandparent';

  @override
  String get relationKhac => 'Other';

  @override
  String get searchHintDevotees => 'Search by name, address, phone...';

  @override
  String totalDevotees(String count) {
    return 'Total: $count devotees';
  }

  @override
  String get emptyDevotees => 'No devotee information found';

  @override
  String get emptyDevoteesSubtitle =>
      'Add devotee details to manage and write petitions easier.';

  @override
  String get btnAddNew => 'ADD NEW';

  @override
  String labelAge(String age) {
    return 'Age: $age';
  }

  @override
  String labelSoName(String name) {
    return 'Petition: $name';
  }

  @override
  String labelBanKhoanPhapDanh(String name) {
    return 'Dedicated: $name';
  }

  @override
  String labelFormattedAddress(String address) {
    return 'Petition Address: $address';
  }

  @override
  String get btnCreatePetitionForCustomer =>
      '📜 CREATE PETITION FOR THIS DEVOTEE';

  @override
  String titleMembersCount(String count) {
    return '👨‍👩‍👧 MEMBERS ($count)';
  }

  @override
  String get btnDeselect => 'Deselect';

  @override
  String get btnSelectAll => 'Select All';

  @override
  String get btnMemberAdd => 'Add Member';

  @override
  String get labelRelation => 'Relationship';

  @override
  String get dialogEditMemberTitle => 'Edit Member';

  @override
  String dialogDeleteMemberConfirm(String name) {
    return 'Are you sure you want to delete member $name?';
  }

  @override
  String get titleSchedules => 'UPCOMING SCHEDULES (7 DAYS)';

  @override
  String get emptySchedules => 'No upcoming rites scheduled.';

  @override
  String get btnScheduleAdd => 'Add Schedule';

  @override
  String get dialogAddScheduleTitle => 'Add New Schedule';

  @override
  String get labelNote => 'Notes';

  @override
  String get formScheduleDateTime => 'Ritual Date & Time';

  @override
  String get titleAddDevotee => 'Add New Devotee';

  @override
  String get titleEditDevotee => 'Update Devotee Info';

  @override
  String get formHoTenChu => 'Household Head Name *';

  @override
  String get formNamSinhChu => 'Head Birth Year / Age *';

  @override
  String get formDiaChi => 'Address (Commune, District, Province...) *';

  @override
  String get formPhone => 'Phone Number';

  @override
  String get formGhiChu => 'General Notes';

  @override
  String get formStructureAddressSwitch =>
      'Enable structured address (For Petitions)';

  @override
  String get formQuocGia => 'Country';

  @override
  String get formTinhThanh => 'Province / City';

  @override
  String get formQuanHuyen => 'District';

  @override
  String get formPhuongXa => 'Commune / Ward';

  @override
  String get formThonXom => 'Village / Street';

  @override
  String get formSoNha => 'House No / Alley';

  @override
  String get formHuongGui => 'Petition prefix (e.g. đầu vu)';

  @override
  String get formBanKhoanSwitch => 'Devotee dedicated to pagoda/shrine';

  @override
  String get formBanKhoanNoi => 'Dedicated Place';

  @override
  String get formBanKhoanPhapDanh => 'Spiritual Name for dedication';

  @override
  String get formBanKhoanLoai => 'Dedication Type';

  @override
  String get formBanKhoanQuanHe => 'Dedication Relationship';

  @override
  String get formTenTamLinhSwitch =>
      'Use separate spiritual name for petitions';

  @override
  String get formTenTamLinh => 'Spiritual Name';

  @override
  String get errorEnterName => 'Please enter name';

  @override
  String get errorEnterAddress => 'Please enter address';

  @override
  String get titleAddMember => 'Add Member';

  @override
  String get titleEditMember => 'Edit Member';

  @override
  String get formMemberHoTen => 'Full Name *';

  @override
  String get formMemberNamSinh => 'Birth Year / Age *';

  @override
  String get formMemberGioiTinh => 'Gender';

  @override
  String get genderNam => 'Male';

  @override
  String get genderNu => 'Female';

  @override
  String get errorMemberNameEmpty => 'Name cannot be empty';

  @override
  String get errorMemberNamSinhEmpty => 'Birth year/age cannot be empty';

  @override
  String homeUpcomingCount(String count) {
    return '$count rites';
  }

  @override
  String get homeNoSo => 'No petition';

  @override
  String get homeNoVanKhan => 'No liturgy';

  @override
  String homeUpcomingLabelGiaChu(String name) {
    return 'Devotee: $name';
  }

  @override
  String homeUpcomingLabelDiaChi(String address) {
    return 'Address: $address';
  }

  @override
  String homeUpcomingLabelGhiChu(String note) {
    return '📝 Note: $note';
  }

  @override
  String homeUpcomingLabelSo(String name) {
    return '📜 Petition: $name';
  }

  @override
  String homeUpcomingLabelVanKhan(String name) {
    return '📿 Liturgy: $name';
  }

  @override
  String get homeUpcomingBtnPrintSo => 'Print Petition';

  @override
  String get homeUpcomingBtnReadKhan => 'Recite';

  @override
  String get homeUpcomingErrorNotFound => 'This liturgy could not be found.';

  @override
  String get dialogEditScheduleTitle => 'Update Schedule';

  @override
  String get permissionContactsTitle => 'Contacts Access Required';

  @override
  String get permissionContactsRationale =>
      'The application needs access to your contacts to quickly pick full names of devotees or family members when writing petitions.';

  @override
  String get permissionContactsDeniedForever =>
      'Contacts access has been permanently denied. Please enable it in device Settings to use this feature.';

  @override
  String get btnGoToSettings => 'Go to Settings';

  @override
  String get contactSuggestionHeader => 'Suggestions from Device Contacts';

  @override
  String get contactQuickPickTooltip => 'Select from Contacts';
}
