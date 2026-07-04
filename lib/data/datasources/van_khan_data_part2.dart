import '../models/van_khan.dart';

/// PHẦN 2 - Mở rộng thư viện văn khấn miền Bắc (bài 17-40)
/// Bổ sung các bài cúng tại gia, đền phủ Tứ Phủ
class VanKhanDataPart2 {
  static const List<VanKhan> all = [
    // =========================================================
    // CÚNG TẠI GIA - Mở rộng
    // =========================================================

    VanKhan(
      id: 'vk_017',
      tenBai: 'Văn khấn Giao Thừa trong nhà',
      phanLoai: 'gia_tien',
      dipDung: ['Đêm 30 Tết - sau khi cúng ngoài trời'],
      leVat: ['Mâm cỗ Tết (gà luộc, xôi, bánh chưng)', 'Hoa tươi', 'Mâm ngũ quả', 'Trầu cau, rượu', 'Hương đèn'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Hoàng Thiên, Hậu Thổ, Long Mạch, Táo Quân, chư vị Tôn thần.
Con kính lạy các cụ Tổ Khảo, Tổ Tỷ, nội ngoại Tiên linh.

Nay phút Giao thừa năm cũ.................. (Tên năm cũ - VD: Quý Mão) sang năm mới.................. (Tên năm mới - VD: Giáp Thìn).

Chúng con là:.................................................................
Ngụ tại:.......................................................................

Phút Giao thừa vừa điểm, nay theo vận luật, tống cựu nghênh tân, giờ Tý đầu xuân, đón mừng Nguyên đán, chúng con thành tâm, kính sửa hương hoa phẩm vật, nghi lễ cung trần, dâng lên trước án, cúng dâng Phật Thánh, dâng hiến Tôn Thần, tiến cúng Tổ tiên, đốt nén tâm hương, dốc lòng bái thỉnh.

Chúng con kính mời: Các cụ Cao Tằng Tổ Khảo, Cao Tằng Tổ Tỷ, Bá Thúc Huynh Đệ, Cô Di Tỷ Muội, nội ngoại tộc chư vị Hương linh, cúi xin giáng về linh sàng, thụ hưởng lễ vật.

Gia chủ lại kính mời các vị vong linh, tiền chủ, hậu chủ ở trong nhà này, đất này cùng về hâm hưởng, xin ban cho chúng con sức khỏe dồi dào, an khang thịnh vượng, vạn sự tốt lành.

Năm mới khai Xuân:
- Cầu cho gia đạo bình an
- Già trẻ vui vầy, trên dưới thuận hòa
- Tài lộc dồi dào, vạn sự như ý

Chúng con lễ bạc tâm thành, trước án kính lễ, cúi xin chứng giám phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần, vái 3 vái)''',
      huongDanDoc: 'Cúng ngay sau khi cúng Giao Thừa ngoài trời. Bàn thờ gia tiên phải sáng đèn, có hương suốt đêm.',
      kiengKy: ['Không quét nhà', 'Không cãi vã', 'Không nói lời xui'],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 95,
    ),

    VanKhan(
      id: 'vk_018',
      tenBai: 'Văn khấn Mùng 1 Tết Nguyên Đán',
      phanLoai: 'gia_tien',
      dipDung: ['Sáng mùng 1 Tết'],
      leVat: ['Bánh chưng, xôi gấc', 'Mâm ngũ quả', 'Mứt Tết, kẹo', 'Hoa tươi (đào, mai)', 'Hương đèn, trà rượu'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Đức Đương Lai Hạ Sinh Di Lặc Tôn Phật.
Con kính lạy các cụ Tổ Khảo, Tổ Tỷ, Bá Thúc Huynh Đệ, đường thượng Tiên linh và các hương hồn nội tộc, ngoại tộc họ...

Gia chủ con là:..............................................................
Ngụ tại:.......................................................................

Nay theo tuế luật, âm dương vận hành, tới tuần Nguyên đán. Mùng một đầu xuân, mưa móc thấm nhuần, đón mừng năm mới. Con cháu tưởng niệm ân đức của Tổ tiên như trời cao biển rộng, khôn đem tấc cỏ báo đáp ba xuân.

Do đó, chúng con cùng toàn thể con cháu trong nhà sửa biện hương hoa, oản quả, lễ nghi cung trần trước án. Kính mời các cụ Cao Tằng Tổ Khảo, Cao Tằng Tổ Tỷ, Bá Thúc Đệ Huynh, Cô Di Tỷ Muội, nam nữ Tử Tôn nội ngoại, cúi xin các vị thương xót con cháu, linh thiêng giáng về linh sàng, phù hộ độ trì cho con cháu năm mới an khang, mọi bề thuận lợi, sự nghiệp hanh thông, bốn mùa không hạn ách nào xâm hại, tám tiết có điềm lành tiếp ứng.

Gia chủ lại mời các vị vong linh, tiền chủ, hậu chủ ở trong đất này cùng về hâm hưởng. Cúi xin phù hộ độ trì.

Chúng con lễ bạc tâm thành, cúi xin chứng giám.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Cúng sáng mùng 1 Tết, trước khi đi chúc Tết. Mặc đồ mới, trang trọng. Vái 3 vái sau khi đọc.',
      kiengKy: ['Không tranh cãi, nói lời tiêu cực', 'Không vay mượn', 'Không quét nhà mùng 1'],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 98,
    ),

    VanKhan(
      id: 'vk_019',
      tenBai: 'Văn khấn Hóa Vàng (Mùng 3 hoặc Mùng 7 Tết)',
      phanLoai: 'gia_tien',
      dipDung: ['Mùng 3 - mùng 7 Tết (tiễn ông bà về cõi)'],
      leVat: ['Mâm cỗ tiễn ông bà', 'Vàng mã, áo giấy', 'Tiền vàng', 'Trầu cau, rượu, nước'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Hoàng Thiên Hậu Thổ, Long Mạch, Táo Quân, chư vị Tôn thần.
Con kính lạy Hoàng Thiên, Hậu Thổ chư vị Tôn Thần.
Con kính lạy ngài Đương niên Hành khiển, ngài Bản cảnh Thành Hoàng, các ngài Thổ địa, Táo quân, Long mạch Tôn thần.
Con kính lạy các cụ Tổ Khảo, Tổ Tỷ, nội ngoại Tiên linh.

Hôm nay là ngày mùng... tháng Giêng năm... âm lịch.

Gia chủ chúng con là:.....................................................
Ngụ tại:............................................................................

Thành tâm sửa biện hương hoa phẩm vật, phù tửu lễ nghi, cung bày trước án. Kính cẩn thưa trình: Tiệc xuân đã mãn, Nguyên đán đã qua, nay xin thiêu hóa kim ngân, lễ tạ Tôn thần, rước tiễn âm linh trở về âm cảnh.

Kính xin lưu phúc, lưu ân, phù hộ độ trì dương cơ âm trạch, mọi chỗ tốt lành, con cháu được bách sự như ý, vạn sự bình an, tài lộc song toàn, gia đạo hưng vượng.

Lòng thành kính cẩn, lễ bạc tiến dâng, lượng cả xét soi, cúi xin chứng giám.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Sau khi cúng, đốt vàng mã (hóa vàng) ngoài sân, vẩy rượu lên đống tro - tiễn ông bà về cõi. Tết coi như kết thúc tại nhà.',
      kiengKy: ['Không hóa vàng trong nhà', 'Không để trẻ con nghịch lửa khi hóa vàng', 'Hóa vàng xong không quên dập tắt hết lửa'],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 88,
    ),

    VanKhan(
      id: 'vk_020',
      tenBai: 'Văn khấn Rằm tháng Giêng (Tết Nguyên Tiêu)',
      phanLoai: 'gia_tien',
      dipDung: ['15 tháng Giêng âm lịch (Thượng Nguyên)'],
      leVat: ['Hương, hoa', 'Mâm ngũ quả', 'Bánh trôi (đặc trưng Nguyên Tiêu)', 'Xôi, chè', 'Trầu cau, rượu'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy ngài Bản cảnh Thành Hoàng, ngài Bản xứ Thổ địa, ngài Bản gia Táo quân cùng chư vị Tôn thần.
Con kính lạy Cao Tằng Tổ khảo, Cao Tằng Tổ tỷ, Thúc bá đệ huynh, cô di tỷ muội họ nội họ ngoại.

Gia chủ con là:.................................................................
Ngụ tại:............................................................................

Hôm nay là ngày Rằm tháng Giêng năm... (Tết Nguyên Tiêu), gặp tiết Thượng Nguyên, gia chủ con lòng thành, sửa sang hương đăng, sắm sanh lễ vật, dâng lên trước án.

Chúng con kính mời ngài Bản cảnh Thành hoàng chư vị Đại Vương, ngài Bản xứ Thần linh Thổ địa, ngài Bản gia Táo quân, Ngũ phương, Long mạch, Tài thần. Cúi xin các ngài linh thiêng nghe thấu lời mời, giáng lâm trước án, chứng giám lòng thành, thụ hưởng lễ vật.

Chúng con kính mời các cụ Tổ Khảo, Tổ Tỷ, chư vị Hương linh gia tiên nội ngoại họ..., nghe lời khẩn cầu, kính mời của con cháu, giáng về chứng giám tâm thành, thụ hưởng lễ vật.

Gia chủ con lại kính mời ông bà tiền chủ, hậu chủ tại gia về hưởng lễ vật, chứng giám lòng thành, phù hộ độ trì cho gia chung chúng con được vạn sự tốt lành. Bốn mùa không hạn ách, tám tiết hưởng an bình.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Câu nói cổ "Cúng cả năm không bằng Rằm tháng Giêng" - đây là Rằm quan trọng nhất. Nên đi chùa lễ Phật trước, sau đó về cúng gia tiên.',
      kiengKy: ['Không bỏ qua Rằm tháng Giêng', 'Nên cúng chay tại chùa'],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 92,
    ),

    VanKhan(
      id: 'vk_021',
      tenBai: 'Văn khấn Tết Hàn Thực (3/3 âm lịch)',
      phanLoai: 'gia_tien',
      dipDung: ['Mùng 3 tháng 3 âm lịch (Tết Hàn Thực)'],
      leVat: ['Bánh trôi - bánh chay (đặc trưng)', 'Hương, hoa', 'Mâm ngũ quả', 'Trầu cau, nước, rượu'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy ngài Bản cảnh Thành hoàng, ngài Bản xứ Thổ địa, ngài Bản gia Táo quân cùng chư vị Tôn thần.
Con kính lạy Cao Tằng Tổ khảo, Cao Tằng Tổ tỷ, Bá Thúc Đệ Huynh, Cô Di Tỷ Muội họ nội họ ngoại.

Gia chủ con là:....................................................................
Ngụ tại:..............................................................................

Hôm nay là ngày mùng 3 tháng 3 năm... âm lịch, gặp tiết Hàn Thực, gia chủ chúng con thành tâm sắm lễ, gồm hoa, đăng, trà quả, kim ngân, bánh trôi, bánh chay, kính dâng trước án.

Chúng con kính mời ngài Bản cảnh Thành hoàng chư vị Đại Vương, ngài Bản xứ Thần linh Thổ địa, ngài Bản gia Táo quân, Ngũ phương, Long mạch, Tài thần giáng lâm trước án, chứng giám lòng thành thụ hưởng lễ vật.

Chúng con kính mời các cụ Tổ tiên nội ngoại họ... cúi xin thương xót con cháu, giáng về chứng giám lòng thành.

Cúi mong các vị phù hộ độ trì cho toàn gia chúng con luôn mạnh khỏe, bình an, vạn sự cát tường.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Tết Hàn Thực có nguồn gốc Trung Quốc nhưng người Việt biến thành Tết bánh trôi - bánh chay. Nặn bánh từ sáng, cúng vào trưa.',
      kiengKy: ['Không ăn đồ nóng trong ngày này (theo nghĩa cổ)', 'Không quên cúng tổ tiên'],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 75,
    ),

    VanKhan(
      id: 'vk_022',
      tenBai: 'Văn khấn Tết Đoan Ngọ (5/5 âm lịch)',
      phanLoai: 'gia_tien',
      dipDung: ['Mùng 5 tháng 5 âm lịch (Tết diệt sâu bọ)'],
      leVat: ['Bánh tro (bánh ú lá tre)', 'Cơm rượu nếp', 'Mâm quả mùa hè: vải, mận, đào', 'Hương, hoa, trầu cau'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy ngài Bản cảnh Thành hoàng, ngài Bản xứ Thổ địa, ngài Bản gia Táo quân cùng chư vị Tôn thần.
Con kính lạy Tổ tiên, Hiển khảo, Hiển tỷ, chư vị Hương linh.

Gia chủ con là:.................................................................
Ngụ tại:............................................................................

Hôm nay là ngày mùng 5 tháng 5 năm... âm lịch, tiết Đoan Dương (Đoan Ngọ).

Gia chủ con thành tâm sửa biện hương hoa, lễ vật, kim ngân, trà quả đốt nén tâm hương, dâng lên trước án. Cúi mời chư vị Tôn thần, gia tiên giáng về chứng giám.

Chúng con kính mời các vị Bản cảnh Thành hoàng chư vị Đại vương, ngài Bản xứ Thần linh Thổ địa, ngài Bản gia Táo quân, Ngũ phương, Long mạch, Tài thần. Cúi xin các ngài giáng lâm trước án thụ hưởng lễ vật.

Chúng con kính mời các cụ Tổ tiên nội ngoại họ..., thương xót con cháu giáng về chứng giám tấm lòng.

Cúi xin các ngài phù hộ độ trì cho gia đạo bình an, mọi sự hanh thông, sâu bọ tiêu trừ, mùa màng tốt tươi, vạn sự cát tường.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Cúng vào giờ Ngọ (11h-13h). Sau khi cúng xong, cả nhà ăn cơm rượu nếp và quả vải để "diệt sâu bọ".',
      kiengKy: ['Không tắm trước khi cúng', 'Không quên ăn cơm rượu nếp sáng sớm'],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 80,
    ),

    VanKhan(
      id: 'vk_023',
      tenBai: 'Văn khấn cúng cô hồn (Rằm tháng 7 ngoài trời)',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Chiều tối Rằm tháng 7', 'Mùng 2, 16 hàng tháng (kinh doanh)'],
      leVat: ['Cháo trắng (12 chén nhỏ)', 'Gạo muối', 'Bỏng ngô, khoai luộc, ngô luộc', 'Bánh kẹo, tiền lẻ', 'Nước, hương, đèn nến', 'Quần áo giấy'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Kính lạy Đức Phật Di Lặc, Đại Hạnh Phổ Hiền Bồ Tát, Đại Bi Quan Thế Âm Bồ Tát.
Kính lạy Mười Phương Tam Bảo, Hộ Pháp Long Thiên.
Kính lạy Đức Địa Tạng Vương Bồ Tát, Đức Mục Kiền Liên Bồ Tát.

Hôm nay là ngày Rằm tháng 7 năm... âm lịch (hoặc ngày... tháng...).

Gia chủ con là:................................................................
Ngụ tại:..........................................................................

Thành tâm kính dâng lễ bạc, hương hoa phẩm vật cho:
- Các vong linh không nơi nương tựa
- Các cô hồn lang thang đói khát
- Các thai nhi không nơi an nghỉ
- Các vong hồn oan ức chưa siêu thoát
- Các âm linh y thảo phụ mộc phảng phất nơi đây

Cúi xin các vị thương xót, vui lòng đến hâm hưởng lễ vật, đừng làm hại gia đạo chúng con.

Nguyện cầu hồng ân Tam Bảo gia hộ cho các vong hồn:
- Sớm vãng sinh tịnh độ
- Lìa khổ được vui, sớm siêu thăng
- Oan trái tiêu trừ

Gia chủ con xin chân thành cúng dường, hồi hướng công đức cho các vong linh được an lành.

Nam mô A Di Đà Phật! (3 lần)
Nam mô Tiêu Diện Đại Sĩ! (3 lần)''',
      huongDanDoc: 'Cúng ngoài trời, trước cửa nhà, KHÔNG cúng trong nhà. Bày lễ thấp sát đất. Cúng xong rải gạo muối ra đường, không cất đồ vào nhà.',
      kiengKy: [
        'KHÔNG cúng cô hồn trong nhà',
        'KHÔNG nhặt đồ cô hồn vào nhà',
        'KHÔNG đứng gần khi đốt vàng (vong hồn quanh quẩn)',
        'Trẻ con không nên ở quanh chỗ cúng',
        'Cúng xong rời đi ngay, không nán lại',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn; Tập tục dân gian',
      doPhoBien: 85,
    ),

    // =========================================================
    // CÚNG TẠI ĐỀN PHỦ - TỨ PHỦ MỞ RỘNG
    // =========================================================

    VanKhan(
      id: 'vk_024',
      tenBai: 'Văn khấn Quan Thế Âm Bồ Tát',
      phanLoai: 'chua',
      dipDung: ['Ngày vía Quan Âm: 19/2, 19/6, 19/9 âm', 'Mùng 1 - Rằm', 'Cầu an, cầu tự'],
      leVat: ['Hương, hoa sen', 'Quả ngọt', 'Oản trắng', 'Nước trà (Mẹ Quan Âm không nhận lễ mặn)'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Nam mô Đại từ Đại bi Linh cảm Quán Thế Âm Bồ Tát! (3 lần)

Con kính lạy Đức Viên Thông Giáo chủ thuỳ từ chứng giám.
Hôm nay là ngày... tháng... năm... âm lịch.

Gia chủ con là:...............................................................
Ngụ tại:........................................................................

Thành tâm đến cửa Phật, kính lễ Mười Phương Tam Bảo, đặc biệt kính lễ Đức Đại Từ Đại Bi Quan Thế Âm Bồ Tát.

Đệ tử con từ vô thủy kiếp đến nay, vì lòng tham lam, sân hận, si mê mà tạo nghiệp xấu. Hôm nay thành tâm sám hối, cầu mong Đức Quan Âm Bồ Tát rủ lòng từ bi chứng giám.

Cúi xin Đức Quan Âm Bồ Tát:
- Cứu khổ cứu nạn, tai qua nạn khỏi
- Gia đạo bình an, sức khỏe dồi dào
- Bồ đề tâm phát, trí tuệ khai mở
- Tâm tịnh trí sáng, tránh xa nghiệp ác
- Hướng về chính giáo, tu tâm tích đức

(Nếu cầu tự) Đệ tử con xin Đức Quan Âm Bồ Tát từ bi ban cho con một mụn con (trai/gái) khỏe mạnh, ngoan hiền, đem lại niềm vui cho gia đình. Con xin nguyện sống lương thiện, dạy con nên người.

Đệ tử con lễ bạc tâm thành, cúi xin Đức Bồ Tát chứng giám.

Nam mô Đại từ Đại bi Cứu khổ Cứu nạn Quan Thế Âm Bồ Tát! (3 lần, lễ 3 lễ)''',
      huongDanDoc: 'Quan Âm là Mẹ hiền - khấn giọng nhỏ, tâm thành. Niệm "Nam mô Đại từ Đại bi Quan Thế Âm Bồ Tát" càng nhiều càng tốt. Sau khi khấn, có thể tụng Chú Đại Bi.',
      kiengKy: [
        'TUYỆT ĐỐI cúng chay - không đem đồ mặn',
        'Không cầu xin điều ác',
        'Không sát sinh',
        'Tránh nói lời thô tục',
      ],
      nguonThamKhao: 'Kinh Phổ Môn; Giáo hội Phật giáo Việt Nam',
      doPhoBien: 93,
    ),

    VanKhan(
      id: 'vk_025',
      tenBai: 'Văn khấn Đức Thánh Hiền',
      phanLoai: 'chua',
      dipDung: ['Đi lễ chùa', 'Cầu học hành, thi cử, công danh'],
      leVat: ['Hương, hoa', 'Quả, oản', 'Trầu cau (lễ chay)', 'Bút giấy (cầu thi cử)'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con cúi lạy Đức Thánh Hiền, Đại Thánh Khải Giáo A Nan Đà Tôn Giả.

Hôm nay là ngày... tháng... năm...

Gia chủ con là:..................................................................
Ngụ tại:..............................................................................

Chúng con thành tâm tiến dâng lễ bạc, oản quả, hương hoa. Cầu mong Tam Bảo chứng minh, Đức Thánh Hiền chứng giám, rủ lòng thương xót phù hộ cho con được mọi sự tốt lành.

Sức khoẻ dồi dào, an khang thịnh vượng. Lộc tài vượng tiến, vạn sự hanh thông.

(Nếu cầu thi cử, học hành) Cầu cho con/cháu con tên là... tuổi... sắp dự kỳ thi... được học hành thông minh, sáng dạ, bình tâm vững chí, đạt kết quả như ý nguyện, công danh thành đạt.

Chúng con sa môn phàm phu nhiều bề thiếu sót. Cầu mong Đức Thánh Hiền thương xót cho được phù hộ độ trì.

Nam mô A-di-đà Phật! (3 lần)''',
      huongDanDoc: 'Ban Đức Thánh Hiền (A Nan Đà) ở bên trái chính điện chùa. Đây là vị thánh đệ tử Phật, được người Việt tôn kính cầu học hành.',
      kiengKy: ['Không cầu để hại bạn thi', 'Sau khi cầu phải nỗ lực học, không ỷ lại'],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 78,
    ),

    VanKhan(
      id: 'vk_026',
      tenBai: 'Văn khấn Mẫu Thượng Ngàn',
      phanLoai: 'tu_phu',
      dipDung: ['Đền Suối Mỡ, Bắc Sơn, Đông Cuông', 'Vía Mẫu (tháng 3-4 âm)', 'Cầu sức khỏe, bình an'],
      leVat: [
        'Hoa rừng (cẩm chướng, lan rừng) - đặc trưng Mẫu Ngàn',
        'Quả rừng (sim, mơ, vải)',
        'Oản XANH (màu Nhạc Phủ)',
        'Vàng mã màu XANH',
        'Trầu cau, rượu nếp',
        'Hương nhang',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy Đức Vua Cha Ngọc Hoàng Thượng Đế.
Con kính lạy Tam Tòa Thánh Mẫu - Tứ Phủ Vạn Linh.
Đặc biệt con kính lạy Đức Đệ Nhị Thượng Ngàn - Lê Mại Đại Vương - Bà Chúa Sơn Lâm cai quản các vùng núi rừng.

Hương tử con là:................................................................
Ngụ tại:............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con đến cửa Mẫu Thượng Ngàn (Đền/Phủ:...) thành tâm kính lễ, dâng hương hoa lễ vật rừng núi, kính dâng lên trước án Mẫu.

Cúi xin Mẫu Thượng Ngàn từ bi giáng lâm chứng giám lòng thành, ban phúc lộc cho hương tử con cùng toàn gia quyến:
- Sức khỏe dồi dào, tinh thần minh mẫn
- Gia đạo bình an, công việc hanh thông
- Tránh xa bệnh tật, sống lâu trăm tuổi
- Con cháu hiếu thảo, học hành thành đạt
- Bản mệnh được Mẫu che chở

Hương tử con xin hứa sống lương thiện, không phá rừng phá núi, không sát sinh thú rừng, bảo vệ thiên nhiên.

Hương tử con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Mẫu Thượng Ngàn cai quản núi rừng - lễ vật nên là đồ rừng (hoa, quả rừng). Lễ Mẫu lạy 4 lạy (tứ phủ).',
      kiengKy: [
        'Không khấn xin hại thú rừng, phá rừng',
        'Không mặc đồ trắng/đen vào Phủ (kỵ tang)',
        'Phụ nữ kinh nguyệt nên đứng ngoài',
        'Không nói tục, cười đùa to',
      ],
      nguonThamKhao: 'Tín ngưỡng thờ Mẫu Tứ Phủ - Ngô Đức Thịnh',
      doPhoBien: 80,
    ),

    VanKhan(
      id: 'vk_027',
      tenBai: 'Văn khấn Mẫu Thoải (Mẫu Đệ Tam)',
      phanLoai: 'tu_phu',
      dipDung: ['Đền Cờn, Đền Mẫu Thoải (sông Hồng)', 'Vía Mẫu Thoải', 'Cầu mưa thuận gió hòa'],
      leVat: [
        'Hoa tươi (hoa sen trắng - màu Thủy Phủ)',
        'Quả ngọt',
        'Oản TRẮNG (màu Thủy Phủ)',
        'Vàng mã màu TRẮNG',
        'Trầu cau, rượu, nước',
        'Cá tươi (đặc trưng - vì Mẫu Thoải cai quản sông nước)',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy Đức Vua Cha Bát Hải Động Đình - Đức Vua Cha Thủy Quốc.
Con kính lạy Tam Tòa Thánh Mẫu, Tứ Phủ Vạn Linh.
Đặc biệt con kính lạy Đức Đệ Tam Thoải Phủ Mẫu - Mẫu Thoải Cung - Lân Nữ Công Chúa cai quản miền sông nước.

Hương tử con là:..............................................................
Ngụ tại:............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con đến cửa Mẫu Thoải (Đền/Phủ:...), thành tâm kính lễ, dâng hương hoa lễ vật, kính dâng lên trước án Mẫu.

Cúi xin Đức Mẫu Thoải từ bi giáng lâm chứng giám lòng thành, ban phúc lộc:
- Mưa thuận gió hòa, sông biển bình yên
- Hành thuyền hành tàu an toàn (cho người làm nghề sông nước)
- Gia đạo bình an, sức khỏe dồi dào
- Con cái khỏe mạnh, học hành tấn tới
- Tránh tai nạn sông nước

Hương tử con xin hứa sống lương thiện, không phụ ơn Mẫu.

Hương tử con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Mẫu Thoải cai quản sông nước - người làm nghề sông nước, ngư dân, thợ lặn nên thường lễ Mẫu. Lễ vật có cá tươi là đặc trưng.',
      kiengKy: [
        'Không vứt rác xuống sông sau khi lễ',
        'Không khấn xin hại người trên sông',
        'Không mặc đồ đen vào Phủ',
      ],
      nguonThamKhao: 'Tín ngưỡng thờ Mẫu Tứ Phủ - Ngô Đức Thịnh',
      doPhoBien: 75,
    ),

    VanKhan(
      id: 'vk_028',
      tenBai: 'Văn khấn Quan Hoàng Mười (Đền Củi - Nghệ An)',
      phanLoai: 'tu_phu',
      dipDung: ['Ngày 10/10 âm (vía Quan Hoàng Mười)', 'Cầu công danh, học hành'],
      leVat: [
        'Hoa cúc vàng',
        'Quả ngọt',
        'Trầu cau têm đẹp',
        'Rượu trắng, trà',
        'Vàng mã, ngựa giấy',
        'Sớ trình bày rõ nguyện vọng',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy Đức Vua Cha Ngọc Hoàng Thượng Đế.
Con kính lạy Tam Tòa Thánh Mẫu, Tứ Phủ Vạn Linh.
Con kính lạy Tứ Phủ Quan Hoàng - Mười Quan Hoàng cai quản nhân gian.
Đặc biệt con kính lạy Đức Ông Hoàng Mười - Quan Hoàng Mười Nghệ An hiển thánh anh linh.

Hương tử con là:................................................................
Ngụ tại:..............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con đến cửa Đền Củi (hoặc nơi thờ vọng), thành tâm kính lễ, sửa biện hương đăng hoa quả, dâng lên trước án.

Cúi xin Đức Ông Hoàng Mười giáng đàn chứng giám lòng thành, ban tài tiếp lộc, phù hộ độ trì cho hương tử con cùng toàn gia quyến:
- Công danh thăng tiến, sự nghiệp viên mãn
- Học hành đỗ đạt, thi cử thuận lợi
- Buôn bán phát đạt, tài lộc dồi dào
- Gia đạo bình an, sức khỏe khang ninh
- Vạn sự cát tường như ý

Hương tử con xin hứa khi nguyện thành sẽ về tạ lễ tại Đền Củi.

Hương tử con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Quan Hoàng Mười rất linh thiêng về công danh. Người đi học, đi thi, đi xin việc thường lễ Quan Hoàng Mười.',
      kiengKy: [
        'Không khấn xin trúng số, cờ bạc',
        'Phải về tạ lễ khi nguyện thành',
        'Không vào đền khi say rượu',
      ],
      nguonThamKhao: 'Tín ngưỡng thờ Mẫu Tứ Phủ - Ngô Đức Thịnh; Khảo sát Đền Củi',
      doPhoBien: 85,
    ),

    VanKhan(
      id: 'vk_029',
      tenBai: 'Văn khấn Cô Bơ Bông (Cô Ba Thoải Cung)',
      phanLoai: 'tu_phu',
      dipDung: ['Đền Cô Bơ (Thanh Hóa)', 'Cầu duyên, cầu tình', 'Mùng 1, Rằm'],
      leVat: [
        'Hoa hồng trắng / hồng phấn (Cô Bơ thuộc Thủy Phủ - màu trắng)',
        'Quả ngọt',
        'Trầu cau têm cánh phượng',
        'Oản trắng, bánh phu thê',
        'Vàng mã màu trắng',
        'Đặc biệt: gương lược (Cô Bơ là cô gái xinh đẹp)',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy Đức Vua Cha Bát Hải Động Đình.
Con kính lạy Tam Tòa Thánh Mẫu - Tứ Phủ Vạn Linh.
Con kính lạy Tứ Phủ Thánh Cô.
Đặc biệt con kính lạy Cô Bơ Bông - Cô Ba Thoải Cung - Lê Mại Đại Vương.

Hương tử con là:................................................................
Ngụ tại:.............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con đến cửa Cô Bơ thành tâm kính lễ, dâng hương hoa lễ vật, kính dâng lên trước án Cô.

Cúi xin Cô Bơ từ bi giáng lâm chứng giám, ban phúc lộc cho hương tử con:
- Duyên phận tốt đẹp, gặp người có duyên
- Tình duyên thuận lợi, gia đình hạnh phúc
- Sức khỏe, tinh thần an vui
- Công việc hanh thông, gặp nhiều quý nhân

Cô vốn xinh đẹp, đoan trang - xin Cô ban cho hương tử con vẻ đẹp, sự duyên dáng, được lòng mọi người.

Hương tử con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Cô Bơ Bông được nhiều người trẻ đến cầu duyên. Lễ vật nên có hoa hồng trắng + gương lược nhỏ.',
      kiengKy: [
        'Không khấn xin chuyện không trong sáng',
        'Không khấn để hại tình địch',
        'Tránh đồ tang (đen, tím)',
      ],
      nguonThamKhao: 'Tín ngưỡng thờ Mẫu Tứ Phủ - Ngô Đức Thịnh',
      doPhoBien: 82,
    ),

    VanKhan(
      id: 'vk_030',
      tenBai: 'Văn khấn Cô Chín Sòng Sơn (Cô Chín Đền Sòng)',
      phanLoai: 'tu_phu',
      dipDung: ['Đền Sòng Sơn (Thanh Hóa)', '9/9 âm vía Cô Chín', 'Cầu duyên, cầu tài, xin lộc'],
      leVat: [
        'Hoa cúc vàng / hồng đỏ',
        'Mâm quả ngọt',
        'Trầu cau, rượu, nước',
        'Oản đỏ, bánh kẹo',
        'Vàng mã màu đỏ (Cô thuộc Thiên Phủ)',
        'Sớ + tiền lễ',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy Đức Vua Cha Ngọc Hoàng Thượng Đế.
Con kính lạy Tam Tòa Thánh Mẫu, Tứ Phủ Vạn Linh.
Con kính lạy Tứ Phủ Thánh Cô.
Đặc biệt con kính lạy Cô Chín Sòng Sơn - Cô Chín Đền Sòng linh thiêng.

Hương tử con là:................................................................
Ngụ tại:.............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con đến cửa Cô Chín thành tâm kính lễ, dâng hương hoa lễ vật, kính dâng lên trước án Cô.

Cô Chín nổi tiếng linh thiêng, ngàn năm hiển hách - cúi xin Cô từ bi giáng lâm, chứng giám lòng thành, ban phúc lộc cho hương tử con cùng toàn gia quyến:
- Sức khỏe dồi dào, tinh thần an vui
- Tài lộc hanh thông, công việc thuận lợi
- Tình duyên tốt đẹp, gia đạo bình an
- Sở cầu như ý, sở nguyện tòng tâm

Hương tử con xin hứa khi nguyện thành sẽ về tạ lễ Cô, làm việc thiện.

Hương tử con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Cô Chín rất linh - nổi tiếng "cầu được ước thấy". Đền Sòng đông khách quanh năm, đặc biệt ngày 9/9 âm. Phải nhớ tạ lễ khi nguyện thành.',
      kiengKy: [
        'Không khấn xin điều ác',
        'Phải tạ lễ khi nguyện thành',
        'Không vào đền khi cơ thể không sạch sẽ',
        'Không mặc đồ phản cảm',
      ],
      nguonThamKhao: 'Tín ngưỡng thờ Mẫu Tứ Phủ - Ngô Đức Thịnh; Khảo sát Đền Sòng',
      doPhoBien: 90,
    ),

    VanKhan(
      id: 'vk_031',
      tenBai: 'Văn khấn Cậu Bé Đồi Ngang - Cậu Hoàng Bơ',
      phanLoai: 'tu_phu',
      dipDung: ['Đền Cậu Bé', 'Cầu cho trẻ con khỏe mạnh, thông minh'],
      leVat: [
        'Hoa tươi (hồng đỏ, cúc vàng)',
        'Quả ngọt',
        'Bánh kẹo nhiều màu (vì Cậu Bé thích đồ ngọt)',
        'Đồ chơi giấy nhỏ (con quay, diều...)',
        'Trầu cau, nước',
        'Vàng mã',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy Đức Vua Cha Ngọc Hoàng Thượng Đế.
Con kính lạy Tam Tòa Thánh Mẫu, Tứ Phủ Vạn Linh.
Con kính lạy Tứ Phủ Thánh Cậu.
Đặc biệt con kính lạy Cậu Bé Đồi Ngang - Cậu Hoàng Bơ hiển linh.

Hương tử con là:.................................................................
Ngụ tại:............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con đến cửa Cậu thành tâm kính lễ, dâng hương hoa, bánh kẹo, đồ chơi giấy, kính dâng lên trước án Cậu.

Cúi xin Cậu Bé từ bi giáng lâm chứng giám lòng thành, ban phúc lộc:
- Con cháu nhà con (tên là...) được khỏe mạnh, thông minh, ngoan hiền
- Tránh khỏi tai ách, bệnh tật
- Học hành tấn tới, lễ phép với người lớn
- Gia đạo bình an, vạn sự cát tường

Hương tử con đặc biệt cầu xin Cậu phù hộ cho:....................

Hương tử con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Cậu Bé thường được cầu cho trẻ con khỏe mạnh, hay quấy khóc. Lễ vật có bánh kẹo, đồ chơi giấy.',
      kiengKy: [
        'Không cười cợt khi lễ Cậu',
        'Không khấn xin chuyện người lớn (tình duyên, tài lộc lớn)',
        'Sau khi lễ chia bánh kẹo cho trẻ con',
      ],
      nguonThamKhao: 'Tín ngưỡng thờ Mẫu Tứ Phủ - Ngô Đức Thịnh',
      doPhoBien: 70,
    ),

    VanKhan(
      id: 'vk_032',
      tenBai: 'Văn khấn Chầu Đệ Nhị Thượng Ngàn',
      phanLoai: 'tu_phu',
      dipDung: ['Các đền Chầu Bà', 'Lễ Mẫu hệ Tứ Phủ'],
      leVat: ['Hoa rừng', 'Oản xanh', 'Vàng mã xanh', 'Trầu cau', 'Rượu trắng'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy Tam Tòa Thánh Mẫu, Tứ Phủ Vạn Linh.
Con kính lạy Tứ Phủ Chầu Bà.
Đặc biệt con kính lạy Chầu Đệ Nhị Thượng Ngàn - Bà Chúa Thượng Ngàn hiển thánh.

Hương tử con là:................................................................
Ngụ tại:............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con thành tâm kính lễ, dâng hương hoa lễ vật, kính dâng lên trước án Chầu.

Cúi xin Chầu Đệ Nhị từ bi giáng lâm chứng giám, ban phúc lộc cho hương tử con:
- Bản mệnh được Chầu che chở
- Sức khỏe dồi dào, gặp dữ hóa lành
- Công việc hanh thông, gia đạo bình an
- Tâm thân thanh tịnh, tránh xa tà ma

Hương tử con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Hệ thống Tứ Phủ có 12 Chầu Bà - mỗi vị có vai trò riêng. Chầu Đệ Nhị thuộc Nhạc Phủ (núi rừng).',
      kiengKy: ['Tôn kính, không cười đùa', 'Không mặc đồ kỵ tang'],
      nguonThamKhao: 'Tín ngưỡng thờ Mẫu Tứ Phủ - Ngô Đức Thịnh',
      doPhoBien: 65,
    ),

    // =========================================================
    // NGHI LỄ ĐẶC BIỆT - MỞ RỘNG
    // =========================================================

    VanKhan(
      id: 'vk_033',
      tenBai: 'Văn khấn Cầu Tự (xin con)',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Tại chùa, đền Mẫu', 'Vợ chồng hiếm muộn'],
      leVat: [
        'Hoa sen / hoa hồng',
        'Mâm ngũ quả',
        'Bánh phu thê (cặp đôi)',
        'Trầu cau, nến đôi',
        'Sớ cầu tự (rõ tên vợ chồng)',
        'Lễ chay tại chùa',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Nam mô Đại từ Đại bi Quan Thế Âm Bồ Tát! (3 lần)

Con kính lạy Đức Phật A Di Đà.
Con kính lạy Đức Quan Thế Âm Bồ Tát đại từ đại bi.
Con kính lạy Đức Thiên Tiên Quỳnh Hoa Mẫu Liễu Hạnh.
Con kính lạy chư vị Tổ tiên nội ngoại.

Vợ chồng chúng con là:
Chồng:..........................................................................
Vợ:................................................................................
Cùng ngụ tại:.................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Vợ chồng chúng con kết hôn đã được... năm (tháng), nhưng chưa có con cái. Lòng chúng con khao khát có con để nối dõi tông đường, nuôi dạy nên người, báo hiếu cha mẹ.

Cúi xin Đức Phật, Đức Quan Âm Bồ Tát, Đức Mẫu Liễu Hạnh và chư vị Tổ tiên từ bi xót thương:
- Ban cho vợ chồng chúng con sớm có một mụn con (trai/gái) khỏe mạnh, thông minh, ngoan ngoãn
- Mẹ tròn con vuông, mẹ khỏe con khỏe
- Đứa con được hưởng phúc đức tổ tiên, lớn lên hiếu thảo, có ích cho gia đình và xã hội

Vợ chồng chúng con xin hứa:
- Sống hiền lương, tu tâm tích đức
- Khi có con sẽ nuôi dạy cẩn thận, dạy con biết kính Phật trọng tổ tiên
- Khi nguyện thành sẽ trở lại tạ lễ

Chúng con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô Đại Từ Đại Bi Cứu Khổ Cứu Nạn Quan Thế Âm Bồ Tát! (3 lần)''',
      huongDanDoc: 'Cầu tự nên đi cùng vợ chồng. Có thể lễ tại Chùa Hương, Chùa Bái Đính, Phủ Tây Hồ, Phủ Dầy. Sau khi cầu, sống đời lương thiện.',
      kiengKy: [
        'Không sát sinh sau khi cầu tự',
        'Không cãi vã vợ chồng',
        'Sống tu tâm dưỡng tính',
        'Nếu nguyện thành phải tạ lễ',
      ],
      nguonThamKhao: 'Kinh Phổ Môn; Văn khấn dân gian',
      doPhoBien: 88,
    ),

    VanKhan(
      id: 'vk_034',
      tenBai: 'Văn khấn Dâng sao Giải hạn (đầu năm)',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Đầu năm mới (Rằm tháng Giêng)', 'Theo lịch riêng từng sao'],
      leVat: [
        'Hương, hoa tươi',
        'Đèn nến (số nến theo sao: La Hầu 9, Thái Bạch 8, Kế Đô 21...)',
        'Mâm ngũ quả',
        'Bài vị ghi tên sao',
        'Tiền vàng',
        'Sớ dâng sao',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Đức Vua Cha Ngọc Hoàng Thượng Đế.
Con kính lạy Đức Thái Tuế Chí Đức Tôn Thần.
Con kính lạy chư vị Tinh quân Cửu Diệu - Bắc Đẩu Thất Tinh.
Đặc biệt con kính lạy Ngài...... (Tên sao chiếu mệnh năm nay: La Hầu / Kế Đô / Thái Bạch / Thổ Tú / Vân Hớn / Mộc Đức / Thái Dương / Thái Âm / Thủy Diệu).

Gia chủ con là:..................................................................
Ngụ tại:...........................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Năm nay vận hạn chiếu mệnh con là sao... Lòng con bất an, cầu xin các Ngài từ bi gia hộ.

Gia chủ con thành tâm sửa biện hương đăng hoa quả, kim ngân tài bảo, kính dâng lên trước án.

Cúi xin Ngài Tinh Quân... rủ lòng từ bi:
- Giải trừ tai ách, vận hạn tiêu tan
- Bệnh tật khỏi, tâm thân thanh tịnh
- Gia đạo bình an, công việc hanh thông
- Tài lộc tăng tiến, sở cầu như ý

Con xin sám hối lỗi lầm đã qua, nguyện làm việc thiện, sống hiền lương.

Gia chủ con lễ bạc tâm thành, cúi xin chứng giám phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Cách dâng sao: thắp đèn theo số tương ứng với sao. Hướng đèn theo hướng của sao. Tốt nhất nhờ chùa làm lễ. Đặc biệt: sao La Hầu (nam) - Kế Đô (nữ) - Thái Bạch (kỵ tiền của).',
      kiengKy: [
        'Không nhờ người không có uy tín làm lễ',
        'Sau khi giải hạn phải sống lương thiện',
        'Không quá tin vào sao mà bỏ nỗ lực',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 88,
    ),

    VanKhan(
      id: 'vk_035',
      tenBai: 'Văn khấn Bốc Bát Hương (đặt bàn thờ mới)',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Khi lập bàn thờ mới', 'Khi thay bát hương cũ'],
      leVat: [
        'Bát hương mới (đã được làm phép)',
        'Tro nếp hoặc tro trầm',
        '7 thứ trong bát hương: ngọc, vàng, bạc, ngọc trai, mã não, đồng, sắt (nhỏ)',
        'Mâm cỗ mặn',
        'Hoa, quả, đèn nến',
        'Vàng mã',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy ngài Bản cảnh Thành Hoàng, ngài Bản xứ Thổ địa, ngài Bản gia Táo quân.
Con kính lạy các cụ Tổ tiên nội ngoại họ...

Gia chủ con là:..................................................................
Ngụ tại:.............................................................................

Hôm nay là ngày... tháng... năm... âm lịch (chọn ngày hoàng đạo).

Gia chủ con thành tâm khởi sự bốc bát hương mới, lập (hoặc thay) bàn thờ tại địa chỉ:....................

Kính cáo chư vị Tôn thần, chư vị Tổ tiên: từ nay xin được an vị tại bát hương mới này. Cúi xin các Ngài chứng giám, ngự xuống bát hương, phù hộ cho gia đình con.

Gia chủ con sửa biện hương hoa lễ vật, kim ngân, kính dâng trước án. Cúi xin các Ngài:
- Chứng giám lòng thành
- Ngự xuống bát hương mới
- Phù hộ độ trì cho gia đạo bình an, vạn sự cát tường

Chúng con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Bốc bát hương là nghi lễ rất quan trọng - nên nhờ thầy có uy tín. Chọn ngày hoàng đạo, giờ tốt. Bát hương mới phải được nạp 7 thứ + tro.',
      kiengKy: [
        'Không tự ý bốc bát hương nếu không hiểu',
        'Không bốc bát hương vào tháng 7 âm',
        'Phụ nữ có thai/kinh nguyệt không trực tiếp bốc',
        'Bát hương cũ không vứt - hóa hoặc thả sông',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn; Tập tục dân gian',
      doPhoBien: 78,
    ),

    VanKhan(
      id: 'vk_036',
      tenBai: 'Văn khấn Động Thổ - Khởi công xây dựng',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Khi khởi công xây nhà, công trình'],
      leVat: [
        'Mâm cỗ mặn: gà luộc, xôi gấc, heo quay (nếu công trình lớn)',
        '5 loại hoa quả',
        'Trầu cau, rượu, nước',
        'Bộ tam sên (trứng, tôm, thịt)',
        'Hương, nến đỏ',
        'Vàng mã, tiền lễ',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy Quan Đương Niên.
Con kính lạy các Tôn thần bản xứ.

Gia chủ con là:..................................................................
Ngụ tại:.............................................................................

Hôm nay là ngày... tháng... năm... âm lịch (ngày hoàng đạo).

Gia chủ con thành tâm sửa biện hương hoa lễ vật, các thứ cúng dâng bày trên án, vì gia chủ con khởi tạo:.................. (xây nhà / xây nhà thờ / khởi công công trình...)

Trên mảnh đất tại:.............................................................

Tọa lạc hướng:............... (Đông / Tây / Nam / Bắc)

Nay xin chọn được ngày lành tháng tốt, kính cáo chư vị linh thần, cúi mong soi xét và cho phép được động thổ.

Gia chủ con lại xin cảm tạ vong linh các vị tiền nhân, Tiền chủ, Hậu chủ ở trong khu đất này. Cúi mong các vị nhân từ thông cảm cho phép gia chủ chúng con tiến hành công trình.

Gia chủ con xin hứa:
- Xây dựng đúng phong thủy, không ảnh hưởng láng giềng
- Sau khi hoàn thành sẽ làm lễ tạ
- Sống nhân nghĩa tại ngôi nhà mới

Cúi xin các Ngài phù hộ độ trì:
- Công trình suôn sẻ, thợ thuyền bình an
- Không gặp tai ương, vật liệu đầy đủ
- Hoàn thành đúng hạn, chất lượng tốt
- Gia chủ được an cư lạc nghiệp

Chúng con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Chọn ngày giờ động thổ phải hợp tuổi gia chủ. Nếu gia chủ tuổi không hợp, có thể "mượn tuổi" người khác làm lễ thay.',
      kiengKy: [
        'Không động thổ tháng 7 âm',
        'Không động thổ vào ngày Tam Nương',
        'Người tuổi xung khắc không nên có mặt',
        'Không cãi vã ngày khởi công',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 85,
    ),

    VanKhan(
      id: 'vk_037',
      tenBai: 'Văn khấn Khai Trương cửa hàng - kinh doanh',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Mở cửa hàng mới, công ty mới', 'Đầu năm khai xuân (kinh doanh)'],
      leVat: [
        'Mâm cỗ mặn: gà luộc nguyên con, xôi gấc, heo quay',
        'Hoa hồng đỏ, mâm ngũ quả',
        'Trầu cau, rượu, trà',
        'Vàng mã, tiền lễ',
        'Cá lóc nướng (cho Thần Tài)',
        'Pháo (mở cửa hàng truyền thống)',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy Quan Đương Niên Hành Khiển.
Con kính lạy các Ngài Ngũ Phương, Ngũ Thổ, Long Mạch, Tài Thần.
Con kính lạy ngài Thần Tài, Thổ Địa cai quản trong khu vực này.

Gia chủ con là:................................................................
Ngụ tại:..........................................................................

Hôm nay là ngày... tháng... năm... âm lịch (ngày hoàng đạo).

Gia chủ con khởi sự khai trương:................. (Tên cửa hàng / công ty / dịch vụ)
Tại địa chỉ:....................................................................
Ngành nghề kinh doanh:..............................................

Chúng con thành tâm sửa biện hương hoa lễ vật, các thứ cúng dâng bày trên án.

Cúi mong các Ngài giáng lâm chứng giám lòng thành, ban phúc lộc:
- Khai trương phát đạt, buôn may bán đắt
- Tài lộc dồi dào, khách hàng đông vui
- Nhân viên đồng tâm, công việc thuận lợi
- Gặp nhiều quý nhân, làm ăn phát triển
- Tránh tiểu nhân, tránh trộm cướp
- Vạn sự cát tường như ý

Gia chủ con xin hứa kinh doanh chính trực, không lừa đảo, không buôn bán đồ trái phép, sẵn sàng làm việc thiện khi có lộc.

Chúng con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Chọn ngày hoàng đạo, hợp tuổi. Bày mâm cúng trước cửa hàng. Sau khi cúng có thể đốt pháo (nếu được phép) hoặc múa lân.',
      kiengKy: [
        'Không khai trương tháng 7 âm',
        'Tránh ngày Tam Nương',
        'Không cãi vã trong ngày khai trương',
        'Không để khách đầu tiên đi tay không',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 85,
    ),

    VanKhan(
      id: 'vk_038',
      tenBai: 'Văn khấn Cúng Xe (xe mới, đầu năm)',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Mua xe mới', 'Đầu năm mới (xe đang sử dụng)'],
      leVat: [
        '5 loại quả',
        'Hoa tươi',
        'Mâm cỗ chay hoặc bộ tam sên',
        'Hương, đèn nến',
        'Trầu cau, rượu',
        'Tiền vàng',
        'Pháo nhỏ (truyền thống)',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy Quan Đương Niên.
Con kính lạy các Ngài Thần Tài, Thổ Địa, Long Mạch Tôn Thần.

Gia chủ con là:..................................................................
Ngụ tại:.............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Gia chủ con vừa được sở hữu chiếc xe biển số:................
Hiệu xe:..................... Màu:...............

Nay gia chủ con thành tâm sửa biện hương hoa lễ vật, kính dâng lên trước án.

Cúi xin các Ngài chứng giám lòng thành, ban phúc lộc:
- Đi đường bình an, không tai nạn
- Xe vận hành tốt, không hỏng hóc
- Tránh va chạm, tránh kẻ xấu phá hoại
- Đi đến nơi về đến chốn
- Mọi chuyến đi đều thuận lợi

Gia chủ con xin hứa:
- Lái xe cẩn thận, không phóng nhanh vượt ẩu
- Không uống rượu lái xe
- Tuân thủ luật giao thông
- Nhường nhịn, không gây gổ trên đường

Chúng con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Cúng xe trước khi đưa xe về nhà. Bày mâm trước đầu xe. Sau khi cúng, vảy rượu vào 4 bánh xe để "khai xe".',
      kiengKy: [
        'Không cúng xe vào tháng 7 âm',
        'Không cãi vã ngày cúng xe',
        'Sau khi cúng phải lái xe cẩn thận',
      ],
      nguonThamKhao: 'Văn khấn dân gian Việt Nam',
      doPhoBien: 75,
    ),

    VanKhan(
      id: 'vk_039',
      tenBai: 'Văn khấn Cúng Thai Nhi (vong nhi)',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Cúng vong thai nhi (sảy thai, nạo phá thai)', 'Rằm tháng 7'],
      leVat: [
        'Cháo trắng nhỏ',
        'Sữa, bánh kẹo trẻ con',
        'Hoa quả nhỏ',
        'Đồ chơi giấy nhỏ',
        'Tiền vàng nhỏ',
        'Hương nhỏ',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Nam mô Đại từ Đại bi Quan Thế Âm Bồ Tát! (3 lần)
Nam mô Đại Nguyện Địa Tạng Vương Bồ Tát! (3 lần)

Con kính lạy Đức Phật A Di Đà.
Con kính lạy Đức Quan Thế Âm Bồ Tát.
Con kính lạy Đức Địa Tạng Vương Bồ Tát từ bi cứu độ.

Cha (mẹ) con là:............................................................
Hiện ngụ tại:..................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Vì lòng cha mẹ vô minh, không bảo vệ được con (hoặc do bệnh tật), con của cha mẹ là vong linh thai nhi đã không được sinh ra đời, hoặc đã mất sớm.

Cha mẹ thành tâm sám hối, biết lỗi với con. Cha mẹ cầu xin Đức Phật, Đức Quan Âm, Đức Địa Tạng từ bi cứu độ vong linh con:
- Được siêu thoát, vãng sinh tịnh độ
- Không oán hận cha mẹ
- Sớm tái sinh vào cảnh giới an lành

Cha mẹ cũng cầu xin con tha thứ cho cha mẹ. Cha mẹ hứa sẽ sống lương thiện, làm việc thiện, hồi hướng công đức cho con.

Cha mẹ thành tâm cúng dâng lễ bạc, mong con vui vẻ thụ hưởng, không quấy nhiễu cha mẹ và gia đình.

Nguyện cầu hồng ân Tam Bảo gia hộ cho vong linh thai nhi sớm siêu thoát.

Nam mô A Di Đà Phật! (3 lần)
Nam mô Địa Tạng Vương Bồ Tát! (3 lần)''',
      huongDanDoc: 'Cúng tại chùa là tốt nhất - nhờ chư tăng tụng kinh siêu độ. Nếu cúng tại nhà, đặt bàn nhỏ riêng, không đặt trên bàn thờ gia tiên.',
      kiengKy: [
        'Không trách móc, oán giận con',
        'Sau khi cúng nên ăn chay, niệm Phật',
        'Làm việc thiện hồi hướng cho con',
        'Không quên rằm tháng 7 cúng cho con',
      ],
      nguonThamKhao: 'Kinh Địa Tạng; Giáo lý nhà Phật',
      doPhoBien: 70,
    ),

    VanKhan(
      id: 'vk_040',
      tenBai: 'Văn khấn cúng Rằm tháng 10 (Hạ Nguyên)',
      phanLoai: 'gia_tien',
      dipDung: ['15 tháng 10 âm lịch (Hạ Nguyên - kết thúc 3 lễ lớn)'],
      leVat: [
        'Mâm cỗ chay/mặn',
        'Hoa cúc, sen',
        'Mâm ngũ quả',
        'Bánh giầy (đặc trưng - cảm tạ mùa màng)',
        'Trầu cau, rượu, nước',
        'Hương, đèn',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy ngài Bản cảnh Thành hoàng, ngài Bản xứ Thổ địa, ngài Bản gia Táo quân, Long Mạch, Tài thần.
Con kính lạy các cụ Tổ Khảo, Tổ Tỷ, chư vị Hương linh.

Gia chủ con là:...................................................................
Ngụ tại:............................................................................

Hôm nay là ngày Rằm tháng 10 năm... âm lịch (tiết Hạ Nguyên).

Gia chủ con thành tâm sửa biện hương hoa lễ vật, kim ngân trà quả, đốt nén tâm hương dâng lên trước án.

Tiết Hạ Nguyên cuối năm, mùa màng đã thu hoạch, lòng con biết ơn Trời Đất, Tổ tiên đã ban cho cuộc sống an bình, mùa màng tốt tươi.

Cúi xin các Ngài chứng giám lòng thành, phù hộ độ trì:
- Gia đạo bình an, sức khỏe dồi dào
- Cuối năm vạn sự thuận lợi
- Tài lộc đầy đủ, đón Tết an khang
- Tránh tai ách những tháng cuối năm

Chúng con lễ bạc tâm thành, cúi xin chứng giám.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Rằm tháng 10 là 1 trong "Tam Nguyên" (Thượng - Trung - Hạ Nguyên). Lễ cảm tạ Trời đất sau mùa thu hoạch.',
      kiengKy: ['Không quên cúng Rằm tháng 10', 'Nên đi chùa lễ Phật'],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 78,
    ),
  ];
}
