// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Sớ Việt Cổ Truyền';

  @override
  String get navHome => 'Đàn Lễ';

  @override
  String get navPrayers => 'Văn Khấn';

  @override
  String get navPetitions => 'Tạo Sớ';

  @override
  String get navCalendar => 'Lịch Âm Dương';

  @override
  String get navFamily => 'Gia Đình - Gia Tiên';

  @override
  String get navCustomers => 'Danh Bạ Tín Chủ';

  @override
  String get titleSettings => 'Cài Đặt Đàn Lễ';

  @override
  String get labelLanguage => 'Ngôn ngữ hiển thị';

  @override
  String get labelLanguageVi => 'Tiếng Việt';

  @override
  String get labelLanguageEn => 'English';

  @override
  String get sectionUX => 'CÀI ĐẶT GIAO DIỆN & HIỂN THỊ';

  @override
  String get labelUsageMode => 'Chế độ hiển thị';

  @override
  String get labelUsageModeNormal => 'Gia chủ (Bản thường)';

  @override
  String get labelUsageModeCaoTuoi => 'Người cao tuổi (Chữ to)';

  @override
  String get labelUsageModeThayCung => 'Thầy cúng / Pháp sư (Đầy đủ)';

  @override
  String get descUsageModeNormal =>
      'Giao diện đơn giản, đầy đủ văn khấn tự làm lễ tại gia.';

  @override
  String get descUsageModeCaoTuoi =>
      'Cỡ chữ lớn và nút bấm to, phù hợp cho người lớn tuổi.';

  @override
  String get descUsageModeThayCung =>
      'Giao diện đầy đủ, quản lý bách gia tín chủ và in sớ nhanh chóng.';

  @override
  String get labelDisplayMode => 'Màu sắc giao diện';

  @override
  String get themeModeLight => 'Sáng (Nhật Quang)';

  @override
  String get themeModeDark => 'Tối (Nguyệt Dạ - Dịu mắt)';

  @override
  String get themeModeSystem => 'Tự động (Theo hệ thống)';

  @override
  String get themeModeAutoTime => 'Tự động theo giờ cúng';

  @override
  String themeModeAutoTimeSubtitle(String start, String end) {
    return 'Chuyển tối từ ${start}h đến ${end}h hôm sau';
  }

  @override
  String get labelThemeAutoTimeSettings => 'Cài đặt hẹn giờ tối';

  @override
  String get labelThemeAutoTimeStart => 'Giờ bắt đầu tối';

  @override
  String get labelThemeAutoTimeEnd => 'Giờ bắt đầu sáng';

  @override
  String labelThemeAutoTimeRange(String start, String end) {
    return 'Khung giờ tối: Từ $start:00 đến $end:00';
  }

  @override
  String get labelFontSize => 'Cỡ chữ văn khấn';

  @override
  String get descFontSizeNormal =>
      'Điều chỉnh kích thước chữ văn khấn phù hợp với mắt đọc.';

  @override
  String get descFontSizeCaoTuoi => 'Tự động phóng to chữ cho các cụ dễ đọc.';

  @override
  String get labelVoiceReading => 'Giọng đọc văn khấn (TTS)';

  @override
  String get descVoiceReadingOn => 'Đang bật - sử dụng giọng đọc máy';

  @override
  String get descVoiceReadingOff => 'Đang tắt (Đọc thầm)';

  @override
  String get sectionSupport => 'HƯỚNG DẪN & THỬ GIỌNG';

  @override
  String get btnReplayOnboarding => 'Xem lại hướng dẫn ban đầu';

  @override
  String get btnReplayOnboardingSubtitle =>
      'Mở lại hướng dẫn các bước khi mới cài app';

  @override
  String get btnTestVoice => 'Thử giọng đọc';

  @override
  String get btnTestVoiceSubtitle => 'Phát thử giọng đọc văn khấn của máy';

  @override
  String get msgTestVoiceSpeaker =>
      'Nam mô A Di Đà Phật. Đây là giọng đọc thử nghiệm văn khấn của ứng dụng Sớ Việt.';

  @override
  String get sectionAppInfo => 'THÔNG TIN ỨNG DỤNG';

  @override
  String get labelVersion => 'Phiên bản hiện tại';

  @override
  String get labelReferences => 'Tài liệu cổ tham khảo';

  @override
  String get labelReferencesContent =>
      'Văn khấn cổ truyền Việt Nam - Trương Thìn\nViệt Nam phong tục - Phan Kế Bính\nĐất lề quê thói - Nhất Thanh';

  @override
  String get labelDedication => 'Lời cảm ơn & Tác giả';

  @override
  String get labelDedicationContent =>
      'Ứng dụng kính dâng Mẹ hiền - Thầy Vũ Thị Minh.\nTác giả: Thầy Vũ Thị Minh - Nội Duệ - Tiên Du - Bắc Ninh.';

  @override
  String get titleDisclaimer => 'LƯU Ý THÀNH TÂM';

  @override
  String get msgResetOnboardingSuccess =>
      'Đã cài lại hướng dẫn ban đầu. Vui lòng mở lại app để xem.';

  @override
  String get onboardSkip => 'Lướt qua';

  @override
  String get onboardBack => '← Trở lại';

  @override
  String get onboardNext => 'Tiếp tục →';

  @override
  String get onboardFinish => 'Hoàn tất ✓';

  @override
  String get onboardSelectModeError =>
      'Kính xin chọn chế độ sử dụng phù hợp trước khi tiếp tục';

  @override
  String get onboard1Title => 'Chào mừng đến với Sớ Việt Cổ Truyền';

  @override
  String get onboard1Desc =>
      'Ứng dụng kính dâng Mẹ hiền: Thầy Vũ Thị Minh (Nội Duệ - Tiên Du - Bắc Ninh)';

  @override
  String get onboard1Voice =>
      'Kính chào bách gia! Đây là trợ lý Sớ Việt Cổ Truyền. Ứng dụng này kính dâng Mẹ hiền là Thầy Vũ Thị Minh, ngụ tại Nội Duệ, Tiên Du, Bắc Ninh. Trợ lý giúp bách gia soạn sớ điệp và tra cứu văn khấn cổ truyền thành kính.';

  @override
  String get onboard2Title => 'Chế độ sử dụng mong muốn?';

  @override
  String get onboard2Desc =>
      'Chọn chế độ phù hợp nhất để hiển thị chữ và tính năng tốt nhất.';

  @override
  String get onboard2Voice =>
      'Bách gia sử dụng thế nào? Vui lòng chọn một trong ba chế độ. Tôi sẽ tự động sắp xếp giao diện phù hợp nhất.';

  @override
  String get onboard3Title => 'Soạn sớ điệp dễ dàng';

  @override
  String get onboard3Desc =>
      'Chỉ cần ghi thông tin tín chủ, ứng dụng tự viết sớ điệp theo cổ luật và xuất PDF để ấn tống.';

  @override
  String get onboard3Voice =>
      'Để lập sớ khấn, bách gia chỉ cần nhập danh tính, bản mệnh tín chủ và gia cảnh. Hệ thống sẽ tự thiết lập sớ điệp theo khuôn mẫu truyền thống cổ xưa.';

  @override
  String get onboard4Title => 'Thính nghe trì tụng';

  @override
  String get onboard4Desc =>
      'Khởi nút âm thanh tại mỗi khoa cúng để thính giọng trì tụng rõ ràng từng câu.';

  @override
  String get onboard4Voice =>
      'Nếu chưa thuộc lòng khoa cúng bản văn, hãy bấm nút trì tụng màu đỏ. Hệ thống sẽ khởi thanh đọc to rõ ràng từng lời cẩn cáo.';

  @override
  String get onboard5Title => 'Đàn tràng hoàn mãn!';

  @override
  String get onboard5Desc =>
      'Bách gia có thể bắt đầu tác pháp hành lễ. Cầu chúc vạn sự cát tường, bình an hộ trì!';

  @override
  String get onboard5Voice =>
      'Thiết lập hoàn mãn! Bây giờ bách gia có thể bắt đầu sử dụng. Kính chúc bách gia trăm họ luôn bình an, gia đạo khang thái, vạn sự hanh thông cát tường!';

  @override
  String get homeTitle => 'VĂN KHẤN VŨ MINH';

  @override
  String get homeTooltipDedication => 'Lời Cảm Niệm';

  @override
  String get homeToday => 'Nhật kỳ hôm nay';

  @override
  String get homeSolarLabel => 'Dương lịch';

  @override
  String get homeTietKhi => 'Tiết';

  @override
  String get homeQuickActionLapSo => 'Soạn Sớ';

  @override
  String get homeQuickActionVanKhan => 'Văn Khấn';

  @override
  String get homeQuickActionNghiLe => 'Nghi Lễ';

  @override
  String get homeQuickActionLich => 'Cát Tường';

  @override
  String get homeLiturgyPopular => '🪷 Bài Văn Khấn Phổ Biến';

  @override
  String get homeLiturgyReference => '🏯 Nghi Lễ Tham Khảo';

  @override
  String get homeLiturgyInTab => 'Nghi lễ này đã có sẵn trong mục Văn Khấn';

  @override
  String get dialogDedicationTitle => '🪷 LỜI CẢM TÂM THÀNH KÍNH 🪷';

  @override
  String get dialogDedicationSubtitle =>
      'Ứng dụng \"Sớ Việt Cổ Truyền\" được xây dựng kính dâng lên Mẹ hiền:';

  @override
  String get dialogDedicationWish =>
      'Kính chúc Mẹ luôn bình an, mạnh khỏe, an lạc, vạn sự cát tường, mãi là bóng mát bồ đề che chở cho con cháu đạo tâm vững bền.';

  @override
  String get dialogDedicationButton => 'Cảm niệm thành kính 🪷';

  @override
  String get liturgiesLibrary => 'Thư viện văn khấn';

  @override
  String get tabLiturgy => 'Văn khấn';

  @override
  String get tabRites => 'Nghi lễ';

  @override
  String get liturgiesSearchHint => 'Tìm văn khấn...';

  @override
  String get liturgiesFilterAll => 'Tất cả';

  @override
  String get liturgiesNoResults => 'Không tìm thấy văn khấn nào';

  @override
  String get liturgiesDetailTitle => 'Bài khấn';

  @override
  String get liturgiesDetailLeVat => '🍎 Lễ vật';

  @override
  String get liturgiesDetailVanKhan => '📜 Văn khấn';

  @override
  String get liturgiesDetailHuongDanDoc => '📖 Hướng dẫn đọc';

  @override
  String get liturgiesDetailKiengKy => '⚠️ Kiêng kỵ';

  @override
  String get liturgiesDetailNguon => 'Nguồn';

  @override
  String get liturgiesDetailBtnRead => 'Đọc khấn & Nhắc chữ';

  @override
  String get liturgiesDetailBtnSize => 'Cỡ chữ';

  @override
  String get liturgiesDetailBtnShare => 'Chia sẻ';

  @override
  String get liturgiesDetailBtnCopy => 'Sao chép';

  @override
  String get liturgiesDetailCopied => 'Đã sao chép văn khấn';

  @override
  String get liturgiesDetailTTSGuide =>
      'Bạn có thể bấm nút loa ở góc trên để nghe đọc toàn bộ bài văn khấn bằng giọng nói của hệ điều hành.';

  @override
  String get calendarTitle => 'Lịch âm';

  @override
  String get calendarToday => 'Hôm nay';

  @override
  String get calendarLeapMonth => '(nhuận)';

  @override
  String calendarMonth(String month) {
    return 'Tháng $month Âm';
  }

  @override
  String calendarYear(String year) {
    return 'Năm $year';
  }

  @override
  String get calendarCanChiDay => 'Can chi ngày';

  @override
  String get calendarCanChiMonth => 'Can chi tháng';

  @override
  String get calendarTietKhi => 'Tiết khí';

  @override
  String get calendarVias => '🌸 Các ngày vía trong tháng';

  @override
  String calendarViaDetail(String day, String month) {
    return 'Ngày $day/$month âm';
  }

  @override
  String get calendarGoodDay => 'CÁT';

  @override
  String get calendarBadDay => 'KỴ';

  @override
  String get calendarTrachCatTitle => 'Đánh giá ngày';

  @override
  String get calendarHoangDaoTitle => '☀️ Giờ hoàng đạo cát lành:';

  @override
  String get calendarCrossLiturgyTitle => '📜 Khóa lễ & Văn khấn khuyên dùng:';

  @override
  String get calendarCrossNoLiturgy => 'Không có nghi lễ gợi ý đặc biệt nào.';

  @override
  String get calendarCrossPrayerLabel => 'Bài văn khấn đọc lễ:';

  @override
  String get calendarCrossSoLabel => 'Sớ điền gia chủ tương ứng:';

  @override
  String calendarCrossSoPrefilled(String name, String date) {
    return 'Đã thiết lập Tạo sớ: $name cho ngày $date';
  }

  @override
  String get petitionCreateTitle => 'Tạo sớ';

  @override
  String get petitionPreviewTitle => 'Xem trước sớ tự động 📜';

  @override
  String get petitionDisplayHanTuVaPhienAm => 'Hán tự + Phiên âm';

  @override
  String get petitionDisplayPhienAmOnly => 'Phiên âm Hán-Việt';

  @override
  String get petitionDisplayNghiaVietOnly => 'Nghĩa Việt';

  @override
  String get petitionQuickAddThanhVien => 'Thêm nhanh thành viên';

  @override
  String get custGiaQuyen => 'Gia quyến';

  @override
  String get custThayCung => 'Tín chủ';

  @override
  String get petitionCustLabel => 'Tín chủ';

  @override
  String get petitionCustEmpty =>
      'Chưa có tín chủ trong danh bạ. Bạn vẫn có thể nhập tay thông tin tín chủ để tạo sớ.';

  @override
  String petitionFamilySelect(String selected, String total) {
    return '👨‍👩‍👧 Chọn thành viên ($selected/$total)';
  }

  @override
  String get petitionSelectAll => 'Chọn tất cả';

  @override
  String get petitionDeselectAll => 'Bỏ chọn tất cả';

  @override
  String get petitionFormHoTen => 'Họ và tên tín chủ *';

  @override
  String get petitionFormNamSinh => 'Năm sinh / tuổi *';

  @override
  String get petitionFormDiaChi => 'Địa chỉ (thôn/xã/huyện/tỉnh) *';

  @override
  String get petitionFormTenNguoi => 'Tên người được cúng *';

  @override
  String get petitionFormMucDich => 'Mục đích cúng';

  @override
  String get petitionFormNgayLe => 'Ngày làm lễ (Xem ngày tốt)';

  @override
  String get petitionActionIn => 'In sớ';

  @override
  String get petitionActionShare => 'Chia sẻ';

  @override
  String get petitionButtonHuy => 'Hủy';

  @override
  String get petitionButtonChon => 'Chọn';

  @override
  String get petitionTitleGiaChu => 'Gia chủ gia quyến';

  @override
  String get petitionFormHoTenHelper => 'Nhập họ tên đầy đủ';

  @override
  String get petitionFormNamSinhHelper =>
      'Nhập năm sinh (ví dụ: 1980) hoặc số tuổi';

  @override
  String get petitionFormDiaChiHelper => 'Nhập địa chỉ đầy đủ để in vào sớ';

  @override
  String get petitionFormTenNguoiHelper =>
      'Tên hương linh hoặc đối tượng cúng lễ';

  @override
  String get petitionFormHoTenError => 'Kính xin nhập họ tên tín chủ';

  @override
  String get petitionFormNamSinhError => 'Kính xin nhập năm sinh hoặc tuổi';

  @override
  String get petitionFormDiaChiError => 'Kính xin nhập địa chỉ hành lễ';

  @override
  String get petitionFormTenNguoiError =>
      'Kính xin nhập danh tính người nhận lễ';

  @override
  String get petitionTitleChonTinChu => '0. Chọn tín chủ';

  @override
  String get petitionTitleChonLoaiSo => '1. Chọn loại sớ';

  @override
  String get petitionTitleChiTietLe => '3. Chi tiết lễ';

  @override
  String get petitionHintCaoTuoi =>
      'Mẹo: chỉ cần nhập 3 mục chính là họ tên, năm sinh/tuổi và địa chỉ. Sau đó bấm “Xem trước sớ”.';

  @override
  String get petitionActionPreview => 'XEM TRƯỚC SỚ';

  @override
  String get petitionActionPreviewThayCung => 'XEM TRƯỚC SỚ CHO TÍN CHỦ';

  @override
  String get petitionNoMembers => 'Chưa có thành viên nào.';

  @override
  String get petitionNoSelectedMembers =>
      'Chưa có thành viên gia đình được chọn.';

  @override
  String petitionHintSelectMulti(String count) {
    return '✅ Đã chọn $count thành viên. Sẽ tạo $count sớ trong 1 file PDF.';
  }

  @override
  String get petitionHintSelectPrompt =>
      'Mẹo: chọn sẵn tín chủ để tự điền họ tên, tuổi và địa chỉ, giúp viết nhiều sớ nhanh hơn.';

  @override
  String get monthShort => 'Thg';

  @override
  String get catGiaTien => 'Gia Tiên';

  @override
  String get catThoCong => 'Thổ Công';

  @override
  String get catThanTai => 'Thần Tài';

  @override
  String get catDenPhu => 'Đền Phủ';

  @override
  String get catChua => 'Chùa chiền';

  @override
  String get catTuPhu => 'Tứ Phủ';

  @override
  String get catNghiLeDacBiet => 'Nghi lễ đặc biệt';

  @override
  String get catKhoaNghi => 'Khoa nghi chuyên nghiệp';

  @override
  String get btnCancel => 'Hủy';

  @override
  String get btnSave => 'Lưu';

  @override
  String get btnDelete => 'Xóa';

  @override
  String get btnAdd => 'Thêm';

  @override
  String get btnEdit => 'Sửa';

  @override
  String get titleFamily => 'Gia đình - Gia tiên';

  @override
  String get emptyFamily => 'Chưa có thông tin gia tiên';

  @override
  String get emptyFamilySubtitle =>
      'Thêm gia tiên để dễ dàng cúng giỗ và tạo sớ';

  @override
  String get btnFamilyAdd => 'Thêm gia tiên';

  @override
  String labelTenHuy(String name) {
    return 'Tên húy: $name';
  }

  @override
  String labelGioDay(String day, String month) {
    return 'Giỗ: $day/$month âm';
  }

  @override
  String get dialogDeleteFamilyTitle => 'Xóa gia tiên?';

  @override
  String dialogDeleteFamilyConfirm(String name) {
    return 'Bạn có chắc muốn xóa $name?';
  }

  @override
  String get formFamilyHoTen => 'Họ tên *';

  @override
  String get formFamilyTenHuy => 'Tên húy (nếu có)';

  @override
  String get formFamilyQuanHe => 'Quan hệ';

  @override
  String get formFamilyNgayGio => 'Ngày giỗ (âm)';

  @override
  String get formFamilyThangGio => 'Tháng giỗ (âm)';

  @override
  String get relationOngNoi => 'Ông nội';

  @override
  String get relationBaNoi => 'Bà nội';

  @override
  String get relationOngNgoai => 'Ông ngoại';

  @override
  String get relationBaNgoai => 'Bà ngoại';

  @override
  String get relationCha => 'Cha';

  @override
  String get relationMe => 'Mẹ';

  @override
  String get relationAnh => 'Anh';

  @override
  String get relationChi => 'Chị';

  @override
  String get relationEm => 'Em';

  @override
  String get relationBac => 'Bác';

  @override
  String get relationCo => 'Cô';

  @override
  String get relationChu => 'Chú';

  @override
  String get relationCu => 'Cụ';

  @override
  String get relationKhac => 'Khác';

  @override
  String get searchHintDevotees => 'Tìm theo tên, địa chỉ, SĐT...';

  @override
  String totalDevotees(String count) {
    return 'Tổng: $count tín chủ';
  }

  @override
  String get emptyDevotees => 'Chưa có thông tin tín chủ';

  @override
  String get emptyDevoteesSubtitle =>
      'Thêm thông tin tín chủ để quản lý và tạo sớ dễ dàng hơn.';

  @override
  String get btnAddNew => 'THÊM NGAY';

  @override
  String labelAge(String age) {
    return 'Tuổi: $age';
  }

  @override
  String labelSoName(String name) {
    return 'Sớ: $name';
  }

  @override
  String labelBanKhoanPhapDanh(String name) {
    return 'Bán khoán: $name';
  }

  @override
  String labelFormattedAddress(String address) {
    return 'Sớ ngược: $address';
  }

  @override
  String get btnCreatePetitionForCustomer => '📜 TẠO SỚ CHO TÍN CHỦ NÀY';

  @override
  String titleMembersCount(String count) {
    return '👨‍👩‍👧 THÀNH VIÊN ($count)';
  }

  @override
  String get btnDeselect => 'Bỏ chọn';

  @override
  String get btnSelectAll => 'Chọn tất cả';

  @override
  String get btnMemberAdd => 'Thêm thành viên';

  @override
  String get labelRelation => 'Mối quan hệ';

  @override
  String get dialogEditMemberTitle => 'Sửa thành viên';

  @override
  String dialogDeleteMemberConfirm(String name) {
    return 'Xác nhận xóa thành viên $name?';
  }

  @override
  String get titleSchedules => 'LỊCH LỄ SẮP TỚI (7 NGÀY CẬN KỀ)';

  @override
  String get emptySchedules => 'Chưa có lịch lễ nào.';

  @override
  String get btnScheduleAdd => 'Thêm lịch cúng';

  @override
  String get dialogAddScheduleTitle => 'Thêm lịch lễ mới';

  @override
  String get labelNote => 'Ghi chú';

  @override
  String get formScheduleDateTime => 'Ngày giờ làm lễ';

  @override
  String get titleAddDevotee => 'Thêm tín chủ mới';

  @override
  String get titleEditDevotee => 'Cập nhật thông tin';

  @override
  String get formHoTenChu => 'Tên chủ hộ *';

  @override
  String get formNamSinhChu => 'Năm sinh / Tuổi chủ hộ *';

  @override
  String get formDiaChi => 'Địa chỉ (Xã, Huyện, Tỉnh...) *';

  @override
  String get formPhone => 'Số điện thoại';

  @override
  String get formGhiChu => 'Ghi chú chung';

  @override
  String get formStructureAddressSwitch =>
      'Bật cấu trúc địa chỉ chi tiết (Dành cho In Sớ)';

  @override
  String get formQuocGia => 'Quốc gia';

  @override
  String get formTinhThanh => 'Tỉnh / Thành phố';

  @override
  String get formQuanHuyen => 'Quận / Huyện';

  @override
  String get formPhuongXa => 'Phường / Xã';

  @override
  String get formThonXom => 'Thôn / Xóm / Phố';

  @override
  String get formSoNha => 'Số nhà / Ngõ';

  @override
  String get formHuongGui => 'Hướng gửi sớ (ví dụ: đầu vu, nghệ vu)';

  @override
  String get formBanKhoanSwitch => 'Tín chủ đã bán khoán tâm linh';

  @override
  String get formBanKhoanNoi => 'Nơi bán khoán';

  @override
  String get formBanKhoanPhapDanh => 'Pháp danh bán khoán';

  @override
  String get formBanKhoanLoai => 'Loại bán khoán';

  @override
  String get formBanKhoanQuanHe => 'Quan hệ bán khoán';

  @override
  String get formTenTamLinhSwitch => 'Bật tên tâm linh riêng cho sớ';

  @override
  String get formTenTamLinh => 'Họ tên tâm linh';

  @override
  String get errorEnterName => 'Vui lòng nhập họ tên';

  @override
  String get errorEnterAddress => 'Vui lòng nhập địa chỉ';

  @override
  String get titleAddMember => 'Thêm thành viên';

  @override
  String get titleEditMember => 'Sửa thành viên';

  @override
  String get formMemberHoTen => 'Họ và tên *';

  @override
  String get formMemberNamSinh => 'Năm sinh / Tuổi *';

  @override
  String get formMemberGioiTinh => 'Giới tính';

  @override
  String get genderNam => 'Nam';

  @override
  String get genderNu => 'Nữ';

  @override
  String get errorMemberNameEmpty => 'Họ tên không được trống';

  @override
  String get errorMemberNamSinhEmpty => 'Năm sinh không được trống';

  @override
  String homeUpcomingCount(String count) {
    return '$count lễ';
  }

  @override
  String get homeNoSo => 'Không dùng sớ';

  @override
  String get homeNoVanKhan => 'Không dùng bài khấn';

  @override
  String homeUpcomingLabelGiaChu(String name) {
    return 'Tín chủ: $name';
  }

  @override
  String homeUpcomingLabelDiaChi(String address) {
    return 'Địa chỉ: $address';
  }

  @override
  String homeUpcomingLabelGhiChu(String note) {
    return '📝 Ghi chú: $note';
  }

  @override
  String homeUpcomingLabelSo(String name) {
    return '📜 Sớ: $name';
  }

  @override
  String homeUpcomingLabelVanKhan(String name) {
    return '📿 Bài khấn: $name';
  }

  @override
  String get homeUpcomingBtnPrintSo => 'In Sớ';

  @override
  String get homeUpcomingBtnReadKhan => 'Đọc Khấn';

  @override
  String get homeUpcomingErrorNotFound => 'Không tìm thấy bài văn khấn này.';

  @override
  String get dialogEditScheduleTitle => 'Cập nhật lịch lễ';

  @override
  String get permissionContactsTitle => 'Quyền truy cập Danh bạ';

  @override
  String get permissionContactsRationale =>
      'Ứng dụng cần truy cập danh bạ để giúp bách gia chọn nhanh họ tên tín chủ hoặc người thân khi lập sớ.';

  @override
  String get permissionContactsDeniedForever =>
      'Quyền truy cập danh bạ bị từ chối vĩnh viễn. Vui lòng cấp quyền trong mục Cài đặt của máy để sử dụng tính năng này.';

  @override
  String get btnGoToSettings => 'Đi tới Cài đặt';

  @override
  String get contactSuggestionHeader => 'Gợi ý từ danh bạ máy';

  @override
  String get contactQuickPickTooltip => 'Chọn từ danh bạ';
}
