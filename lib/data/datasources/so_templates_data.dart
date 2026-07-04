import '../models/so_template.dart';
import 'so_han_tu_data.dart';
import 'so_han_tu_data_part2.dart';
import 'so_templates_data_part2.dart';

/// 20 mẫu sớ truyền thống — có Hán tự (漢字) đi kèm
class SoTemplatesData {
  /// Tất cả Hán tự content gộp từ 2 file
  static Map<String, String> get _allHanTu => {
        ...SoHanTuData.hanTuContent,
        ...SoHanTuDataPart2.hanTuContent,
      };

  /// Inject noiDungHanTu vào template nếu có
  static SoTemplate _withHanTu(SoTemplate t) {
    final hanTu = _allHanTu[t.id];
    if (hanTu == null) return t;
    return SoTemplate(
      id: t.id,
      tenSo: t.tenSo,
      loaiSo: t.loaiSo,
      moTa: t.moTa,
      noiDungHanViet: t.noiDungHanViet,
      noiDungNghiaViet: t.noiDungNghiaViet,
      noiDungHanTu: hanTu,
      placeholders: t.placeholders,
      huongDanSuDung: t.huongDanSuDung,
    );
  }

  static List<SoTemplate> get all =>
      [..._part1, ...SoTemplatesDataPart2.all].map(_withHanTu).toList();

