import '../models/van_khan.dart';
import 'van_khan_data_part2.dart';
import 'van_khan_data_part3.dart';

/// Dữ liệu thư viện văn khấn miền Bắc (56 bài)
/// Nguồn: "Văn khấn cổ truyền Việt Nam" - Trương Thìn (NXB Văn hóa Thông tin),
/// "Việt Nam phong tục" - Phan Kế Bính, "Đất lề quê thói" - Nhất Thanh,
/// "Tín ngưỡng thờ Mẫu Tứ Phủ" - Ngô Đức Thịnh.
class VanKhanData {
  /// Tổng hợp toàn bộ 56 bài văn khấn từ 3 phần
  static List<VanKhan> get all => [
        ..._part1,
        ...VanKhanDataPart2.all,
        ...VanKhanDataPart3.all,
      ];

  /// PHẦN 1 - 16 bài đầu tiên (cơ bản nhất)
  static const List<VanKhan> _part1 = [
    // =========================================================
    // A. CÚNG TẠI GIA
    // =========================================================
    VanKhan(
      id: 'vk_001',
      tenBai: 'Văn khấn Gia Tiên ngày thường (Mùng 1, Ngày Rằm)',
      phanLoai: 'gia_tien',
      dipDung: ['Mùng 1 âm lịch', 'Ngày Rằm (15 âm)', 'Ngày thường'],
      leVat: [
        'Hương (3 nén hoặc 5 nén)',
        'Hoa tươi (hoa cúc, hoa hồng)',
        'Quả (mâm ngũ quả hoặc 1-3 loại quả tươi)',
        'Trầu cau (3 hoặc 5 lá)',
        'Nước sạch (1 chén)',
        'Rượu trắng (1 chén)',
        'Bánh kẹo hoặc oản',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy ngài Bản cảnh Thành Hoàng, ngài Bản xứ Thổ địa, ngài Bản gia Táo Quân cùng chư vị Tôn Thần.
Con kính lạy Tổ tiên, Hiển khảo, Hiển tỷ, chư vị Hương linh nội ngoại gia tiên họ...

Gia chủ (chúng) con là:................................................
Ngụ tại:.........................................................................

Hôm nay là ngày... tháng... năm... (âm lịch), gặp tiết... (Mùng 1/Rằm), gia chủ con thành tâm sửa biện hương hoa lễ vật, kim ngân trà quả, đốt nén tâm hương dâng lên trước án.

Chúng con kính mời ngài Bản cảnh Thành Hoàng chư vị Đại Vương, ngài Bản xứ Thần linh Thổ địa, ngài Bản gia Táo Quân, Ngũ phương, Long Mạch, Tài thần. Cúi xin các ngài giáng lâm trước án, chứng giám lòng thành thụ hưởng lễ vật.

Chúng con kính mời các cụ Tổ Khảo, Tổ Tỷ, chư vị Hương linh gia tiên nội ngoại họ..., cúi xin thương xót con cháu linh thiêng hiện về, chứng giám tâm thành, thụ hưởng lễ vật.

Gia chủ con lại kính mời các vị Tiền chủ, Hậu chủ ngụ tại nhà này, đất này đồng lâm án tiền, đồng lai hâm hưởng, phù hộ cho gia đình chúng con luôn luôn mạnh khỏe, mọi sự bình an, vạn sự tốt lành, làm ăn phát đạt, gia đình hòa thuận.

Chúng con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần, vái 3 vái)''',
      huongDanDoc: 'Đọc giọng trầm, chậm rãi, chắp tay ngang ngực. Thắp 3 nén hương trước khi đọc. Đọc xong vái 3 vái, chờ hương tàn 2/3 rồi hóa vàng.',
      kiengKy: [
        'Không mặc đồ ngắn, hở hang khi cúng',
        'Phụ nữ đang kinh nguyệt không nên trực tiếp cúng',
        'Không nói cười to, đi lại ồn ào khi cúng',
        'Không để trẻ con nghịch bàn thờ',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 100,
    ),

    VanKhan(
      id: 'vk_002',
      tenBai: 'Văn khấn Thổ Công - Táo Quân hàng tháng',
      phanLoai: 'tho_cong',
      dipDung: ['Mùng 1 âm', 'Ngày Rằm', 'Lễ Tết'],
      leVat: [
        'Hương 3 nén',
        'Hoa tươi',
        'Trầu cau',
        'Rượu, nước',
        'Tiền vàng',
        'Mâm cỗ chay hoặc mặn tùy điều kiện',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy ngài Đông Trù Tư Mệnh Táo Phủ Thần Quân.
Con kính lạy ngài Bản gia Thổ Công, Thổ Địa, Thổ Kỳ Long Mạch Tôn Thần.
Con kính lạy các ngài Ngũ Phương, Ngũ Thổ, Phúc Đức Chính Thần.

Gia chủ con là:.....................................................
Ngụ tại:.................................................................

Hôm nay là ngày... tháng... năm... âm lịch, gia chủ con thành tâm sửa biện hương hoa lễ vật, kim ngân trà quả, đốt nén tâm hương dâng lên trước án.

Chúng con kính mời ngài Đông Trù Tư Mệnh Táo Phủ Thần Quân hiển linh trước án thụ hưởng lễ vật.

Kính mời ngài Bản gia Thổ Công, ngài Bản gia Thổ Địa Long Mạch Tôn Thần. Cúi xin các Ngài thương xót gia chủ giáng lâm trước án, chứng giám lòng thành, thụ hưởng lễ vật.

Cúi mong các ngài phù hộ độ trì cho gia đình chúng con an khang thịnh vượng, vạn sự tốt lành, gia đạo hưng long, sở cầu như ý, sở nguyện tòng tâm.

Chúng con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Đứng trước bàn thờ Thổ Công - Táo Quân (thường đặt ở bếp hoặc bàn thờ riêng). Đọc to vừa phải, rõ ràng.',
      kiengKy: [
        'Không đặt bàn thờ Táo Quân gần nhà vệ sinh',
        'Không để bếp bẩn khi cúng Táo',
        'Không sát sinh ngay tại bếp ngày cúng',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 90,
    ),

    VanKhan(
      id: 'vk_003',
      tenBai: 'Văn khấn Thần Tài - Thổ Địa (Mùng 10 Âm lịch hàng tháng)',
      phanLoai: 'than_tai',
      dipDung: ['Mùng 10 âm hàng tháng', 'Vía Thần Tài (10/1 âm)', 'Sáng sớm hàng ngày'],
      leVat: [
        'Hương (1 nén buổi sáng)',
        'Hoa tươi (hoa đồng tiền, hoa cúc vàng)',
        '5 loại trái cây (mâm ngũ quả nhỏ)',
        'Thuốc lá, trầu cau',
        'Nước, rượu, cà phê',
        'Bộ tam sên (3 món): trứng luộc, tôm/cua luộc, thịt heo luộc',
        'Vàng mã - tiền lễ',
        'Cá lóc nướng (dịp vía Thần Tài lớn)',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy ngài Hoàng Thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy ngài Đông trù Tư Mệnh Táo Phủ Thần Quân.
Con kính lạy Thần Tài vị tiền.
Con kính lạy các ngài Thần linh, Thổ Địa cai quản trong xứ này.

Gia chủ con là:......................................................
Ngụ tại:..................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Gia chủ con thành tâm sửa biện hương hoa, lễ vật, kim ngân, trà quả và các thứ cúng dâng, bày ra trước án kính mời ngài Thần Tài tiền vị, Thổ Địa và chư vị Tôn Thần chứng giám.

Cúi xin Thần Tài thương xót gia chủ, giáng lâm trước án, chứng giám lòng thành, thụ hưởng lễ vật, phù trì gia chủ chúng con an ninh khang thái, vạn sự tốt lành, gia đạo hưng long thịnh vượng, lộc tài tăng tiến, tâm đạo mở mang, sở cầu tất ứng, sở nguyện tòng tâm.

Chúng con lễ bạc tâm thành, trước án kính lễ cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Cúng vào buổi sáng sớm (7-9h là giờ Thần Tài hiển linh). Lau dọn bàn thờ Thần Tài sạch sẽ trước khi cúng. Sau khi cúng, không hóa hết đồ - giữ lại 1 phần "ăn lộc".',
      kiengKy: [
        'Không đặt bàn thờ Thần Tài đối diện cửa nhà vệ sinh',
        'Không để bụi bẩn trên bàn thờ',
        'Không di chuyển bát hương Thần Tài tùy tiện',
        'Phụ nữ có thai/kinh nguyệt hạn chế cúng trực tiếp',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn; Tập tục dân gian miền Bắc',
      doPhoBien: 95,
    ),

    VanKhan(
      id: 'vk_004',
      tenBai: 'Văn khấn Ông Công Ông Táo (23 tháng Chạp)',
      phanLoai: 'tho_cong',
      dipDung: ['23 tháng Chạp âm lịch'],
      leVat: [
        '3 bộ mũ áo Táo Quân (2 mũ ông, 1 mũ bà)',
        '3 con cá chép sống (để phóng sinh sau khi cúng)',
        'Mâm cỗ mặn: gà luộc, xôi gấc, giò lụa, canh măng',
        'Hoa tươi, mâm ngũ quả',
        'Trầu cau, rượu, nước, hương',
        'Tiền vàng, vàng mã',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Ngài Đông Trù Tư Mệnh Táo Phủ Thần Quân.

Gia chủ (chúng) con là:.................................................
Ngụ tại:.........................................................................

Hôm nay là ngày 23 tháng Chạp năm... âm lịch. Gia chủ chúng con thành tâm sắp sửa hương hoa phẩm vật, xiêm hài áo mũ, kính dâng tôn thần. Thắp nén tâm hương gia chủ con thành tâm kính bái.

Chúng con kính mời ngài Đông Trù Tư Mệnh Táo Phủ Thần Quân hiển linh trước án thụ hưởng lễ vật.

Cúi xin tôn thần gia ân xá tội cho mọi lỗi lầm trong năm qua gia chủ chúng con sai phạm. Xin tôn thần ban phước lộc, phù hộ toàn gia chúng con, trai gái, già trẻ sức khỏe dồi dào, an khang thịnh vượng, vạn sự tốt lành.

Khi lên chầu Thiên đình, kính xin Ngài tâu lên Ngọc Hoàng Thượng đế những điều tốt đẹp của gia đình chúng con.

Chúng con lễ bạc tâm thành, kính lễ cầu xin, mong tôn thần phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Cúng vào trưa hoặc chiều ngày 23 tháng Chạp (trước 12h trưa là tốt nhất). Sau khi cúng xong, mang cá chép ra sông/hồ phóng sinh để Táo Quân cưỡi về Trời.',
      kiengKy: [
        'Không cúng sau giờ Ngọ (12h trưa) ngày 23',
        'Không phóng sinh cá ở chỗ nước bẩn, nước tù',
        'Không nướng/chiên cá chép',
        'Không cúng các món làm từ cá chép',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn; Đất lề quê thói - Nhất Thanh',
      doPhoBien: 98,
    ),

    VanKhan(
      id: 'vk_005',
      tenBai: 'Văn khấn Giao Thừa ngoài trời (Lễ Trừ Tịch)',
      phanLoai: 'gia_tien',
      dipDung: ['Đêm 30 tháng Chạp (Giao Thừa)'],
      leVat: [
        'Mâm cỗ đặt giữa sân hoặc trước cửa nhà',
        'Gà trống luộc nguyên con (ngậm hoa hồng đỏ)',
        'Xôi gấc đỏ',
        'Bánh chưng',
        'Hoa tươi (cành đào nhỏ, hoa cúc vàng)',
        'Mâm ngũ quả',
        'Trầu cau, rượu, nước, hương đèn',
        'Vàng mã, tiền lễ',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Kính lạy: Đức Đương Lai Hạ Sinh Di Lặc Tôn Phật.
Hoàng Thiên Hậu Thổ chư vị tôn Thần.
Ngài Cựu niên Đương cai Hành khiển: ... Vương Hành Khiển, ... Hành binh chi Thần, ... phán quan.
Ngài Đương niên Thiên quan: ... Vương Hành Khiển, ... Hành binh chi Thần, ... phán quan.
Các ngài Ngũ phương, Ngũ hổ, Long mạch, Táo quân, chư vị Tôn Thần.

Nay là phút Giao thừa năm... chuyển sang năm...

Chúng con là:................................................................
Ngụ tại:............................................................................

Phút thiêng liêng Giao thừa vừa tới, năm cũ qua đi, đón mừng năm mới, tam dương khai thái, vạn tượng canh tân. Nay ngài Thái tuế tôn thần trên vâng lệnh Thượng Đế giám sát vạn dân, dưới bảo hộ sinh linh tảo trừ yêu nghiệt.

Quan cũ về triều cửa khuyết, lưu phúc lưu ân. Quan mới xuống thay, thể đức hiếu sinh, ban tài tiếp lộc. Nhân buổi tân xuân, gia chủ chúng con thành tâm sửa biện hương hoa phẩm vật, nghi lễ cung trần, dâng lên trước án.

Cúng dâng Phật Thánh, dâng hiến Tôn Thần, đốt nén tâm hương dốc lòng bái thỉnh. Chúng con kính mời ngài Cựu niên Đương cai, ngài Tân niên Đương cai Thái tuế chí đức Tôn Thần, ngài Bản cảnh Thành hoàng chư vị đại vương, ngài bản xứ Thần linh Thổ địa, Phúc đức chính thần, các ngài Ngũ phương, Ngũ thổ, Long mạch Tài thần, các bản gia Táo quân và chư vị Thần linh cai quản ở trong xứ này, cúi xin giáng lâm trước án thụ hưởng lễ vật.

Nguyện cho gia chủ: Minh niên khang thái, trú dạ cát tường, độ cho chúng con mọi duyên thuận lợi, công việc hanh thông. Người người được chữ bình an, tháng ngày được hưởng phần lợi lộc. Âm phù dương trợ, sở nguyện tòng tâm.

Bốn mùa không hạn ách nào xâm, tám tiết có điềm lành tiếp ứng.

Gia chủ lại kính mời các vị vong linh tiền chủ, hậu chủ ở trong đất này cùng về hâm hưởng, xin ban cho sức khỏe dồi dào, vạn sự tốt lành.

Chúng con lễ bạc tâm thành, trước án kính lễ, cúi xin chứng giám phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần, vái 3 vái)''',
      huongDanDoc: 'Cúng đúng phút Giao Thừa (0h00). Đặt mâm cỗ ngoài trời (sân, ban công, trước cửa). Đọc văn khấn ngoài trời TRƯỚC, sau đó vào nhà cúng tổ tiên. Tên Hành Khiển thay đổi theo năm (tra cứu theo can chi năm).',
      kiengKy: [
        'Không quét nhà trong đêm Giao Thừa',
        'Không cãi vã, nói lời xui xẻo',
        'Không làm vỡ bát đĩa',
        'Không tắt đèn trong đêm Giao Thừa',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 100,
    ),

    VanKhan(
      id: 'vk_006',
      tenBai: 'Văn khấn cúng Giỗ (Giỗ thường)',
      phanLoai: 'gia_tien',
      dipDung: ['Ngày giỗ của người đã khuất'],
      leVat: [
        'Mâm cỗ mặn (gà luộc, xôi, giò, canh, rau xào)',
        'Mâm cỗ chay (nếu gia đình theo Phật)',
        'Hoa tươi, mâm ngũ quả',
        'Trầu cau, rượu, nước',
        'Hương đèn (nến)',
        'Vàng mã, áo giấy (nếu có)',
        'Bát cơm úp, đôi đũa, chén nước trắng (cho người được giỗ)',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Đức Đương cảnh Thành hoàng chư vị Đại vương.
Con kính lạy ngài Đông Trù Tư Mệnh Táo Phủ Thần Quân.
Con kính lạy các ngài Thần linh, Thổ địa cai quản trong xứ này.
Con kính lạy chư gia tiên Cao Tằng Tổ Khảo, Cao Tằng Tổ Tỷ, Tổ Tiên nội ngoại họ...

Gia chủ (chúng) con là:..............................................
Ngụ tại:......................................................................

Hôm nay là ngày... tháng... năm... âm lịch, chính ngày húy nhật của:
............................. (ghi rõ tên, vai vế: cụ ông/cụ bà/cha/mẹ...)

Thiết nghĩ ngày giỗ chí thiêng, lòng con bồi hồi nhớ thương. Nay nhân ngày húy kỵ, gia chủ con thành tâm sắm sửa hương hoa, lễ vật, kim ngân, trà quả, đốt nén tâm hương dâng lên trước án.

Kính mời hương linh:......................................................
Húy kỵ năm:.................................................................
Mộ phần táng tại:..........................................................

Cùng các cụ Tổ Khảo, Tổ Tỷ, chư vị Hương linh gia tiên nội ngoại họ..., cúi xin thương xót con cháu, linh thiêng giáng về linh sàng, chứng giám lòng thành, thụ hưởng lễ vật.

Gia chủ con kính mời các cụ Tiền chủ, Hậu chủ, vong linh ngụ tại nhà này, đất này cùng về hâm hưởng.

Cúi xin các ngài, hương linh phù hộ độ trì cho con cháu mạnh khỏe, mọi sự bình an, gia đạo hưng long, vạn sự như ý.

Chúng con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần, vái 3 vái)''',
      huongDanDoc: 'Cúng vào buổi sáng hoặc trưa ngày giỗ (theo giờ hoàng đạo). Bày mâm cỗ ngay ngắn, hoa quả phía trước, gà/xôi ở giữa. Khi đọc đến tên người được giỗ, dừng lại 1 nhịp tôn kính.',
      kiengKy: [
        'Không cười đùa to khi cúng giỗ',
        'Không gắp đồ ăn từ mâm cúng trước khi hạ lễ',
        'Không bỏ bữa giỗ tổ tiên dù bận',
        'Không cúng đồ chua (chanh, dấm) vào mâm chính',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn; Tập văn cúng gia tiên - Nguyễn Văn Huyên',
      doPhoBien: 95,
    ),

    VanKhan(
      id: 'vk_007',
      tenBai: 'Văn khấn Rằm tháng Bảy (Vu Lan - cúng Gia Tiên)',
      phanLoai: 'gia_tien',
      dipDung: ['15 tháng 7 âm lịch (Vu Lan)'],
      leVat: [
        'Mâm cỗ chay (theo tinh thần Phật giáo)',
        'Hoa tươi (sen hồng, sen trắng)',
        'Mâm ngũ quả',
        'Hương, nến, đèn',
        'Trầu cau, nước, rượu',
        'Vàng mã, áo giấy cho gia tiên',
        'Bánh kẹo',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Tổ tiên nội ngoại và chư vị Hương linh.

Gia chủ chúng con là:......................................................
Ngụ tại:.............................................................................

Hôm nay là ngày Rằm tháng 7 năm... âm lịch, tiết Vu Lan báo hiếu, gặp tiết Trung Nguyên, chúng con cảm nghĩ thâm ân của Tổ tiên đã sinh thành dưỡng dục, công lao như trời biển, nay nhân tiết Vu Lan, gia chủ con thành tâm sửa biện hương hoa, lễ vật và các thứ cúng dâng bày lên trước án.

Chúng con thành tâm kính mời:
Các cụ Cao Tằng Tổ Khảo, Cao Tằng Tổ Tỷ, Bá Thúc Đệ Huynh, Cô Di Tỷ Muội và tất cả các Hương hồn trong nội tộc, ngoại tộc của họ.........

Cúi xin các vị thương xót cháu con, linh thiêng hiện về, chứng giám lòng thành, thụ hưởng lễ vật, phù hộ cho con cháu khỏe mạnh bình an, lộc tài vượng tiến, vạn sự tốt lành, gia đạo hưng long, hướng về chính giáo.

Gia chủ con lại kính mời các vị vong linh y thảo phụ mộc, phảng phất ở đất này, nhân lễ Vu Lan giáng lâm án tọa, chiêm ngưỡng tôn thần, hâm hưởng lễ vật.

Chúng con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Cúng vào ban ngày (trước 12h trưa Rằm tháng 7). Nên cúng chay để phù hợp tinh thần Vu Lan báo hiếu. Tâm trạng thành kính, biết ơn tổ tiên.',
      kiengKy: [
        'Không sát sinh trong ngày Vu Lan',
        'Không cãi vã, làm điều ác',
        'Tránh đi đêm trong tháng 7 cô hồn',
        'Không nhặt tiền lẻ rơi vãi ngoài đường (đồ cúng cô hồn)',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 90,
    ),

    // =========================================================
    // B. CÚNG TẠI ĐỀN - PHỦ - CHÙA
    // =========================================================

    VanKhan(
      id: 'vk_008',
      tenBai: 'Văn khấn Tam Bảo tại chùa',
      phanLoai: 'chua',
      dipDung: ['Đi chùa lễ Phật', 'Mùng 1, Rằm', 'Đại lễ Phật giáo'],
      leVat: [
        'Hương (3 nén)',
        'Hoa tươi (sen, cúc vàng)',
        'Quả (ngũ quả hoặc 1 đĩa quả tươi)',
        'Oản, bánh kẹo chay',
        'Nước sạch',
        'LƯU Ý: Lễ chay tuyệt đối, không mặn, không đồ sống',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Đệ tử con thành tâm kính lạy Mười phương chư Phật, chư vị Bồ Tát, chư Hiền Thánh Tăng, Hộ pháp Thiện thần, Thiên Long Bát Bộ.

Hôm nay là ngày... tháng... năm...

Gia chủ con là:............................................................
Ngụ tại:......................................................................

Thành tâm dâng lễ bạc cùng sớ trạng (nếu có) lên cửa Mười phương Thường trụ Tam Bảo.

Chúng con xin dốc lòng kính lễ:
- Đức Phật A Di Đà giáo chủ cõi Cực Lạc Tây phương.
- Đức Phật Thích Ca Mâu Ni giáo chủ cõi Ta Bà.
- Đức Phật Dược Sư Lưu Ly giáo chủ cõi Đông phương.
- Đức Thiên Thủ Thiên Nhãn, Tôn Sư Quán Thế Âm Bồ Tát.
- Kính lạy Đức Hộ Pháp thiện thần Chư Thiên Bồ Tát.

Kính xin chư vị rủ lòng từ bi, phù hộ độ trì cho con, nguyện được:
............................. (công danh, tài lộc, giải hạn, bình an, gia đạo...)

Nguyện xin chư vị, chấp kỳ lễ bạc, tâm thành (sớ trạng) chứng minh, chứng giám cho con được tai qua nạn khỏi, điều lành đem đến, điều dữ tiêu tan, phát lộc phát tài, gia trung mạnh khỏe, trên dưới thuận hòa an khang thịnh vượng.

Chúng con người phàm trần tục lầm lỗi còn nhiều. Cúi mong Phật, Thánh từ bi đại xá cho con (và gia đình) được tai qua nạn khỏi, mọi sự tốt lành, sở cầu như ý, sở nguyện tòng tâm.

Gia chủ chúng con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần, lễ 3 lễ)''',
      huongDanDoc: 'Khi vào chùa, đầu tiên lễ ban Tam Bảo (chính điện), sau đó mới đến ban Đức Ông, Đức Thánh Hiền. Lễ 3 lễ (lạy 3 lạy) khi xong. Đi chân trần hoặc đi tất khi vào chính điện.',
      kiengKy: [
        'Tuyệt đối lễ CHAY tại chùa - không đem đồ mặn',
        'Không đi giày dép vào chính điện',
        'Không mặc đồ ngắn, hở vai khi vào chùa',
        'Không nói to, chụp ảnh khi sư tăng đang tụng kinh',
        'Không sờ tay vào tượng Phật',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn; Giáo hội Phật giáo Việt Nam',
      doPhoBien: 95,
    ),

    VanKhan(
      id: 'vk_009',
      tenBai: 'Văn khấn Đức Ông tại chùa',
      phanLoai: 'chua',
      dipDung: ['Đi chùa lễ Đức Ông', 'Cầu công danh sự nghiệp'],
      leVat: [
        'Hương 3 nén',
        'Hoa tươi',
        'Quả, oản',
        'Tiền vàng (lễ mã - một số chùa cho phép)',
        'Trầu cau',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Kính lạy Đức Ông Tu Đạt Tôn Giả, Thập Bát Long Thần, Già Lam Chân Tể.

Hôm nay là ngày... tháng... năm...

Gia chủ con là:.................................................................
Ngụ tại:..............................................................................

Trước điện Đức Ông, thành tâm kính lễ, hiến dâng phẩm vật, kim ngân tịnh tài, chúng con tâu lên Ngài Tu Đạt Tôn Giả từ cảnh Trời cao soi xét.

Chúng con kính tâu lên Ngài Già Lam Chân Tể cai quản trong nội tự cùng các Thánh Chúng trong cảnh nhà Chùa.

Thiết nghĩ chúng con sinh nơi trần tục, nhiều sự lỗi lầm, hôm nay tỏ lòng thành kính, cúi xin Đức Ông thể đức hiếu sinh, rủ lòng tế độ che chở cho chúng con, ba tháng hè chín tháng đông, tiêu trừ bệnh tật tai ương, vui hưởng lộc tài may mắn, cầu gì cũng được, nguyện gì cũng thành.

Chúng con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Ban Đức Ông thường nằm bên phải chính điện. Đứng trang nghiêm, đọc văn khấn thầm hoặc nhỏ.',
      kiengKy: [
        'Không quá tham lễ - chỉ cần thành tâm',
        'Không cầu xin điều không chính đáng',
        'Không hứa hẹn lễ tạ nếu không thực hiện được',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 80,
    ),

    VanKhan(
      id: 'vk_010',
      tenBai: 'Văn khấn Mẫu Liễu Hạnh (Phủ Tây Hồ - Phủ Dầy)',
      phanLoai: 'tu_phu',
      dipDung: ['Mùng 1 - Rằm', 'Lễ vía Mẫu (3/3 âm lịch)', 'Lễ hội Phủ Dầy', 'Hành hương đầu xuân'],
      leVat: [
        'Hương, hoa tươi (sen hồng, hồng đỏ)',
        'Trầu cau têm cánh phượng',
        'Mâm quả (chú trọng quả ngon, đẹp)',
        'Oản đỏ (Mẫu Thượng Thiên màu đỏ)',
        'Bánh phu thê, bánh xu xê',
        'Rượu trắng, nước, chè thuốc',
        'Tiền vàng - vàng mã màu đỏ (theo Phủ Thượng Thiên)',
        'Hình nhân, ngựa mã (nếu có hầu đồng)',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy Đức Hiệu Thiên Chí Tôn Kim Quyết Ngọc Hoàng Huyền Cung Cao Thượng Đế.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn Thần.
Con kính lạy Cửu Trùng Thanh Vân Lục Cung Công Chúa.
Con kính lạy Đức Thiên tiên Quỳnh Hoa Liễu Hạnh Mã Hoàng Công chúa, sắc phong Chế Thắng Hòa Diệu Đại Vương, gia phong Tiên Hương Thánh Mẫu.
Con kính lạy Đức Đệ Nhị Đỉnh Thượng Cao Sơn Triều Mường Sơn Tinh Công Chúa Lê Mại Đại Vương.
Con kính lạy Đức Đệ Tam Thủy Phủ, Lân nữ Công chúa.
Con kính lạy Đức Đệ Tứ Khâm Sai Thánh Mẫu, Tứ vị Chầu Bà, Năm Tòa Quan Lớn, Mười Dinh các Quan, Mười Hai Tiên Cô, Mười Hai Thánh Cậu, Ngũ hổ Đại Tướng, Thanh Hoàng Bạch Xà Đại Tướng.

Hương tử (chúng) con là:.............................................
Ngụ tại:.........................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con đến Phủ... (Tây Hồ / Dầy / nơi khác) thành tâm kính lễ, xin Chúa phù hộ độ trì cho gia đình chúng con sức khỏe dồi dào, phúc thọ khang ninh, cầu tài đắc tài, cầu lộc đắc lộc, cầu bình an đắc bình an, vạn sự hanh thông, gặp nhiều may mắn.

Hương tử con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Lễ Mẫu lạy 4 lạy (4 phương Tứ Phủ). Khấn giọng to vừa, rõ ràng, thành kính. Nếu đi cùng đoàn, có thể nhờ thủ nhang đọc giúp. Sau khi khấn xong nên xin "lộc Mẫu" (giấy đỏ, oản đỏ).',
      kiengKy: [
        'Phụ nữ đang có thai/kinh nguyệt nên đứng ngoài, không vào điện chính',
        'Không mặc đồ đen, tím khi vào Phủ (kiêng - màu tang)',
        'Không khấn xin điều ác, hại người',
        'Không sờ tay vào tượng Mẫu',
        'Tránh ăn thịt chó, mèo, rắn trước khi vào Phủ',
      ],
      nguonThamKhao: 'Tín ngưỡng thờ Mẫu Tứ Phủ - Ngô Đức Thịnh; Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 92,
    ),

    VanKhan(
      id: 'vk_011',
      tenBai: 'Văn khấn Đức Thánh Trần (Đền Trần Nam Định - Kiếp Bạc)',
      phanLoai: 'den_phu',
      dipDung: ['Ngày 20/8 âm (giỗ Trần Hưng Đạo)', 'Lễ hội Khai Ấn (14-15/1 âm)', 'Cầu công danh, trấn yểm'],
      leVat: [
        'Hương 5 hoặc 9 nén (số dương)',
        'Hoa tươi (cúc vàng, hồng đỏ)',
        'Mâm quả',
        'Xôi gấc, gà luộc (lễ mặn được phép tại đền)',
        'Rượu trắng',
        'Trầu cau',
        'Vàng mã, sớ trạng',
        'Kiếm gỗ, ấn lệnh (đồ lễ đặc trưng)',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Tứ phủ Công đồng Trần Triều.
Con kính lạy Nguyên Từ Quốc Mẫu Thiên Thành Thái Trưởng Công.
Con kính lạy Đức Trần Triều hiển thánh Nhân vũ Hưng Đạo Đại Vương Đại Nguyên soái, Tổng quốc chính, Thái sư Hương phụ Thượng quốc công tiết chế, Lịch triều tấn tặng khai quốc an chính hồng đồ tá trị hiện linh trác vĩ, Minh đức trĩ nhân, Phong huân hiên liệt, Chí trung đại nghĩa, Dực bảo trung hưng, Thượng đẳng tôn thần, Ngọc bệ tiền.

Con kính lạy tứ vị Thánh tử đại vương, Nhị vị vương cô Hoàng Thánh.
Con kính lạy Đức ông Phạm điệu suý tôn thần, tả quan Nam Tào, Hữu quan Bắc Đẩu, Lục bộ thượng từ, chư vị bách quan.

Hương tử con là:..........................................................
Ngụ tại:.......................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử chúng con chấp kỳ lễ bái xin các vị phù hộ độ trì cho hương tử con cùng toàn gia quyến được luôn mạnh khỏe. Đầu năm chí giữa, nửa năm chí cuối được tai qua nạn khỏi, điều lành mang đến, điều dữ giải đi, cầu tài đắc tài, cầu lộc đắc lộc, cầu bình an đắc bình an, vạn sự hanh thông, gặp nhiều may mắn.

Hương tử con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Lễ Đức Thánh Trần lạy 3 hoặc 5 lạy. Đến Đền Trần dịp Khai Ấn (đêm 14 rạng 15/1 âm) cần đi sớm vì rất đông.',
      kiengKy: [
        'Không khấn xin việc trái pháp luật, hại người',
        'Không nói tục, cười đùa trước cửa đền',
        'Phụ nữ kinh nguyệt nên đứng ngoài',
        'Không xin "ấn" để mục đích trục lợi',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 90,
    ),

    VanKhan(
      id: 'vk_012',
      tenBai: 'Văn khấn Quan Hoàng Bảy (Đền Bảo Hà - Lào Cai)',
      phanLoai: 'tu_phu',
      dipDung: ['17/7 âm (giỗ Quan Hoàng Bảy)', 'Cầu tài lộc, công danh', 'Đầu xuân'],
      leVat: [
        'Hương, hoa (cúc vàng - màu Quan Hoàng)',
        'Mâm quả',
        'Oản vàng (Quan Hoàng Bảy thuộc Nhạc Phủ - màu xanh, nhưng oản thường vàng)',
        'Thuốc lá (Quan Hoàng nghiện thuốc)',
        'Trà sen, rượu trắng',
        'Trầu cau têm đẹp',
        'Vàng mã, ngựa giấy màu xanh',
        'Đặc biệt: bao thuốc lá ngon, trà ngon',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Đức Vua Cha Ngọc Hoàng Thượng Đế.
Con kính lạy Tam Tòa Thánh Mẫu, Tứ phủ Vạn linh.
Con kính lạy Quan Lớn Đệ Nhất, Quan Lớn Đệ Nhị, Quan Lớn Đệ Tam, Quan Lớn Đệ Tứ, Quan Lớn Đệ Ngũ.
Con kính lạy Tứ phủ Chầu Bà, Tứ phủ Ông Hoàng.
Đặc biệt con kính lạy Đức Ông Hoàng Bảy Bảo Hà hiển thánh.

Hương tử con là:.............................................................
Ngụ tại:..........................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con đến Đền Bảo Hà (hoặc nơi thờ vọng) thành tâm kính lễ, sửa biện hương đăng hoa quả, dâng lên trước án.

Cúi xin Đức Ông Hoàng Bảy Bảo Hà giáng đàn chứng giám, ban tài tiếp lộc, phù hộ độ trì cho hương tử con cùng toàn gia quyến: công danh thăng tiến, sự nghiệp hanh thông, buôn bán phát đạt, kinh doanh thuận lợi, gia đạo bình an, sức khỏe dồi dào, vạn sự cát tường như ý.

Hương tử con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Lễ Quan Hoàng Bảy lạy 3 lạy. Nhớ dâng thuốc lá, trà ngon - đó là "lộc" Quan thích. Khấn xong xin lộc bằng cách rút thẻ hoặc xin nước đền.',
      kiengKy: [
        'Không khấn xin trúng số, cờ bạc',
        'Không hứa lễ tạ rồi không thực hiện',
        'Không vào đền khi đang say rượu',
        'Tránh mặc đồ trắng (kiêng - màu tang)',
      ],
      nguonThamKhao: 'Tín ngưỡng thờ Mẫu Tứ Phủ - Ngô Đức Thịnh; Khảo sát thực địa Đền Bảo Hà',
      doPhoBien: 88,
    ),

    VanKhan(
      id: 'vk_013',
      tenBai: 'Văn khấn Bà Chúa Kho (Bắc Ninh)',
      phanLoai: 'den_phu',
      dipDung: ['Đầu năm (vay vốn)', 'Cuối năm (trả lễ)', '14/1 âm (lễ chính)'],
      leVat: [
        'Hương, hoa tươi',
        'Mâm ngũ quả đầy đặn',
        'Xôi gấc, gà luộc nguyên con',
        'Rượu, trà',
        'Trầu cau',
        'Tiền vàng - vàng mã nhiều (vì là "vay vốn")',
        'Sớ trình bày rõ số tiền/lộc xin vay',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Đức Vua Cha Ngọc Hoàng Thượng Đế.
Con kính lạy Tam Tòa Thánh Mẫu, Tứ phủ Công đồng.
Con kính lạy Đức Bà Chúa Kho hiển thánh linh thiêng.

Hương tử con là:.................................................................
Ngụ tại:..............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con đến cửa Đền Bà Chúa Kho, thành tâm kính lễ, dâng hương hoa, lễ vật, kim ngân tài bảo, cúi xin Đức Bà thương xót.

(Nếu vay vốn đầu năm) Hương tử con nay đầu năm khởi sự kinh doanh / buôn bán / làm ăn, xin Đức Bà từ bi mở kho ban lộc, cho hương tử con vay số tiền là ... (ghi rõ số tiền tâm linh) để làm ăn buôn bán. Nguyện đến cuối năm, hương tử con sẽ về dâng lễ tạ ơn, hoàn lại đầy đủ.

(Nếu trả lễ cuối năm) Trong năm qua, nhờ ơn Đức Bà phù hộ, hương tử con làm ăn được... (kết quả). Nay cuối năm, hương tử con xin về dâng lễ tạ ơn, hoàn trả số "vốn" đã vay, kính dâng lễ bạc tâm thành.

Cúi xin Đức Bà tiếp tục phù hộ độ trì cho hương tử con cùng gia quyến: tài lộc dồi dào, buôn bán phát đạt, gia đạo bình an, vạn sự cát tường.

Hương tử con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Đặc trưng tín ngưỡng "vay" Bà Chúa Kho - phải nhớ trả lễ cuối năm. KHÔNG vay mà không trả. Đầu năm vay, cuối năm trả là tốt nhất.',
      kiengKy: [
        'TUYỆT ĐỐI phải trả lễ nếu đã "vay" - không được quên',
        'Không vay cho mục đích bất chính',
        'Không nói số tiền vay quá lớn so với khả năng',
        'Không đi vay khi tâm không thành',
      ],
      nguonThamKhao: 'Khảo sát Đền Bà Chúa Kho - Bắc Ninh; Văn khấn cổ truyền Việt Nam',
      doPhoBien: 85,
    ),

    VanKhan(
      id: 'vk_014',
      tenBai: 'Văn khấn Cầu Duyên (Chùa Hà - Hà Nội)',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Người độc thân muốn cầu duyên', 'Mùng 1 - Rằm', 'Ngày vía Quan Âm (19/2, 19/6, 19/9)'],
      leVat: [
        '5 loại hoa (kỳ vọng 5 loại - "ngũ phúc")',
        'Bánh phu thê (biểu tượng đôi lứa)',
        'Trầu cau têm cánh phượng (1 cặp)',
        'Sớ cầu duyên',
        'Tiền vàng',
        'Hương, đèn nến',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy Đức Ngọc Hoàng Thượng Đế.
Con kính lạy Đức Cửu Trùng Thanh Vân Lục Cung Công Chúa.
Con kính lạy Đức Thiên Tiên Quỳnh Hoa Mẫu Liễu Hạnh.
Con kính lạy Đức Đệ Nhị Bà Chúa Sơn Lâm Mẫu Thượng Ngàn.
Con kính lạy Đức Đệ Tam Mẫu Thoải.
Con kính lạy Quan Thế Âm Bồ Tát từ bi cứu khổ.

Con tên là:.....................................................................
Sinh ngày... tháng... năm... (âm lịch)
Ngụ tại:..........................................................................

Hôm nay ngày... tháng... năm... âm lịch.

Con đến cửa chùa (Chùa Hà / nơi khác) thành tâm kính lễ, cúi xin Mẫu Liễu Hạnh, Mẫu Thượng Ngàn, Mẫu Thoải, Đức Quan Thế Âm Bồ Tát từ bi xót thương.

Con người trần tục, tuổi đã... mà duyên phận vẫn chưa thành. Con tuổi... (ghi tuổi), nay xin Mẫu, xin Đức Quan Âm Bồ Tát ban cho con một mối nhân duyên tốt lành, người bạn đời:
- Có tâm hồn lương thiện
- Hiếu thuận với cha mẹ
- Yêu thương con thật lòng
- Sức khỏe tốt, công việc ổn định
- Tâm đầu ý hợp, đồng cam cộng khổ

Con xin được sớm gặp người có duyên, kết tóc se tơ, nên vợ nên chồng, xây dựng gia đình hạnh phúc, sinh con đẻ cái khỏe mạnh, hiếu thảo.

Con xin hứa khi nguyện thành sẽ về tạ lễ, làm việc thiện, ăn ở hiền lương, không phụ ơn các Mẫu, các Phật.

Con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Khi cầu duyên tại Chùa Hà: Lễ ba ban (Tam Bảo - Đức Ông - Mẫu). Khấn ở ban Mẫu là quan trọng nhất. Sau khi khấn xin "lộc duyên" bằng cách xin chỉ đỏ. Trở về sống tốt, làm việc thiện để xứng đáng với duyên đến.',
      kiengKy: [
        'Không cầu duyên với người đã có gia đình',
        'Không xin "diệt tình địch" hay điều ác',
        'Không đi cầu duyên khi tâm còn yêu hận người cũ',
        'Sau khi khấn, nên giữ tâm thanh tịnh, sống lương thiện',
      ],
      nguonThamKhao: 'Khảo sát Chùa Hà - Hà Nội; Văn khấn dân gian',
      doPhoBien: 95,
    ),

    VanKhan(
      id: 'vk_015',
      tenBai: 'Văn khấn Tạ Mộ cuối năm (Chạp mộ)',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Tháng Chạp âm lịch (thường 20-30/12 âm)', 'Trước khi đón năm mới'],
      leVat: [
        'Hương, hoa cúc vàng',
        'Mâm quả',
        'Xôi, gà luộc (hoặc mâm chay)',
        'Rượu trắng, nước',
        'Trầu cau',
        'Tiền vàng, áo giấy cho người đã khuất',
        'Bộ "đồ tế" (cuốc, xẻng, cuốc nhỏ) để dọn mộ trước khi cúng',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy ngài Địa tạng Vương Bồ Tát.
Con kính lạy ngài Kim Niên Đương cai Thái Tuế Chí đức Tôn thần.
Con kính lạy ngài Bản cảnh Thành Hoàng Chư vị Đại Vương.
Con kính lạy ngài Bản xứ Thần linh Thổ địa Tôn thần.
Con kính lạy các ngài Ngũ phương, Ngũ thổ Long mạch Tôn thần, các ngài Tiền Chu Tước, Hậu Huyền Vũ, Tả Thanh Long, Hữu Bạch Hổ cùng liệt vị Tôn Thần cai quản trong xứ này.

Con kính lạy hương linh:..........................................
(Vai vế: ông nội/bà ngoại/cha/mẹ...)
Mộ phần táng tại:.....................................................

Hôm nay là ngày... tháng Chạp năm... âm lịch.

Gia chủ con là:..........................................................
Ngụ tại:......................................................................

Nhân tiết cuối năm, gia chủ chúng con sắm sửa lễ vật, hương hoa kính dâng các vị Thần linh cai quản nơi này. Trước án kính lễ, cúi xin các vị thương xót cho phép chúng con sửa sang phần mộ, dâng hương cúng tế.

Chúng con kính mời hương linh của:............... cùng các bậc tổ tiên đã khuất nội ngoại họ... linh thiêng hiện về, chứng giám lòng thành.

Sau khi dọn dẹp, sửa sang phần mộ, gia chủ chúng con xin thắp nén tâm hương, kính cẩn dâng lên các cụ. Cầu mong các cụ phù hộ độ trì cho con cháu năm mới được mạnh khỏe, bình an, vạn sự tốt lành, gia đạo hưng long.

Chúng con lễ bạc tâm thành, cúi xin chứng giám phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Đến mộ trước, dọn cỏ - sửa sang phần mộ TRƯỚC khi đặt lễ. Cúng Thần linh - Thổ địa nơi nghĩa trang TRƯỚC, sau đó mới cúng riêng từng mộ gia tiên. Đốt vàng mã sau khi cúng xong.',
      kiengKy: [
        'Không dẫm lên mộ người khác',
        'Không cười đùa nơi nghĩa trang',
        'Không đi tạ mộ khi đang ốm, có thai',
        'Tránh tạ mộ vào buổi tối',
        'Không quên cúng Thần linh - Thổ địa trước',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn; Đất lề quê thói - Nhất Thanh',
      doPhoBien: 90,
    ),

    VanKhan(
      id: 'vk_016',
      tenBai: 'Văn khấn Nhập Trạch (về nhà mới)',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Khi chuyển về nhà mới', 'Sau khi xây nhà xong'],
      leVat: [
        'Mâm cỗ mặn: gà luộc (gà trống), xôi gấc, heo quay (nếu có)',
        'Hoa tươi (hoa cúc vàng, hoa hồng đỏ)',
        'Mâm ngũ quả',
        'Trầu cau, rượu, trà, nước',
        'Hương, nến đỏ',
        'Vàng mã, tiền lễ',
        'Bộ tam sên (trứng, tôm, thịt heo)',
        'Bếp than (mang theo lửa từ nhà cũ - phong tục)',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy Quan Đương niên.
Con kính lạy các Tôn thần bản xứ.

Gia chủ (chúng) con là:............................................
Ngụ tại:.......................................................................

Hôm nay là ngày... tháng... năm... (chọn ngày tốt - hoàng đạo).

Gia chủ con thành tâm sửa biện hương hoa lễ vật và các thứ cúng dâng, bày trước án. Vì gia chủ con khởi tạo... (nhà mới / chuyển về nhà mới) cất nóc / chuyển nhà tại địa chỉ:......................

Ngôi dương cơ trú trạch để làm nơi cư ngụ cho gia đình con cháu. Nay chọn được ngày lành tháng tốt, kính cáo chư vị linh thần, cúi mong soi xét và cho phép được nhập trạch.

Gia chủ con lại xin kính mời các vong linh, Tiền chủ - Hậu chủ ở trong nhà này, đất này xin cùng về đây chiêm ngưỡng tôn thần, thụ hưởng lễ vật, phù trì cho gia chủ con lộc tài vượng tiến, gia đạo hưng long, cháu con được bình an mạnh khỏe.

Chúng con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Chọn ngày giờ hoàng đạo, hợp tuổi gia chủ. Người đứng đầu gia đình bưng bát hương vào trước, vợ con theo sau (mỗi người cầm 1 vật phẩm). Bật đèn sáng tất cả các phòng trước khi cúng. Sau khi cúng xong, nấu nước sôi đầu tiên (khai bếp).',
      kiengKy: [
        'Không nhập trạch vào tháng 7 âm lịch (cô hồn)',
        'Không nhập trạch vào ngày Tam Nương (3,7,13,18,22,27 âm)',
        'Phụ nữ có thai không nên là người bưng bát hương vào trước',
        'Không để nhà tối khi nhập trạch (bật hết đèn)',
        'Không cãi vã trong ngày nhập trạch',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 88,
    ),
  ];

  /// Lọc văn khấn theo phân loại
  static List<VanKhan> filterByCategory(String phanLoai) {
    return all.where((vk) => vk.phanLoai == phanLoai).toList();
  }

  /// Tìm kiếm văn khấn theo từ khóa
  static List<VanKhan> search(String keyword) {
    final k = keyword.toLowerCase().trim();
    if (k.isEmpty) return all;
    return all.where((vk) {
      return vk.tenBai.toLowerCase().contains(k) ||
          vk.noiDung.toLowerCase().contains(k) ||
          vk.dipDung.any((d) => d.toLowerCase().contains(k));
    }).toList();
  }

  /// Lấy văn khấn nổi bật (do_pho_bien >= 90)
  static List<VanKhan> getFeatured() {
    return all.where((vk) => vk.doPhoBien >= 90).toList()
      ..sort((a, b) => b.doPhoBien.compareTo(a.doPhoBien));
  }

  /// Đếm số bài theo phân loại
  static Map<String, int> countByCategory() {
    final result = <String, int>{};
    for (final vk in all) {
      result[vk.phanLoai] = (result[vk.phanLoai] ?? 0) + 1;
    }
    return result;
  }

  /// Tổng số bài
  static int get totalCount => all.length;
}
