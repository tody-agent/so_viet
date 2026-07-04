import '../models/so_template.dart';

/// 15 mẫu sớ bổ sung (so_006 → so_020)
class SoTemplatesDataPart2 {
  static const List<SoTemplate> all = [
    SoTemplate(
      id: 'so_006',
      tenSo: 'Sớ Cúng Mẫu (Tứ Phủ)',
      loaiSo: 'cung_mau',
      moTa: 'Sớ dâng Tam Tòa Thánh Mẫu - dùng tại Phủ Dầy, Phủ Tây Hồ, đền phủ Tứ Phủ.',
      noiDungHanViet: '''Phục dĩ:
Tam Tòa Thánh Mẫu, Tứ Phủ Vạn Linh.
Hiển thánh anh linh, hộ trì sinh chúng.

Viên hữu:
Việt Nam quốc - {dia_chi}
Gia chủ: {ho_ten} - sinh {nam_sinh}.
Hôm nay ngày {ngay_lam_le}, thành tâm sắm sửa hương hoa phẩm vật, oản quả tứ phủ (đỏ - xanh - trắng - vàng), kính dâng lên trước án Mẫu.

Cung duy:
Đức Vua Cha Ngọc Hoàng Thượng Đế.
Đức Đệ Nhất Mẫu Liễu Hạnh.
Đức Đệ Nhị Mẫu Thượng Ngàn.
Đức Đệ Tam Mẫu Thoải.
Đức Đệ Tứ Mẫu Địa.
Năm Tòa Quan Lớn, 12 Chầu Bà, 10 Ông Hoàng, 12 Cô, 4 Cậu.

Phục nguyện:
{muc_dich}

Cúi xin Tam Tòa Thánh Mẫu cùng chư vị Tứ Phủ:
- Giáng đàn chứng giám lòng thành.
- Bản mệnh được Mẫu che chở.
- Gia đạo bình an, sức khỏe khang ninh.
- Tài lộc hanh thông, công việc viên mãn.
- Vạn sự cát tường như ý.

Gia chủ con xin hứa sống lương thiện, không phụ ơn các Mẫu.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ CÚNG MẪU TỨ PHỦ

Ngưỡng vọng:
Tam Tòa Thánh Mẫu, Tứ Phủ Vạn Linh.
Hiển thánh anh linh, che chở sinh linh.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Hôm nay ngày {ngay_lam_le}, thành tâm dâng hương hoa, oản quả 4 màu Tứ Phủ.

Kính lạy:
- Đức Vua Cha Ngọc Hoàng
- Đức Đệ Nhất Mẫu Liễu Hạnh
- Đức Đệ Nhị Mẫu Thượng Ngàn
- Đức Đệ Tam Mẫu Thoải
- Đức Đệ Tứ Mẫu Địa
- 5 Quan, 12 Chầu, 10 Hoàng, 12 Cô, 4 Cậu

Cúi xin chứng giám:
{muc_dich}

Cầu mong:
- Bản mệnh được Mẫu che chở
- Gia đạo bình an, sức khỏe
- Tài lộc hanh thông
- Vạn sự cát tường

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Dùng tại Phủ Dầy, Phủ Tây Hồ, Đền Sòng. Lễ 4 lạy theo Tứ Phủ. Lễ vật có đủ 4 màu.',
    ),
    SoTemplate(
      id: 'so_007',
      tenSo: 'Sớ Cúng Phật (Tam Bảo)',
      loaiSo: 'cung_phat',
      moTa: 'Sớ dâng lên chư Phật tại chùa, lễ Phật Đản, Vu Lan, Vía Phật.',
      noiDungHanViet: '''Nam mô A Di Đà Phật! (3 lần)

Phục dĩ:
Tam Bảo cao tôn, mười phương chư Phật.
Đại Từ Đại Bi, cứu khổ cứu nạn.
Quang minh phổ chiếu, độ thoát chúng sinh.

Viên hữu:
Việt Nam quốc - {dia_chi}
Đệ tử quy y: {ho_ten} - sinh {nam_sinh}.
Hôm nay ngày {ngay_lam_le}, thành tâm sắm sửa hương đăng hoa quả, lục cúng dường, kính dâng lên cửa Tam Bảo.

Cung duy:
Đức Bổn Sư Thích Ca Mâu Ni Phật.
Đức Phật A Di Đà - Tây Phương Cực Lạc.
Đức Phật Dược Sư Lưu Ly.
Đức Quan Thế Âm Bồ Tát.
Đức Đại Thế Chí Bồ Tát.
Đức Văn Thù - Phổ Hiền - Địa Tạng Bồ Tát.
Chư Hộ Pháp Long Thiên.

Phục nguyện:
Đệ tử con từ vô thủy kiếp đến nay, tạo nghiệp xấu vì tham sân si. Nay thành tâm sám hối, quay về Tam Bảo:
{muc_dich}

Cúi xin chư Phật, chư Bồ Tát từ bi gia hộ:
- Phát Bồ đề tâm kiên cố.
- Tâm thanh tịnh, trí khai mở.
- Tật bệnh tiêu trừ, tai ách giải thoát.
- Cha mẹ hiện tiền sống lâu trăm tuổi.
- Cha mẹ đã khuất vãng sinh Tịnh Độ.

Hồi hướng công đức này khắp mười phương.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Đệ tử {ho_ten} - chí thành cung kính bái thượng.

Nam mô A Di Đà Phật!''',
      noiDungNghiaViet: '''SỚ CÚNG PHẬT (TAM BẢO)

Nam mô A Di Đà Phật! (3 lần)

Ngưỡng vọng:
Tam Bảo cao tôn, mười phương chư Phật.
Đại Từ Đại Bi, cứu khổ cứu nạn.

Nay có:
Đệ tử: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Hôm nay ngày {ngay_lam_le}, dâng hương hoa lễ vật chay lên Tam Bảo.

Kính lạy:
- Đức Bổn Sư Thích Ca Mâu Ni Phật
- Đức Phật A Di Đà
- Đức Phật Dược Sư
- Đức Quan Thế Âm Bồ Tát
- Đức Đại Thế Chí - Văn Thù - Phổ Hiền - Địa Tạng

Đệ tử con sám hối lỗi lầm. Cầu xin:
{muc_dich}

Cầu mong:
- Phát Bồ đề tâm
- Tâm thanh tịnh, trí sáng
- Tật bệnh tiêu trừ
- Cha mẹ sống lâu trăm tuổi
- Cha mẹ đã khuất vãng sinh

Hồi hướng cho khắp chúng sinh.

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Đệ tử {ho_ten} kính bái.

Nam mô A Di Đà Phật!''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Dùng tại chùa - lễ chay tuyệt đối. Đọc trước ban Tam Bảo. Lễ 3 lễ.',
    ),
    SoTemplate(
      id: 'so_008',
      tenSo: 'Sớ Tạ Mộ',
      loaiSo: 'ta_mo',
      moTa: 'Sớ dâng tại phần mộ gia tiên dịp Chạp mộ cuối năm hoặc Thanh Minh.',
      noiDungHanViet: '''Phục dĩ:
Mộ phần tổ tiên, nơi an nghỉ ngàn thu.
Con cháu nhớ ơn, tu sửa mộ phần.

Viên hữu:
Việt Nam quốc - {dia_chi}
Hậu duệ: {ho_ten} - sinh {nam_sinh}.
Hôm nay ngày {ngay_lam_le}, thành tâm sắm sửa hương đèn hoa quả, kim ngân tài bảo, kính dâng lên trước phần mộ.

Cung duy:
Đức Địa Tạng Vương Bồ Tát.
Quan Đương Niên Hành Khiển.
Bản cảnh Thành Hoàng chư vị Đại Vương.
Bản xứ Thần Linh Thổ Địa Tôn Thần.
Hương linh: {ten_nguoi}
Cùng các bậc Tổ Khảo, Tổ Tỷ nội ngoại tộc họ.

Phục nguyện:
Hậu duệ con đến trước phần mộ, sửa sang dọn cỏ, thắp nén tâm hương:
- Một năm đã qua, gia đình con cháu vẫn an khang.
- Nay cuối năm, con cháu mời các cụ về ăn Tết.

{muc_dich}

Cúi xin các cụ phù hộ:
- Con cháu trong nhà sức khỏe dồi dào.
- Năm mới vạn sự tốt lành.
- Học hành công danh thăng tiến.
- Tài lộc hanh thông.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Hậu duệ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ TẠ MỘ

Ngưỡng vọng:
Mộ phần tổ tiên, nơi an nghỉ ngàn thu.
Con cháu nhớ ơn, tu sửa phần mộ.

Nay có:
Hậu duệ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Hôm nay ngày {ngay_lam_le}.

Kính lạy:
- Đức Địa Tạng Vương Bồ Tát
- Quan Đương Niên
- Thành Hoàng Bản Cảnh
- Thần Linh Thổ Địa
- Hương linh: {ten_nguoi}
- Tổ tiên nội ngoại

Con cháu đến tạ mộ, mời các cụ về ăn Tết.
{muc_dich}

Cầu mong:
- Con cháu sức khỏe
- Năm mới vạn sự tốt lành
- Học hành thăng tiến
- Tài lộc hanh thông

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Hậu duệ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'ten_nguoi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Đọc tại phần mộ sau khi dọn cỏ. Hóa sớ + vàng mã ngay tại mộ.',
    ),
    SoTemplate(
      id: 'so_009',
      tenSo: 'Sớ Cúng Gia Tiên (Mùng 1 - Rằm)',
      loaiSo: 'gia_tien',
      moTa: 'Sớ dâng gia tiên dịp mùng 1, rằm hàng tháng.',
      noiDungHanViet: '''Phục dĩ:
Tổ tiên thiêng liêng, cội nguồn dòng tộc.
Con cháu nhớ ơn sinh thành dưỡng dục.

Viên hữu:
Việt Nam quốc - {dia_chi}
Hậu duệ: {ho_ten} - sinh {nam_sinh}.
Hôm nay ngày {ngay_lam_le} (Mùng 1 / Rằm), thành tâm sắm sửa hương hoa quả lễ.

Cung duy:
Hoàng Thiên Hậu Thổ chư vị Tôn Thần.
Bản cảnh Thành Hoàng, Bản gia Táo Quân.
Cao Tằng Tổ Khảo, Cao Tằng Tổ Tỷ.
Bá Thúc Đệ Huynh, Cô Di Tỷ Muội nội ngoại.

Phục nguyện:
{muc_dich}

Cúi xin các cụ:
- Giáng về linh sàng, chứng giám lòng thành.
- Phù hộ con cháu mạnh khỏe.
- Gia đạo bình an, công việc hanh thông.
- Con cái học hành tấn tới, hiếu thảo.
- Anh em thuận hòa.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Hậu duệ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ CÚNG GIA TIÊN

Ngưỡng vọng:
Tổ tiên thiêng liêng, cội nguồn dòng tộc.

Nay có:
Hậu duệ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Hôm nay ngày {ngay_lam_le}.

Kính lạy:
- Hoàng Thiên Hậu Thổ
- Thành Hoàng - Táo Quân
- Cao Tằng Tổ Khảo - Tổ Tỷ
- Tổ tiên nội ngoại

Lòng thành cầu mong:
{muc_dich}

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Hậu duệ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Dùng mùng 1, rằm hàng tháng. Đọc trước bàn thờ gia tiên.',
    ),
    SoTemplate(
      id: 'so_010',
      tenSo: 'Sớ Khai Trương - Động Thổ',
      loaiSo: 'khai_truong',
      moTa: 'Sớ khai trương cửa hàng, công ty, động thổ xây nhà.',
      noiDungHanViet: '''Phục dĩ:
Đất lành chim đậu, người tốt việc nên.
Khởi sự đầu xuân, vạn sự hanh thông.

Viên hữu:
Việt Nam quốc - {dia_chi}
Chủ sự: {ho_ten} - sinh {nam_sinh}.
Hôm nay ngày {ngay_lam_le} - ngày hoàng đạo, thành tâm sắm sửa hương đăng hoa quả, mâm cỗ.

Cung duy:
Hoàng Thiên Hậu Thổ chư vị Tôn Thần.
Quan Đương Niên Hành Khiển.
Bản cảnh Thành Hoàng.
Ngũ Phương Ngũ Thổ Long Mạch Tài Thần.
Thần Tài, Thổ Địa Tôn Thần.
Tiền Chủ, Hậu Chủ.

Phục nguyện:
Gia chủ con khởi sự: {muc_dich}

Cúi xin chư vị Tôn Thần:
- Khởi sự thuận lợi, công trình suôn sẻ.
- Khai trương phát đạt, buôn may bán đắt.
- Khách hàng đông vui, tài lộc dồi dào.
- Gặp nhiều quý nhân, tránh xa tiểu nhân.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Chủ sự {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ KHAI TRƯƠNG - ĐỘNG THỔ

Ngưỡng vọng:
Đất lành chim đậu, người tốt việc nên.

Nay có:
Chủ sự: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Hôm nay ngày {ngay_lam_le}.

Kính lạy:
- Hoàng Thiên Hậu Thổ
- Quan Đương Niên
- Thành Hoàng Bản Cảnh
- Ngũ Phương Ngũ Thổ
- Thần Tài Thổ Địa

Khởi sự: {muc_dich}

Cầu xin:
- Khởi sự thuận lợi
- Khai trương phát đạt
- Tài lộc dồi dào
- Gặp nhiều quý nhân

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Chủ sự {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Chọn ngày giờ hoàng đạo hợp tuổi. Đặt mâm cúng trước cửa hàng.',
    ),
    SoTemplate(
      id: 'so_011',
      tenSo: 'Sớ Nhập Trạch',
      loaiSo: 'nhap_trach',
      moTa: 'Sớ khi chuyển về nhà mới.',
      noiDungHanViet: '''Phục dĩ:
An cư lạc nghiệp, cư trú yên bình.
Đất tốt nhà lành, gia đạo thịnh vượng.

Viên hữu:
Việt Nam quốc - {dia_chi}
Gia chủ: {ho_ten} - sinh {nam_sinh}.
Hôm nay ngày {ngay_lam_le} - ngày hoàng đạo, thành tâm sắm sửa hương đăng hoa quả, mâm cỗ.

Cung duy:
Hoàng Thiên Hậu Thổ chư vị Tôn Thần.
Quan Đương Niên Hành Khiển.
Bản cảnh Thành Hoàng.
Bản gia Đông Trù Tư Mệnh Táo Phủ.
Bản gia Thổ Công, Thổ Địa, Long Mạch.
Tiền Chủ, Hậu Chủ.
Cao Tằng Tổ Khảo, Cao Tằng Tổ Tỷ.

Phục nguyện:
Gia đình con xin được nhập trạch về ngôi nhà mới tại địa chỉ trên.
{muc_dich}

Cúi xin chư vị Tôn Thần và Tổ tiên:
- Cho phép nhập trạch.
- Ngôi nhà được che chở.
- Gia đình an khang, sức khỏe.
- Tài lộc vào nhà, làm ăn phát đạt.
- Con cháu thuận hòa.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ NHẬP TRẠCH

Ngưỡng vọng:
An cư lạc nghiệp, cư trú yên bình.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngôi nhà mới tại: {dia_chi}
Hôm nay ngày {ngay_lam_le}.

Kính lạy:
- Hoàng Thiên Hậu Thổ
- Quan Đương Niên
- Thành Hoàng Bản Cảnh
- Táo Quân, Thổ Công, Long Mạch
- Tiền Chủ Hậu Chủ
- Tổ tiên nội ngoại

Xin được nhập trạch nhà mới.
{muc_dich}

Cầu mong:
- Ngôi nhà được che chở
- Gia đình an khang
- Tài lộc vào nhà
- Con cháu thuận hòa

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Chọn ngày giờ hoàng đạo. Người đứng đầu bưng bát hương vào trước.',
    ),
    SoTemplate(
      id: 'so_012',
      tenSo: 'Sớ Cúng Ông Công Ông Táo',
      loaiSo: 'tao_quan',
      moTa: 'Sớ tiễn Táo Quân về Trời ngày 23 tháng Chạp.',
      noiDungHanViet: '''Phục dĩ:
Táo Quân nhà tôi, một năm trông coi.
Tháng Chạp về Trời, tâu trình Ngọc Hoàng.

Viên hữu:
Việt Nam quốc - {dia_chi}
Gia chủ: {ho_ten} - sinh {nam_sinh}.
Hôm nay ngày 23 tháng Chạp {ngay_lam_le}, thành tâm sắm sửa mâm cỗ tiễn Táo, mũ áo cá chép.

Cung duy:
Đông Trù Tư Mệnh Táo Phủ Thần Quân.
Định Phúc Táo Quân.
Bản gia Thổ Công, Thổ Địa.
Long Mạch Tôn Thần.

Phục nguyện:
Trong một năm qua, gia đình có nhiều lỗi lầm. Nay cuối năm, kính xin Ngài:
{muc_dich}

Khi lên chầu Thiên đình, kính xin Ngài:
- Tâu điều tốt đẹp của gia đình.
- Xin gia ân xá tội lỗi lầm.
- Ban phước lộc năm mới.
- Phù hộ gia đạo bình an.

Kính tiễn Ngài Táo Quân về Trời an toàn.

Cẩn sớ.
Tuế thứ 23 tháng Chạp {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ CÚNG ÔNG CÔNG ÔNG TÁO

Ngưỡng vọng:
Táo Quân nhà tôi, một năm trông coi.
Tháng Chạp về Trời, tâu trình Ngọc Hoàng.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Hôm nay ngày 23 tháng Chạp.

Kính lạy:
- Đông Trù Tư Mệnh Táo Phủ Thần Quân
- Định Phúc Táo Quân
- Thổ Công Thổ Địa, Long Mạch

Có nhiều thiếu sót trong năm. Xin Ngài:
{muc_dich}

Khi chầu Trời xin Ngài tâu điều tốt đẹp, xin xá tội, ban phước năm mới.

Cẩn dâng sớ.
Ngày 23 tháng Chạp {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Cúng trước 12h trưa ngày 23 Chạp. Sau khi cúng phóng sinh cá chép.',
    ),
    SoTemplate(
      id: 'so_013',
      tenSo: 'Sớ Cúng Thần Tài',
      loaiSo: 'than_tai',
      moTa: 'Sớ cúng Thần Tài - Thổ Địa, dùng dịp Vía Thần Tài (10/1) hoặc mùng 10 hàng tháng.',
      noiDungHanViet: '''Phục dĩ:
Thần Tài hiển hách, ban lộc khắp nơi.
Người buôn người bán, nhờ ngài độ trì.

Viên hữu:
Việt Nam quốc - {dia_chi}
Gia chủ: {ho_ten} - sinh {nam_sinh}.
Hôm nay ngày {ngay_lam_le}, thành tâm sắm sửa hương đăng hoa quả, bộ tam sên, vàng mã.

Cung duy:
Hoàng Thiên Hậu Thổ chư vị Tôn Thần.
Thần Tài Vị Tiền.
Thổ Địa Tôn Thần.
Đông Trù Tư Mệnh Táo Phủ.
Ngũ Phương Ngũ Thổ.

Phục nguyện:
{muc_dich}

Cúi xin Thần Tài Vị Tiền:
- Giáng đàn chứng giám lòng thành.
- Ban tài tiếp lộc, làm ăn phát đạt.
- Khách hàng đông vui.
- Buôn may bán đắt.
- Tránh hao hụt, tránh tiểu nhân.

Gia chủ hứa kinh doanh chính trực.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ CÚNG THẦN TÀI

Ngưỡng vọng:
Thần Tài hiển hách, ban lộc khắp nơi.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Hôm nay ngày {ngay_lam_le}.

Kính lạy:
- Hoàng Thiên Hậu Thổ
- Thần Tài Vị Tiền
- Thổ Địa Tôn Thần
- Táo Phủ Thần Quân
- Ngũ Phương Ngũ Thổ

{muc_dich}

Cầu xin Thần Tài:
- Ban tài tiếp lộc
- Làm ăn phát đạt
- Khách hàng đông vui
- Tránh hao hụt

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Cúng buổi sáng sớm (7-9h). Đặc biệt ngày 10/1 âm vía Thần Tài.',
    ),
    SoTemplate(
      id: 'so_014',
      tenSo: 'Sớ Dâng Sao Giải Hạn',
      loaiSo: 'giai_han',
      moTa: 'Sớ dâng sao chiếu mệnh đầu năm.',
      noiDungHanViet: '''Phục dĩ:
Cửu Diệu tinh quân, chiếu rọi cõi trần.
Sao tốt sao xấu, mỗi năm chiếu mệnh.

Viên hữu:
Việt Nam quốc - {dia_chi}
Gia chủ: {ho_ten} - sinh {nam_sinh}.
Năm nay sao chiếu mệnh: {ten_nguoi}.
Hôm nay ngày {ngay_lam_le}, thắp đèn nến theo số sao.

Cung duy:
Đức Vua Cha Ngọc Hoàng Thượng Đế.
Đức Thái Tuế Chí Đức Tôn Thần.
Chư vị Tinh Quân Cửu Diệu.
Đặc biệt Tinh Quân: {ten_nguoi}.

Phục nguyện:
{muc_dich}

Cúi xin Tinh Quân {ten_nguoi}:
- Sao tốt thì gia tăng phúc lộc.
- Sao xấu thì giải trừ tai ách.
- Bệnh tật tiêu trừ.
- Gia đạo bình an.
- Tránh tang sự, kiện tụng.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ DÂNG SAO GIẢI HẠN

Ngưỡng vọng:
Cửu Diệu tinh quân chiếu rọi cõi trần.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Năm nay sao chiếu mệnh: {ten_nguoi}
Hôm nay ngày {ngay_lam_le}.

Kính lạy:
- Đức Vua Cha Ngọc Hoàng
- Đức Thái Tuế Tôn Thần
- Chư vị Cửu Diệu Tinh Quân
- Tinh Quân: {ten_nguoi}

{muc_dich}

Cầu xin:
- Sao tốt thêm phúc lộc
- Sao xấu giải tai ách
- Bệnh tật tiêu trừ
- Gia đạo bình an

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'ten_nguoi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Số đèn theo sao: La Hầu 9, Kế Đô 21, Thái Bạch 8.',
    ),
    SoTemplate(
      id: 'so_015',
      tenSo: 'Sớ Giải Hạn Tam Tai',
      loaiSo: 'giai_han',
      moTa: 'Sớ giải hạn 3 năm Tam Tai liên tiếp.',
      noiDungHanViet: '''Phục dĩ:
Tam Tai khó tránh, ba năm liên tiếp.
Người có chính tâm, ắt được an lành.

Viên hữu:
Việt Nam quốc - {dia_chi}
Gia chủ: {ho_ten} - sinh {nam_sinh}.
Năm nay phạm Tam Tai năm thứ: {ten_nguoi}.
Hôm nay ngày {ngay_lam_le}, hình nhân thế mạng.

Cung duy:
Đức Vua Cha Ngọc Hoàng.
Đức Thái Tuế Tôn Thần.
Ba vị Tam Tai cai quản.
Chư vị Cửu Diệu Tinh Quân.

Phục nguyện:
{muc_dich}

Cúi xin các Ngài Tam Tai:
- Giải trừ tai ách 3 năm.
- Tránh tang sự, bệnh tật, kiện tụng.
- Tránh tai nạn lớn, tránh hao tài.
- Gia đạo yên ổn.

Hình nhân thế mạng chịu thay tai ách.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ GIẢI HẠN TAM TAI

Ngưỡng vọng:
Tam Tai khó tránh, ba năm liên tiếp.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Phạm Tam Tai năm thứ: {ten_nguoi}
Hôm nay ngày {ngay_lam_le}.

Kính lạy:
- Đức Vua Cha Ngọc Hoàng
- Đức Thái Tuế
- Ba vị Tam Tai

{muc_dich}

Cầu xin:
- Giải trừ tai ách
- Tránh tang sự
- Tránh tai nạn
- Gia đạo yên ổn

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'ten_nguoi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Tam Tai theo tam hợp tuổi. Nên nhờ thầy có uy tín.',
    ),
    SoTemplate(
      id: 'so_016',
      tenSo: 'Sớ Cầu Tự (xin con)',
      loaiSo: 'cau_tu',
      moTa: 'Sớ cho vợ chồng hiếm muộn mong có con.',
      noiDungHanViet: '''Phục dĩ:
Phật pháp đại bi, ban con cho người.
Mẫu Liễu hiển thánh, ban phúc đường con.

Viên hữu:
Việt Nam quốc - {dia_chi}
Vợ chồng gia chủ:
- Chồng: {ho_ten} - sinh {nam_sinh}
- Vợ: {ten_nguoi}
Hôm nay ngày {ngay_lam_le}, thành tâm sắm sửa hương hoa, bánh phu thê.

Cung duy:
Đức Phật A Di Đà.
Đức Quan Thế Âm Bồ Tát.
Đức Địa Tạng Vương Bồ Tát.
Đức Mẫu Liễu Hạnh.
Tam Tòa Thánh Mẫu.

Phục nguyện:
Vợ chồng kết hôn đã lâu, chưa có con cái.
{muc_dich}

Cúi xin chư Phật, chư Mẫu:
- Ban một mụn con khỏe mạnh, ngoan ngoãn.
- Mẹ tròn con vuông.
- Con hưởng phúc đức tổ tiên.
- Lớn lên hiếu thảo.

Vợ chồng con hứa:
- Sống hiền lương, tích đức.
- Khi có con sẽ nuôi dạy cẩn thận.
- Tạ lễ khi nguyện thành.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Vợ chồng {ho_ten} & {ten_nguoi} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ CẦU TỰ

Ngưỡng vọng:
Phật pháp đại bi, ban con cho người.

Nay có:
- Chồng: {ho_ten} - sinh năm {nam_sinh}
- Vợ: {ten_nguoi}
Ngụ tại: {dia_chi}
Hôm nay ngày {ngay_lam_le}.

Kính lạy:
- Đức Phật A Di Đà
- Đức Quan Thế Âm Bồ Tát
- Đức Địa Tạng Vương Bồ Tát
- Đức Mẫu Liễu Hạnh

Kết hôn đã lâu chưa có con.
{muc_dich}

Cầu xin từ bi:
- Ban một mụn con khỏe mạnh
- Mẹ tròn con vuông
- Lớn lên hiếu thảo

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Vợ chồng {ho_ten} & {ten_nguoi} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'ten_nguoi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Dùng tại Chùa Hương, Bái Đính, Phủ Tây Hồ. Vợ chồng đi cùng.',
    ),
    SoTemplate(
      id: 'so_017',
      tenSo: 'Sớ Trình Đồng Mở Phủ',
      loaiSo: 'trinh_dong',
      moTa: 'Sớ đặc biệt cho người có căn đồng - phải có đồng thầy hướng dẫn.',
      noiDungHanViet: '''⚠️ LƯU Ý: Sớ này dành cho NGHI LỄ ĐẶC BIỆT, phải có đồng thầy uy tín chứng đàn.

Phục dĩ:
Tứ Phủ Công Đồng, vạn linh hiển hách.
Người có căn đồng, được Mẫu gọi về.

Viên hữu:
Việt Nam quốc - {dia_chi}
Tân đồng: {ho_ten} - sinh {nam_sinh}.
Được Đức Mẫu: {ten_nguoi} gọi về.
Hôm nay ngày {ngay_lam_le} - ngày hoàng đạo.

Cung duy:
Đức Vua Cha Ngọc Hoàng.
Tam Tòa Thánh Mẫu.
Năm Tòa Quan Lớn, 12 Chầu Bà, 10 Hoàng.
Tứ Phủ Thánh Cô, Tứ Phủ Thánh Cậu.

Phục nguyện:
Tân đồng có căn đồng, xin được TRÌNH ĐỒNG MỞ PHỦ.
{muc_dich}

Cúi xin Mẫu:
- Chứng giám lòng thành.
- Cho phép mở phủ.
- Bản mệnh được che chở.

Tân đồng thề:
- Hầu Mẫu trọn đời.
- Sống lương thiện, không trục lợi.
- Giữ gìn nghi lễ.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Tân đồng {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ TRÌNH ĐỒNG MỞ PHỦ

⚠️ PHẢI có đồng thầy uy tín chứng đàn.

Ngưỡng vọng:
Tứ Phủ Công Đồng, vạn linh hiển hách.

Nay có:
Tân đồng: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Được Mẫu: {ten_nguoi} gọi về.
Hôm nay ngày {ngay_lam_le}.

Kính lạy:
- Đức Vua Cha Ngọc Hoàng
- Tam Tòa Thánh Mẫu
- 5 Quan, 12 Chầu, 10 Hoàng
- Tứ Phủ Cô Cậu

Xin được Trình Đồng Mở Phủ.
{muc_dich}

Tân đồng thề:
- Hầu Mẫu trọn đời
- Sống lương thiện

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Tân đồng {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'ten_nguoi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: '⚠️ CHỈ dùng khi có đồng thầy uy tín. Không tự ý làm.',
    ),
    SoTemplate(
      id: 'so_018',
      tenSo: 'Sớ Cúng Đầy Tháng - Thôi Nôi',
      loaiSo: 'day_thang',
      moTa: 'Sớ cúng 12 Bà Mụ - Đức Ông cho lễ đầy tháng / thôi nôi.',
      noiDungHanViet: '''Phục dĩ:
Mười hai Bà Mụ, nặn ra hình hài.
Đức Ông trông coi, suốt thời ấu thơ.

Viên hữu:
Việt Nam quốc - {dia_chi}
Cha mẹ bé: {ho_ten} - sinh {nam_sinh}.
Hôm nay ngày {ngay_lam_le}, lễ ĐẦY THÁNG / THÔI NÔI cho bé:
Tên: {ten_nguoi}

Cung duy:
12 Bà Mụ (Trần Tứ Nương, Vạn Tứ Nương, Lâm Cửu Nương, Lưu Thất Nương, Lâm Nhất Nương, Lý Đại Nương, Hứa Đại Nương, Cao Tứ Nương, Tăng Ngũ Nương, Mã Ngũ Nương, Trúc Ngũ Nương, Nguyễn Tam Nương).
Đức Ông trông coi bé.

Phục nguyện:
Cha mẹ tạ ơn 12 Bà Mụ đã nặn ra hình hài cho bé.
{muc_dich}

Cúi xin tiếp tục che chở cho bé:
- Sức khỏe dồi dào.
- Khôn ngoan thông minh.
- Hiếu thảo lễ phép.
- Tránh tai ách, bệnh tật.

Cha mẹ chính thức đặt tên cho bé: {ten_nguoi}.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Cha mẹ bé {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ ĐẦY THÁNG - THÔI NÔI

Ngưỡng vọng:
12 Bà Mụ nặn ra hình hài, Đức Ông trông coi.

Nay có:
Cha mẹ bé: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Hôm nay ngày {ngay_lam_le}, lễ cho bé:
Tên: {ten_nguoi}

Kính lạy 12 Bà Mụ + Đức Ông.

Tạ ơn các Bà Mụ.
{muc_dich}

Cầu xin che chở bé:
- Sức khỏe dồi dào
- Thông minh, học giỏi
- Hiếu thảo lễ phép

Đặt tên cho bé: {ten_nguoi}.

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Cha mẹ bé {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'ten_nguoi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Cúng buổi sáng (9-11h). Đầy tháng bé gái lùi 2 ngày, bé trai lùi 1 ngày.',
    ),
    SoTemplate(
      id: 'so_019',
      tenSo: 'Sớ Hóa Vàng (Mùng 3 Tết)',
      loaiSo: 'gia_tien',
      moTa: 'Sớ tiễn ông bà sau Tết, hóa vàng mã.',
      noiDungHanViet: '''Phục dĩ:
Tết Xuân đã mãn, ông bà về cõi.
Con cháu cảm tạ, lưu lại phúc ân.

Viên hữu:
Việt Nam quốc - {dia_chi}
Hậu duệ: {ho_ten} - sinh {nam_sinh}.
Hôm nay mùng {ngay_lam_le} Tết.

Cung duy:
Hoàng Thiên Hậu Thổ chư vị Tôn Thần.
Quan Đương Niên Hành Khiển.
Bản gia Táo Quân, Thổ Công, Long Mạch.
Cao Tằng Tổ Khảo, Cao Tằng Tổ Tỷ.

Phục nguyện:
Tiệc Xuân đã mãn. Hậu duệ con xin thiêu hóa kim ngân, rước tiễn Tổ tiên về âm cảnh.
{muc_dich}

Kính xin Tổ tiên:
- Lưu phúc, lưu ân cho con cháu.
- Phù hộ dương cơ âm trạch.
- Con cháu bách sự như ý.
- Tài lộc song toàn.

Hẹn các cụ năm sau lại đoàn tụ.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Hậu duệ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ HÓA VÀNG

Ngưỡng vọng:
Tết Xuân đã mãn, ông bà về cõi.

Nay có:
Hậu duệ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Hôm nay mùng {ngay_lam_le} Tết.

Kính lạy:
- Hoàng Thiên Hậu Thổ
- Quan Đương Niên
- Tổ tiên nội ngoại

Tiễn ông bà về cõi.
{muc_dich}

Kính xin:
- Lưu phúc cho con cháu
- Phù hộ dương cơ âm trạch
- Vạn sự bình an

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Hậu duệ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Cúng mùng 3 hoặc mùng 7 Tết. Hóa vàng mã ngoài sân.',
    ),
    SoTemplate(
      id: 'so_020',
      tenSo: 'Sớ Cầu Sức Khỏe - Tiêu Bệnh',
      loaiSo: 'cau_an',
      moTa: 'Sớ dâng cho người bệnh, cầu mong tai qua nạn khỏi.',
      noiDungHanViet: '''Phục dĩ:
Phật Dược Sư đại từ, cứu khổ chúng sinh.
Bệnh tật vô thường, tâm thành cảm động.

Viên hữu:
Việt Nam quốc - {dia_chi}
Gia chủ: {ho_ten} - sinh {nam_sinh}.
Người bệnh: {ten_nguoi}.
Hôm nay ngày {ngay_lam_le}.

Cung duy:
Đức Phật Dược Sư Lưu Ly Quang Như Lai.
Đức Quan Thế Âm Bồ Tát.
Đức Địa Tạng Vương Bồ Tát.
Đức Mẫu Liễu Hạnh.

Phục nguyện:
Người bệnh: {ten_nguoi} đang đau ốm.
{muc_dich}

Cúi xin chư Phật Dược Sư:
- Tiêu trừ bệnh tật.
- Bệnh thuyên giảm, mau lành.
- Tâm thần an lạc.
- Sống lâu thêm.

Gia chủ con xin hứa:
- Làm nhiều việc thiện hồi hướng.
- Ăn chay, niệm Phật, phóng sinh.
- Sống lương thiện.

Cẩn sớ.
Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ CẦU SỨC KHỎE

Ngưỡng vọng:
Phật Dược Sư đại từ, cứu khổ chúng sinh.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Người bệnh: {ten_nguoi}
Hôm nay ngày {ngay_lam_le}.

Kính lạy:
- Đức Phật Dược Sư
- Đức Quan Thế Âm Bồ Tát
- Đức Địa Tạng Vương Bồ Tát

Người bệnh đang đau ốm.
{muc_dich}

Cầu xin:
- Tiêu trừ bệnh tật
- Bệnh thuyên giảm
- Tâm thần an lạc
- Sống lâu thêm

Con hứa làm việc thiện hồi hướng.

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'ten_nguoi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Dùng khi có người thân ốm. Có thể nhờ chùa tụng Kinh Dược Sư.',
    ),
    SoTemplate(
      id: 'so_021',
      tenSo: 'Sớ Điền Hoàn Địa Mạch',
      loaiSo: 'dia_mach',
      moTa: 'Sớ dâng lên Thần linh Thổ địa xin điền hoàn long mạch sau xây sửa, đào bới.',
      noiDungHanViet: '''Phục dĩ:
Địa linh nhân kiệt, mạch lý thông dung.
Bản thổ dĩ an, cát tường cát khánh.
Càn khôn đại hóa, giáng phúc tiêu tai.

Viên hữu:
Việt Nam quốc - {dia_chi} - cư ngụ gia chủ: {ho_ten}.
Hiệp đồng bản gia quyến đẳng, sinh thời {nam_sinh}.
Hôm nay ngày {ngay_lam_le}, thiết lập hương án, sắm sửa {le_vat}, thành tâm kính dâng.

Cung duy:
U Minh Giáo Chủ Địa Tạng Vương Bồ Tát,
Hoàng Thiên Hậu Thổ Chư Vị Tôn Thần,
Thần Kỳ Long Mạch Tôn Thần,
Ngũ Phương Ngũ Thổ Long Mạch Đại Vương,
Bản cảnh Thành Hoàng chư vị Đại Vương,
Đông Trù Tư Mệnh Táo Phủ Thần Quân,
Bản thổ Địa Mạch Thần Quan,
Tiền chủ hậu chủ chư linh.

Phục nguyện:
{muc_dich}

Cầu xin chư vị tôn thần gia hộ:
- Địa mạch thông dung, long thần an vị.
- Thổ công bồi hoàn, gia quyến khang ninh.
- Tai ách tiêu trừ, lộc tài tăng tiến.
- Nhân khẩu bình an, gia đạo cát tường.

Cẩn sớ.

Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ ĐIỀN HOÀN ĐỊA MẠCH

Ngưỡng vọng:
Đất linh nhân kiệt, mạch đất lưu thông.
Đất đai yên ổn, cát tường tốt lành.
Đất trời đại hóa, ban phúc tiêu tai.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Cùng gia quyến, thành tâm thiết lập hương án, sắm sửa lễ vật {le_vat} dâng cúng vào ngày {ngay_lam_le}.

Kính lạy:
- U Minh Giáo Chủ Địa Tạng Vương Bồ Tát
- Hoàng Thiên Hậu Thổ chư vị Tôn Thần
- Thần Kỳ Long Mạch chư vị Tôn Thần
- Ngũ Phương Ngũ Thổ Long Mạch Đại Vương
- Thành Hoàng Bản Cảnh chư vị Đại Vương
- Đông Trù Tư Mệnh Táo Phủ Thần Quân
- Bản Thổ Địa Mạch Thần Quan
- Tiền chủ hậu chủ các vong linh

Cúi xin phù hộ trì:
{muc_dich}

Cầu mong:
- Mạch đất thông suốt, các Thần an vị
- Đất đai bồi hoàn, gia đình an khang
- Tai ách tiêu trừ, lộc tài tăng tiến
- Gia đạo cát tường, bình an

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'le_vat', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Dùng trong lễ tạ đất cuối năm, lễ bồi hoàn địa mạch khi xây cất. Thường chuẩn bị thêm bột hoàn long hoặc ngũ sắc cát trấn đặt dưới đất.',
    ),
    SoTemplate(
      id: 'so_022',
      tenSo: 'Sớ Cải Táng',
      loaiSo: 'cai_tang',
      moTa: 'Sớ dâng thần linh xin phép cải táng di dời phần mộ của hương linh gia tiên.',
      noiDungHanViet: '''Phục dĩ:
Hiếu đạo tôn thân, mộ phần cát địa.
Cải táng di dời, gia tộc hưng hựu.
Âm đức gia phong, phúc trạch diên trường.

Viên hữu:
Việt Nam quốc - {dia_chi} - cư ngụ gia chủ: {ho_ten}.
Hiệp đồng bản gia quyến đẳng, sinh thời {nam_sinh}.
Hôm nay ngày {ngay_lam_le}, tiến hành cải táng di dời phần mộ hương linh: {ten_nguoi}.
Thành tâm sắm sửa lễ vật {le_vat}, kính dâng trước án.

Cung duy:
Địa Tạng Vương Bồ Tát đại từ đại bi,
Hoàng Thiên Hậu Thổ chư vị Tôn Thần,
Bản xứ Thần Linh Thổ Địa Tôn Thần,
Sơn Thần Long Mạch Tôn Thần,
Quan Đương Niên Hành Khiển,
Hương linh {ten_nguoi},
Liệt vị Tổ tiên nội ngoại tộc họ.

Phục nguyện:
{muc_dich}

Cúi xin từ bi thương xót che chở:
- Địa mạch khai thông, thần linh hộ vệ.
- Di dời đắc cát, an táng đắc lợi.
- Vong linh siêu thăng Tịnh Độ, hưởng phúc an lành.
- Con cháu đời đời thịnh vượng, bình an.

Cẩn sớ.

Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ CẢI TÁNG GIA TIÊN

Ngưỡng vọng:
Đạo hiếu kính cha mẹ tổ tiên, phần mộ đặt nơi đất tốt.
Cải táng dời mộ, gia tộc được hưng thịnh.
Đức âm truyền lại, phúc trạch dài lâu.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Cùng gia quyến kính cẩn tiến hành cải táng di dời phần mộ hương linh {ten_nguoi} vào ngày {ngay_lam_le}.
Thành tâm sắm sửa lễ vật {le_vat} dâng trước án.

Kính lạy:
- Đức Địa Tạng Vương Bồ Tát
- Hoàng Thiên Hậu Thổ chư vị Tôn Thần
- Bản xứ Thần Linh Thổ Địa Tôn Thần
- Sơn Thần Long Mạch Tôn Thần
- Quan Đương Niên cai quản bản niên
- Vong linh {ten_nguoi}
- Tổ tiên nội ngoại tộc họ

Cúi xin chứng giám lòng thành phù hộ trì:
{muc_dich}

Cầu mong:
- Đất đai khai thông, thần linh che chở
- Di dời gặp tốt, chôn cất gặp lợi
- Hương linh siêu sinh Tịnh Độ
- Con cháu hưng thịnh bình an

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'ten_nguoi', 'le_vat', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Dùng trong lễ bốc mộ cải táng sang cát gia tiên. Đọc lễ xin phép thần linh tại khu mộ cũ trước khi đào bới.',
    ),
    SoTemplate(
      id: 'so_023',
      tenSo: 'Sớ Trấn Trạch',
      loaiSo: 'tran_trach',
      moTa: 'Sớ trấn trạch an gia trừ tà cát khánh.',
      noiDungHanViet: '''Phục dĩ:
Trạch cát nhân an, trấn ác trừ tà.
Thần binh hộ vệ, gia trạch cát tường.
Khí mạch thanh tịnh, tai ách tiêu trừ.

Viên hữu:
Việt Nam quốc - {dia_chi} - cư ngụ gia chủ: {ho_ten}.
Hiệp đồng bản gia quyến đẳng, sinh thời {nam_sinh}.
Hôm nay ngày {ngay_lam_le}, thiết lập hương án trạch cát đàn tràng, thành tâm sắm sửa lễ vật {le_vat}, kính dâng trước án.

Cung duy:
Đức Vua Cha Ngọc Hoàng Thượng Đế,
Hoàng Thiên Hậu Thổ chư vị Tôn Thần,
Huyền Thiên Trấn Vũ Bản Tôn Đại Đế,
Ngũ Phương Ngũ Đế Long Thần,
Bản gia Đông Trù Tư Mệnh Táo Phủ Thần Quân,
Bản thổ Địa Mạch Thần Quan,
Thổ Công Thổ Địa Thần Kỳ,
Bản gia Thần Quan liệt vị.

Phục nguyện:
{muc_dich}

Cúi xin chư vị tôn thần phù trì gia hộ:
- Thần quang phổ chiếu, tà khí tiêu tan.
- Trấn trạch an bài, gia đạo hưng thịnh.
- Nhân khẩu khang thái, tật bệnh tiêu trừ.
- Tài lộc hanh thông, cát tinh cao chiếu.

Cẩn sớ.

Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ TRẤN TRẠCH AN GIA

Ngưỡng vọng:
Nhà tốt người yên, trấn áp điều xấu trừ tà khí.
Thần binh che chở, nhà cửa được cát tường.
Khí mạch trong sạch, tai ách tiêu trừ.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Cùng gia quyến thiết lập hương án trấn trạch an gia vào ngày {ngay_lam_le}.
Thành tâm sắm sửa lễ vật {le_vat} dâng trước án.

Kính lạy:
- Đức Vua Cha Ngọc Hoàng Thượng Đế
- Hoàng Thiên Hậu Thổ chư vị Tôn Thần
- Huyền Thiên Trấn Vũ Đại Đế
- Ngũ Phương Ngũ Đế Long Thần
- Đông Trù Tư Mệnh Táo Phủ Thần Quân
- Bản Thổ Địa Mạch Thần Quan
- Thổ Công Thổ Địa Long Mạch Thần Kỳ
- Các vị Thần cai quản bản gia

Cúi xin chứng giám phù hộ độ trì:
{muc_dich}

Cầu mong:
- Hào quang soi chiếu, tà khí tiêu tan
- Trấn trạch an vị, gia đạo hưng thịnh
- Người người khỏe mạnh, bệnh tật tiêu trừ
- Tài lộc hanh thông, sao tốt chiếu mệnh

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'le_vat', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Dùng khi làm lễ trấn nhà cửa bằng gương bát quái, bùa trấn trạch cát tường hoặc khi về nhà mới cảm thấy trạch khí bất ổn.',
    ),
    SoTemplate(
      id: 'so_024',
      tenSo: 'Sớ Chung Thất - Bách Nhật',
      loaiSo: 'chung_that_bach_nhat',
      moTa: 'Sớ cúng tuần chung thất (49 ngày) và bách nhật (100 ngày) cho vong linh mới mất.',
      noiDungHanViet: '''Phục dĩ:
Âm thế quy chân, hương hồn siêu độ.
Phật pháp vô biên, tiếp dẫn Tây Phương.
Chung thất bách nhật, hiếu tử kính trình.

Viên hữu:
Việt Nam quốc - {dia_chi} - cư ngụ hiếu tử: {ho_ten}.
Hiệp đồng bản gia quyến đẳng, sinh thời {nam_sinh}.
Hôm nay ngày {ngay_lam_le} (Chung Thất / Bách Nhật) của vong linh: {ten_nguoi}.
Thành tâm thiết lập hương án sắm sửa lễ vật {le_vat}, kính dâng trước án.

Cung duy:
Nam Mô Bổn Sư Thích Ca Mâu Ni Phật,
Nam Mô A Di Đà Phật Tiếp Dẫn Đạo Sư,
Đại Từ Đại Bi Quan Thế Âm Bồ Tát,
Đại Nguyện Địa Tạng Vương Bồ Tát,
Minh Ty Thập Điện Diêm Vương chư vị Bệ Hạ.

Phục nguyện:
{muc_dich}

Cúi xin chư Phật từ bi gia hộ tiếp độ:
- Phật quang tiếp độ, địa ngục xá tội.
- Nghiệp chướng băng tiêu, oan khiên giải thoát.
- Hương linh sớm vãng sinh Cực Lạc Quốc.
- Gia quyến cát tường, an khang khang thái.

Cẩn sớ.

Tuế thứ {ngay_lam_le}
Hiếu tử {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ CHUNG THẤT - BÁCH NHẬT CẦU SIÊU

Ngưỡng vọng:
Cõi âm về chốn chân thực, hương hồn được siêu độ.
Phật pháp vô biên, dẫn đường về Tây Phương.
Ngày cúng 49 ngày / 100 ngày, con cháu hiếu thảo kính trình.

Nay có:
Hiếu tử: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Cùng toàn thể hiếu quyến lập đàn cúng lễ Chung thất / Bách nhật vào ngày {ngay_lam_le} cho vong linh {ten_nguoi}.
Thành tâm sắm sửa lễ vật {le_vat} kính dâng trước án.

Kính lạy:
- Đức Bổn Sư Thích Ca Mâu Ni Phật
- Đức Phật A Di Đà Tiếp Dẫn Đạo Sư
- Đại Từ Đại Bi Quan Thế Âm Bồ Tát
- Đại Nguyện Địa Tạng Vương Bồ Tát
- Minh Ty Thập Điện Diêm Vương chư vị Bệ Hạ

Cúi xin từ bi chứng giám gia hộ phù trì:
{muc_dich}

Cầu mong:
- Ánh sáng Phật pháp soi chiếu, tội lỗi được xá miễn
- Nghiệp chướng tiêu trừ, oan khiên cởi trói
- Vong linh sớm siêu sinh về nước Cực Lạc
- Con cháu bình an, cát tường như ý

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Hiếu tử {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'ten_nguoi', 'le_vat', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Dùng trong lễ cúng tuần Chung thất (49 ngày) hoặc Bách nhật (100 ngày) tại nhà hoặc tại chùa. Ghi rõ họ tên vong linh người mất.',
    ),
    SoTemplate(
      id: 'so_025',
      tenSo: 'Sớ Cúng Giao Thừa',
      loaiSo: 'gia_tien',
      moTa: 'Sớ cúng thời khắc chuyển giao năm cũ sang năm mới (Giao Thừa). Cầu xin quan cựu vương tả nhiệm, tân vương nhậm chức, tổ tiên gia hộ an khang.',
      noiDungHanViet: '''Phục dĩ:
Vạn tượng canh tân, tam dương khai thái.
Tống cựu nghênh tân, giao thừa lễ tiết.
Thần linh giám cách, chứng minh tấm lòng thành kính của gia chủ.

Viên hữu:
Việt Nam quốc - {dia_chi} - cư ngụ gia chủ: {ho_ten}.
Hiệp quyến đẳng, sinh thời {nam_sinh}.
Hôm nay đúng giờ khắc Giao Thừa đón mừng năm mới, thành tâm sửa biện hương hoa phẩm vật, kính dâng lễ mọn trước án.

Cung duy:
Đương niên Hành Khiển Chí Đức Tôn Thần,
Hoàng Thiên Hậu Thổ chư vị Tôn Thần,
Đông Trù Tư Mệnh Táo Phủ Thần Quân,
Liệt vị Gia Tiên Tổ Khảo Tổ Tỷ chư vị Hương linh.

Phục nguyện:
Gia đạo an khang, nhân khẩu bình an.
{muc_dich}
- Đón quan Hành Khiển mới cát tường.
- Tai qua nạn khỏi, lộc tài vượng tiến.
- Vạn sự cát tường, trăm sự như ý.

Cẩn sớ.

Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ CÚNG GIAO THỪA

Ngưỡng vọng:
Muôn vật đổi mới, đón chào khí tiết mùa xuân.
Tiễn năm cũ đi, đón năm mới lại, làm lễ Giao Thừa.
Thần linh chứng giám, soi xét tấm lòng thành kính của gia chủ.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Cùng toàn thể gia đình thành tâm dâng hương hoa phẩm vật nhân giờ khắc Giao Thừa thiêng liêng.

Kính lạy:
- Đương niên Hành Khiển chư vị Tôn Thần
- Hoàng Thiên Hậu Thổ chư vị Tôn Thần
- Đông Trù Tư Mệnh Táo Phủ Thần Quân
- Các cụ Tổ Tiên chư vị Hương Linh trong nhà

Cúi xin chứng giám gia hộ phù trì:
{muc_dich}

Cầu mong:
- Đón mừng năm mới cát tường, bình an
- Mọi người khỏe mạnh, tai ương tiêu trừ
- Tài lộc hanh thông, công việc vạn sự hanh thông

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Dùng trong lễ cúng Giao Thừa (0h00 đêm 30 tháng Chạp). Đọc sớ khi làm lễ cúng ngoài trời hoặc bàn thờ gia tiên, sau đó hóa sớ cùng tiền vàng.',
    ),
    SoTemplate(
      id: 'so_026',
      tenSo: 'Sớ Cúng Tất Niên',
      loaiSo: 'gia_tien',
      moTa: 'Sớ cúng chiều 30 Tết (hoặc 29 Tết), tạ ơn thần linh thổ địa và mời gia tiên tổ tiên về sum họp ăn Tết với con cháu.',
      noiDungHanViet: '''Phục dĩ:
Tuế nguyệt tuần hoàn, cát nhật cát thì.
Tất niên tiết lễ, thành tâm bái tạ.
Thần linh bản địa, liệt tổ liệt tông đồng thùy chứng giám.

Viên hữu:
Việt Nam quốc - {dia_chi} - cư ngụ gia chủ: {ho_ten}.
Hiệp đồng bản gia quyến đẳng, sinh thời {nam_sinh}.
Hôm nay ngày {ngay_lam_le} niên chung Tất Niên, thành tâm sửa biện hương hoa trầu cau cỗ bàn cúng tế dâng lên trước án.

Cung duy:
Bản cảnh Thành Hoàng chư vị Đại Vương,
Đông Trù Tư Mệnh Táo Phủ Thần Quân,
Thổ Công Địa Chủ chư vị Tôn Thần,
Gia tiên đường thượng chư vị Hương linh.

Phục nguyện:
Năm cũ đã qua tai ách tiêu trừ, năm mới sắp đến đón tài tiếp lộc.
{muc_dich}
- Thần linh thổ địa an bài cát khánh.
- Gia tiên phù hộ nhân khang vật thịnh.
- Toàn gia quyến thuộc an khang thịnh vượng.

Cẩn sớ.

Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ CÚNG TẤT NIÊN

Ngưỡng vọng:
Tháng ngày trôi chảy, giờ lành ngày tốt đã đến.
Làm lễ Tất Niên cuối năm, thành tâm tạ ơn.
Thần linh bản xứ cùng tổ tiên nội ngoại đồng chứng giám lòng thành.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Cùng toàn thể gia đình thành tâm dâng hương hoa cỗ bàn nhân ngày Tất Niên cuối năm ngày {ngay_lam_le}.

Kính lạy:
- Thành Hoàng Bản Cảnh chư vị Đại Vương
- Đông Trù Tư Mệnh Táo Phủ Thần Quân
- Thổ Công Thổ Địa chư vị Tôn Thần
- Liệt vị Tổ Tiên nội ngoại chư vong linh

Cúi xin từ bi chứng giám gia hộ phù trì:
{muc_dich}

Cầu mong:
- Năm cũ qua đi mang theo vận hạn xấu, năm mới đến cát tường như ý
- Gia đình sum họp hòa thuận hạnh phúc
- Công việc hanh thông, mọi sự hanh thông thịnh vượng

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung: 'Dùng trong lễ cúng Tất Niên cuối năm (thường chiều 30 hoặc 29 Tết). Đọc sớ trong lễ cúng trước bàn thờ gia tiên trước khi quây quần bữa cơm Tất Niên.',
    ),
  ];
}