  static const List<SoTemplate> _part1 = [
    SoTemplate(
      id: 'so_001',
      tenSo: 'Sớ Cầu An',
      loaiSo: 'cau_an',
      moTa: 'Sớ dâng lên thần linh xin bình an cho gia đạo, sức khỏe, tai qua nạn khỏi.',
      noiDungHanViet: '''伏 以

Phục dĩ:

Càn khôn vận hóa, nhật nguyệt tuần hoàn.
Thiên địa vô tư, thường giáng phúc cho người có đức.
Thần linh hiển thánh, chứng minh tấm lòng thành kính của gia chủ.

Viên hữu:

Việt Nam quốc - {dia_chi} - cư ngụ gia chủ: {ho_ten}.
Sinh thời {nam_sinh}, hôm nay là ngày {ngay_lam_le}, thành tâm sắm sửa hương đăng hoa quả, kim ngân tài bảo, kính dâng lên trước án.

Cung duy:

Hoàng Thiên Hậu Thổ chư vị Tôn Thần,
Bản cảnh Thành Hoàng chư vị Đại Vương,
Bản gia Đông Trù Tư Mệnh Táo Phủ Thần Quân,
Bản gia Thổ Công, Thổ Địa, Long Mạch Tôn Thần,
Liệt vị Tổ Khảo Tổ Tỷ chư vị Hương linh.

Phục nguyện:

Gia chủ con cùng toàn gia quyến:
{muc_dich}

Cẩu vọng chư vị Tôn Thần từ bi gia hộ:
- Gia đạo bình an, nhân khẩu khỏe mạnh.
- Tai ách tiêu trừ, vạn sự cát tường.
- Tài lộc hanh thông, gia trung thịnh vượng.
- Trên dưới hòa thuận, già trẻ vui vầy.

Cẩn sớ.

Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''CẨN KÍNH DÂNG SỚ

Ngưỡng vọng:
Trời đất xoay vần, mặt trời mặt trăng tuần hoàn.
Thiên địa công bằng, thường ban phúc cho người có đức.
Thần linh chứng giám tấm lòng thành kính.

Nay có:
Gia chủ: {ho_ten}
Sinh năm: {nam_sinh}
Ngụ tại: {dia_chi}
Hôm nay ngày {ngay_lam_le}, thành tâm sắm sửa hương hoa lễ vật, kính dâng trước án.

Kính lạy:
- Hoàng Thiên Hậu Thổ chư vị Tôn Thần
- Thành Hoàng Bản Cảnh chư vị Đại Vương
- Đông Trù Tư Mệnh Táo Phủ Thần Quân
- Thổ Công Thổ Địa Long Mạch Tôn Thần
- Liệt vị Tổ Tiên chư vị Hương Linh

Cúi xin chứng giám lòng thành, phù hộ độ trì:
{muc_dich}

Cầu mong:
- Gia đạo bình an, mọi người khỏe mạnh
- Tai ách tiêu trừ, vạn sự tốt lành
- Tài lộc hanh thông, gia đình thịnh vượng
- Trên dưới hòa thuận

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung:
          'Sớ này dùng trong dịp đầu năm, lễ Tết hoặc khi muốn cầu bình an cho gia đình. Đọc sớ trong lễ cúng, sau đó hóa sớ cùng vàng mã.',
    ),

    SoTemplate(
      id: 'so_002',
      tenSo: 'Sớ Giải Hạn',
      loaiSo: 'giai_han',
      moTa: 'Sớ dâng lên xin giải hạn Tam Tai, Kim Lâu, Hoang Ốc, sao xấu chiếu mệnh.',
      noiDungHanViet: '''伏 以

Phục dĩ:

Thiên hữu cửu tinh, địa hữu cửu cung.
Cát hung họa phúc, đều do tinh thần định.
Người có chính tâm, ắt được thần linh phù hộ.

Viên hữu:

Việt Nam quốc - {dia_chi}
Gia chủ: {ho_ten} - sinh {nam_sinh}
Năm nay vận hạn chiếu mệnh, tâm bất an, cầu mong giải trừ.

Hôm nay ngày {ngay_lam_le}, thành tâm sắm sửa hương đăng hoa quả, kim ngân vàng mã, kính dâng lên trước án.

Cung duy:

Đức Vua Cha Ngọc Hoàng Thượng Đế,
Tam Tòa Thánh Mẫu - Tứ Phủ Vạn Linh,
Đức Thái Tuế Chí Đức Tôn Thần,
Chư vị Tinh Quân Cửu Diệu - Bắc Đẩu Thất Tinh,
Hoàng Thiên Hậu Thổ chư vị Tôn Thần,
Bản cảnh Thành Hoàng chư vị Đại Vương.

Phục nguyện:

Gia chủ con thành tâm hối lỗi những điều bất thiện đã qua.
Nay xin chư vị Tôn Thần gia ân:
{muc_dich}

- Giải trừ tai ương, vận hạn tiêu tan.
- Sao xấu thoái lui, sao tốt chiếu lâm.
- Tật bệnh khỏi, gia đạo an.
- Tâm thân thanh tịnh, công việc hanh thông.

Gia chủ con nguyện làm điều thiện, ăn ở hiền lương, không phụ ơn các đấng tôn thần.

Cẩn sớ.

Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ GIẢI HẠN

Ngưỡng vọng:
Trên trời có chín sao, dưới đất có chín cung.
Tốt xấu họa phúc, đều do tinh thần định đoạt.
Người có lòng chính trực, sẽ được thần linh phù hộ.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Năm nay vận hạn chiếu mệnh, tâm không yên, mong được giải trừ.

Hôm nay ngày {ngay_lam_le}, thành tâm sắm sửa hương hoa lễ vật, kim ngân vàng mã, kính dâng lên trước án.

Kính lạy:
- Đức Vua Cha Ngọc Hoàng Thượng Đế
- Tam Tòa Thánh Mẫu, Tứ Phủ Vạn Linh
- Đức Thái Tuế Chí Đức Tôn Thần
- Chư vị Cửu Diệu Tinh Quân - Bắc Đẩu Thất Tinh
- Hoàng Thiên Hậu Thổ chư vị Tôn Thần
- Thành Hoàng Bản Cảnh chư vị Đại Vương

Cúi xin chư vị từ bi:
Gia chủ con thành tâm sám hối những điều chưa tốt đã qua.
Nay xin các Ngài gia ân:
{muc_dich}

Cầu mong:
- Tai ương giải trừ, vận hạn tiêu tan
- Sao xấu lui, sao tốt chiếu
- Tật bệnh khỏi, gia đạo an
- Tâm thân thanh tịnh, công việc hanh thông

Con nguyện làm việc thiện, sống hiền lương, không phụ ơn các Ngài.

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung:
          'Dùng khi gặp năm hạn (Tam Tai, Kim Lâu, Hoang Ốc) hoặc gặp sao xấu (La Hầu, Kế Đô, Thái Bạch). Thường làm lễ dâng sao đầu năm (tháng Giêng) hoặc theo lịch riêng từng sao.',
    ),

    SoTemplate(
      id: 'so_003',
      tenSo: 'Sớ Cầu Siêu',
      loaiSo: 'cau_sieu',
      moTa: 'Sớ cầu siêu cho người thân đã khuất, vong linh oan gia trái chủ.',
      noiDungHanViet: '''伏 以

Phục dĩ:

Sinh tử lẽ thường, âm dương cách biệt.
Phật pháp vô biên, cứu độ vong linh.
Người sống có lòng, kẻ khuất ắt được an.

Viên hữu:

Việt Nam quốc - {dia_chi}
Gia chủ: {ho_ten} - sinh {nam_sinh}
Hôm nay ngày {ngay_lam_le}, thành tâm sắm sửa hương đăng, hoa quả, kim ngân, kính dâng lên trước án.

Cung duy:

Đức Phật A Di Đà - giáo chủ Tây Phương Cực Lạc,
Đức Quan Thế Âm Bồ Tát - đại từ đại bi,
Đức Đại Thế Chí Bồ Tát,
Đức Địa Tạng Vương Bồ Tát - cứu độ chúng sinh nơi địa ngục,
Chư vị Hộ Pháp Thiện Thần.

Phục nguyện:

Gia chủ con kính cẩn thỉnh cầu chư Phật, chư Bồ Tát từ bi tiếp dẫn hương linh:

{ten_nguoi}
{muc_dich}

Cùng các bậc Tổ Tiên nội ngoại, vong linh oan gia trái chủ, các hương hồn cô đơn không nơi nương tựa, được:

- Vãng sinh Tây Phương Cực Lạc Quốc.
- Lìa khổ được vui, siêu sinh tịnh độ.
- Oan trái tiêu trừ, nghiệp chướng giải thoát.
- Sớm về nơi an lành, hưởng phúc đời đời.

Gia chủ con nguyện làm điều lành, tích phước hồi hướng cho người đã khuất.

Cẩn sớ.

Tuế thứ {ngay_lam_le}
Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ CẦU SIÊU

Ngưỡng vọng:
Sinh tử là lẽ thường, âm dương cách biệt.
Phật pháp vô biên, cứu độ vong linh.
Người sống có lòng, người khuất sẽ được an.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Hôm nay ngày {ngay_lam_le}, thành tâm sắm sửa hương hoa lễ vật, kim ngân, kính dâng lên trước án.

Kính lạy:
- Đức Phật A Di Đà - giáo chủ Tây Phương Cực Lạc
- Đức Quan Thế Âm Bồ Tát - đại từ đại bi
- Đức Đại Thế Chí Bồ Tát
- Đức Địa Tạng Vương Bồ Tát - cứu độ chúng sinh
- Chư vị Hộ Pháp Thiện Thần

Gia chủ con thành tâm cầu xin chư Phật, chư Bồ Tát từ bi tiếp dẫn hương linh:

{ten_nguoi}
{muc_dich}

Cùng các bậc Tổ Tiên nội ngoại, các vong linh oan gia trái chủ, hương hồn cô đơn không nơi nương tựa, được:

- Vãng sinh Tây Phương Cực Lạc
- Lìa khổ được vui, siêu sinh tịnh độ
- Oan trái tiêu trừ, nghiệp chướng giải thoát
- Sớm về nơi an lành, hưởng phúc đời đời

Con nguyện làm việc thiện, tích phúc hồi hướng cho người đã khuất.

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'ten_nguoi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung:
          'Dùng trong lễ cầu siêu cho người mới mất (49 ngày, 100 ngày, giỗ đầu, giỗ hết) hoặc lễ Vu Lan, lễ Rằm tháng 7. Thường làm tại chùa với sự chứng minh của chư tăng.',
    ),

    SoTemplate(
      id: 'so_004',
      tenSo: 'Sớ Cúng Giỗ',
      loaiSo: 'gia_tien',
      moTa: 'Sớ dâng trong ngày giỗ tổ tiên, người thân.',
      noiDungHanViet: '''伏 以

Phục dĩ:

Cây có cội, nước có nguồn.
Con cháu nhớ ơn sinh thành dưỡng dục.
Năm tháng qua đi, lòng thành con không phai.

Viên hữu:

Việt Nam quốc - {dia_chi}
Hậu duệ: {ho_ten} - sinh {nam_sinh}
Hôm nay ngày {ngay_lam_le} - chính ngày húy nhật của:
{ten_nguoi}

Con cháu thành tâm sắm sửa hương đăng hoa quả, mâm cao cỗ đầy, kính dâng lên trước án linh sàng.

Cung duy:

Hiển khảo / Hiển tỷ (cha / mẹ đã khuất),
Cao Tằng Tổ Khảo, Cao Tằng Tổ Tỷ,
Bá Thúc Đệ Huynh, Cô Di Tỷ Muội nội ngoại tộc họ.
Chư vị Hương Linh.

Phục nguyện:

Hôm nay con cháu tề tựu đông đủ, dâng lễ giỗ kỵ của người thân đã khuất. Lòng thành con cháu xin được bày tỏ:
{muc_dich}

Cúi xin hương linh chứng giám, thụ hưởng lễ vật, phù hộ độ trì cho con cháu:
- Sức khỏe dồi dào, gia đạo bình an.
- Công danh sự nghiệp thăng tiến.
- Con cái hiếu thảo, học hành đỗ đạt.
- Anh em thuận hòa, gia tộc hưng thịnh.

Cẩn sớ.

Tuế thứ {ngay_lam_le}
Hậu duệ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ CÚNG GIỖ

Ngưỡng vọng:
Cây có cội, nước có nguồn.
Con cháu nhớ ơn sinh thành dưỡng dục.
Năm tháng qua đi, lòng thành không phai.

Nay có:
Hậu duệ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Hôm nay ngày {ngay_lam_le} - đúng ngày giỗ của:
{ten_nguoi}

Con cháu thành tâm sắm sửa hương hoa lễ vật, mâm cỗ đầy đủ, kính dâng lên trước án.

Kính mời:
- Hiển khảo / Hiển tỷ (cha mẹ đã khuất)
- Cao Tằng Tổ Khảo, Cao Tằng Tổ Tỷ
- Bá Thúc Đệ Huynh, Cô Di Tỷ Muội nội ngoại
- Chư vị Hương Linh gia tộc

Cúi xin chứng giám:
Hôm nay con cháu tề tựu, dâng lễ giỗ kỵ. Lòng thành xin được bày tỏ:
{muc_dich}

Cầu xin hương linh phù hộ:
- Sức khỏe dồi dào, gia đạo bình an
- Công danh sự nghiệp thăng tiến
- Con cháu hiếu thảo, học hành tấn tới
- Anh em thuận hòa, gia tộc hưng thịnh

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Hậu duệ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'ten_nguoi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung:
          'Dùng trong ngày giỗ tổ tiên (giỗ đầu, giỗ hết, giỗ thường). Đọc sớ trước khi mời cơm gia tiên. Hóa sớ cùng vàng mã sau khi hương tàn.',
    ),

    SoTemplate(
      id: 'so_005',
      tenSo: 'Sớ Cầu Duyên',
      loaiSo: 'cau_duyen',
      moTa: 'Sớ dâng lên Mẫu xin nhân duyên, gặp người bạn đời tốt.',
      noiDungHanViet: '''伏 以

Phục dĩ:

Nhân duyên thiên định, tình duyên có số.
Mẫu Liễu Hạnh hiển thánh, ban phúc trùng phùng.
Người có tâm thành, ắt gặp duyên lành.

Viên hữu:

Việt Nam quốc - {dia_chi}
Tín nữ / Gia chủ: {ho_ten} - sinh {nam_sinh}
Tuổi đã trưởng thành, duyên phận chưa thành.

Hôm nay ngày {ngay_lam_le}, thành tâm sắm sửa hương hoa lễ vật, trầu cau bánh phu thê, kính dâng lên trước án Mẫu.

Cung duy:

Đức Vua Cha Ngọc Hoàng Thượng Đế,
Đức Thiên Tiên Quỳnh Hoa Mẫu Liễu Hạnh,
Đức Đệ Nhị Mẫu Thượng Ngàn,
Đức Đệ Tam Mẫu Thoải,
Đức Quan Thế Âm Bồ Tát từ bi cứu khổ,
Tứ Phủ Chầu Bà - Tứ Phủ Cô Đồng.

Phục nguyện:

Con người trần tục, lòng còn nhiều ước nguyện. Nay xin Mẫu, xin Đức Quan Âm từ bi chứng giám:
{muc_dich}

Xin ban cho con một mối nhân duyên tốt đẹp:
- Người bạn đời có tâm hồn lương thiện.
- Hiếu thuận với cha mẹ hai bên.
- Yêu thương con thật lòng, tâm đầu ý hợp.
- Sức khỏe tốt, công việc ổn định.

Cúi xin Mẫu se duyên cho con sớm gặp người có duyên phận, kết tóc xe tơ, nên vợ nên chồng, xây dựng tổ ấm hạnh phúc, con cái khỏe mạnh hiếu thảo.

Con xin hứa khi nguyện thành sẽ về tạ lễ, làm việc thiện, sống lương thiện, không phụ ơn các Mẫu.

Cẩn sớ.

Tuế thứ {ngay_lam_le}
Tín nữ / Gia chủ {ho_ten} - cẩn thủ bái thượng.''',
      noiDungNghiaViet: '''SỚ CẦU DUYÊN

Ngưỡng vọng:
Nhân duyên thiên định, tình duyên có số.
Mẫu Liễu Hạnh hiển thánh, ban phúc trùng phùng.
Người có tâm thành, ắt gặp duyên lành.

Nay có:
Gia chủ: {ho_ten} - sinh năm {nam_sinh}
Ngụ tại: {dia_chi}
Tuổi đã trưởng thành, duyên phận chưa thành.

Hôm nay ngày {ngay_lam_le}, thành tâm sắm sửa hương hoa lễ vật, trầu cau bánh phu thê, kính dâng lên trước án Mẫu.

Kính lạy:
- Đức Vua Cha Ngọc Hoàng Thượng Đế
- Đức Thiên Tiên Quỳnh Hoa Mẫu Liễu Hạnh
- Đức Đệ Nhị Mẫu Thượng Ngàn
- Đức Đệ Tam Mẫu Thoải
- Đức Quan Thế Âm Bồ Tát
- Tứ Phủ Chầu Bà - Tứ Phủ Cô Đồng

Cúi xin chứng giám lòng thành:
{muc_dich}

Xin ban cho con một mối nhân duyên tốt đẹp:
- Người bạn đời có tâm hồn lương thiện
- Hiếu thuận với cha mẹ hai bên
- Yêu thương con thật lòng, tâm đầu ý hợp
- Sức khỏe tốt, công việc ổn định

Xin Mẫu se duyên cho con sớm gặp người có duyên, kết tóc xe tơ, xây dựng tổ ấm hạnh phúc.

Con nguyện sống lương thiện, làm việc thiện, không phụ ơn các Mẫu.

Cẩn dâng sớ.
Ngày {ngay_lam_le}
Gia chủ {ho_ten} kính bái.''',
      placeholders: ['ho_ten', 'nam_sinh', 'dia_chi', 'muc_dich', 'ngay_lam_le'],
      huongDanSuDung:
          'Dùng tại Chùa Hà, Phủ Tây Hồ, Phủ Dầy. Người chưa kết hôn nên đi cầu duyên vào mùng 1, ngày Rằm hoặc ngày vía Quan Âm (19/2, 19/6, 19/9 âm). Sau khi cầu, giữ tâm thanh tịnh, sống lương thiện.',
    ),
  ];

  static SoTemplate? findById(String id) {
    try {
      return all.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }

  static int get totalCount => all.length;

  static Map<String, List<SoTemplate>> get groupedByType {
    final result = <String, List<SoTemplate>>{};
    for (final t in all) {
      result.putIfAbsent(t.loaiSo, () => []).add(t);
    }
    return result;
  }
}
