import '../models/van_khan.dart';

/// PHẦN 3 - Bài 41-56: Đền phủ nổi tiếng miền Bắc + nghi lễ chuyên sâu
class VanKhanDataPart3 {
  static const List<VanKhan> all = [
    VanKhan(
      id: 'vk_041',
      tenBai: 'Văn khấn Đền Hùng (Giỗ Tổ Hùng Vương 10/3)',
      phanLoai: 'den_phu',
      dipDung: ['10/3 âm lịch (Giỗ Tổ)', 'Lễ hội Đền Hùng'],
      leVat: [
        'Bánh chưng, bánh dày (đặc trưng)',
        'Hoa cúc vàng',
        'Mâm ngũ quả',
        'Trầu cau, rượu trắng',
        'Xôi gấc, gà luộc',
        'Hương đèn',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy 18 đời Vua Hùng - Tổ tiên dựng nước Văn Lang.
Con kính lạy Quốc Mẫu Âu Cơ - Lạc Long Quân.

Hậu duệ con là:...............................................................
Ngụ tại:..........................................................................

Hôm nay là ngày Giỗ Tổ Hùng Vương mùng 10 tháng 3 năm... âm lịch.

Hậu duệ con cùng toàn thể đồng bào Việt Nam khắp năm châu thành tâm hướng về Đền Hùng - cội nguồn dân tộc.

Chúng con dâng nén tâm hương tưởng nhớ:
- Công đức dựng nước của 18 đời Vua Hùng
- Công ơn Quốc Mẫu Âu Cơ sinh ra 100 trứng - cội nguồn dân tộc Việt
- Công lao bao đời Tổ tiên đã giữ gìn non sông gấm vóc

Cúi xin các Vua Hùng và Tổ tiên anh linh phù hộ:
- Đất nước Việt Nam độc lập, thịnh vượng
- Đồng bào Việt Nam đoàn kết, ấm no
- Dân tộc Việt giữ gìn được văn hóa truyền thống
- Gia đình con sức khỏe, bình an, làm rạng danh dòng giống Lạc Hồng

Lời thề của con cháu Lạc Hồng:
"Dù ai đi ngược về xuôi
Nhớ ngày Giỗ Tổ mùng Mười tháng Ba"

Hậu duệ con lễ bạc tâm thành, cúi xin chứng giám.

Nam mô A Di Đà Phật! (3 lần, lễ 3 lễ)''',
      huongDanDoc: 'Đây là lễ quốc gia - đông người. Có thể lễ vọng tại nhà nếu không về được Phú Thọ. Tâm thành hướng về cội nguồn là quan trọng nhất.',
      kiengKy: [
        'Không cười đùa thiếu nghiêm túc',
        'Không vứt rác bừa bãi tại Đền Hùng',
        'Tôn trọng các hậu duệ Vua Hùng khác',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn; Khu di tích Đền Hùng',
      doPhoBien: 95,
    ),

    VanKhan(
      id: 'vk_042',
      tenBai: 'Văn khấn Đền Cờn (Quỳnh Lưu - Nghệ An, thờ Mẫu Thoải)',
      phanLoai: 'tu_phu',
      dipDung: ['Lễ hội Đền Cờn (tháng 3 âm)', 'Cầu mưa thuận gió hòa'],
      leVat: ['Hoa sen trắng', 'Cá tươi (đặc trưng)', 'Oản trắng', 'Vàng mã trắng', 'Trầu cau, rượu'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy Đức Vua Cha Bát Hải Động Đình.
Con kính lạy Tam Tòa Thánh Mẫu - Tứ Phủ Vạn Linh.
Con kính lạy Đức Mẫu Thoải - Đức Thánh Mẫu Đền Cờn linh thiêng.

Hương tử con là:..............................................................
Ngụ tại:..........................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con đến cửa Đền Cờn (hoặc lễ vọng), thành tâm kính lễ, dâng hương hoa lễ vật.

Cúi xin Đức Thánh Mẫu Đền Cờn từ bi giáng lâm, chứng giám lòng thành, ban phúc lộc:
- Sông biển bình yên, mưa thuận gió hòa
- Người làm nghề sông nước an toàn
- Gia đạo bình an, sức khỏe dồi dào
- Tài lộc hanh thông, vạn sự cát tường

Hương tử con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Đền Cờn là 1 trong 4 đền linh thiêng nhất xứ Nghệ. Lễ hội tháng 3 âm thu hút hàng vạn người về dự.',
      kiengKy: ['Không vứt rác xuống biển sau lễ', 'Tôn kính, không cười đùa'],
      nguonThamKhao: 'Khảo sát Đền Cờn; Tín ngưỡng thờ Mẫu Tứ Phủ',
      doPhoBien: 72,
    ),

    VanKhan(
      id: 'vk_043',
      tenBai: 'Văn khấn Yên Tử (Thiền viện Trúc Lâm - Quảng Ninh)',
      phanLoai: 'chua',
      dipDung: ['Hành hương Yên Tử (mùa xuân)', 'Lễ hội Yên Tử (9/1-3/3 âm)'],
      leVat: ['Hương, hoa sen', 'Quả ngọt', 'Oản chay', 'Nước trà'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Nam mô Bổn Sư Thích Ca Mâu Ni Phật! (3 lần)

Con kính lạy Mười phương Chư Phật, chư vị Bồ Tát, chư Hiền Thánh Tăng.
Con kính lạy Đức Phật Hoàng Trần Nhân Tông - Sơ Tổ Trúc Lâm Yên Tử.
Con kính lạy chư Tôn đức Thiền sư Trúc Lâm.

Đệ tử con là:..................................................................
Ngụ tại:.........................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Đệ tử con đến Yên Tử thiêng liêng - nơi Đức Phật Hoàng Trần Nhân Tông tu hành đắc đạo, lập nên Thiền phái Trúc Lâm - dòng thiền thuần Việt.

Đệ tử con thành tâm kính lễ, dâng hương hoa, cúi xin Đức Phật Hoàng và chư vị Tổ sư từ bi chứng giám:

- Cho đệ tử con phát Bồ đề tâm
- Học hỏi tinh thần "Cư trần lạc đạo" của Phật Hoàng
- Sống an lạc, tâm tịnh, trí sáng
- Gia đạo bình an, vạn sự cát tường
- Đất nước Việt Nam thịnh vượng, dân tộc Việt phát triển

Đệ tử con nguyện noi gương Đức Phật Hoàng, sống lương thiện, tu tâm tích đức.

Nam mô A Di Đà Phật! (3 lần, lễ 3 lễ)''',
      huongDanDoc: 'Yên Tử là cõi Phật của Việt Nam. Đi cáp treo hoặc leo bộ lên chùa Đồng. Lễ vào chính điện sau khi đến đỉnh núi.',
      kiengKy: [
        'Tuyệt đối lễ chay - đây là cõi Phật',
        'Không nói tục, không hút thuốc',
        'Không xả rác trên đường lên núi',
        'Mặc đồ kín đáo',
      ],
      nguonThamKhao: 'Khảo sát Khu di tích Yên Tử; Giáo hội Phật giáo VN',
      doPhoBien: 85,
    ),

    VanKhan(
      id: 'vk_044',
      tenBai: 'Văn khấn chùa Bái Đính (Ninh Bình)',
      phanLoai: 'chua',
      dipDung: ['Lễ hội Bái Đính (6/1 - hết tháng 3 âm)', 'Hành hương đầu năm'],
      leVat: ['Hương, hoa', 'Quả ngọt, oản', 'Bánh chay', 'Nước trà'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Nam mô Bổn Sư Thích Ca Mâu Ni Phật! (3 lần)
Nam mô Đại từ Đại bi Quan Thế Âm Bồ Tát! (3 lần)

Con kính lạy Mười phương Chư Phật, chư vị Bồ Tát, chư Hiền Thánh Tăng.
Đặc biệt con kính lạy Đức Đại Phật A Di Đà tại chùa Bái Đính.

Đệ tử con là:..................................................................
Ngụ tại:.........................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Đệ tử con đến chùa Bái Đính - ngôi chùa lớn nhất Đông Nam Á, thành tâm kính lễ, dâng hương hoa.

Cúi xin chư Phật, chư Bồ Tát từ bi chứng giám:
- Cho đệ tử con phát tâm Bồ đề
- Tâm thân thanh tịnh, trí tuệ khai mở
- Gia đạo bình an, công việc hanh thông
- Tránh xa tà ma, hướng về chính giáo
- Nước Việt Nam an lạc, dân tộc thịnh vượng

Đệ tử con lễ bạc tâm thành, cúi xin chứng giám.

Nam mô A Di Đà Phật! (3 lần, lễ 3 lễ)''',
      huongDanDoc: 'Chùa Bái Đính rất rộng - đi nhiều ban (Tam Bảo, Quan Âm, Tổ đường...). Mỗi ban đều lễ 3 lễ. Có thể nhờ chùa làm lễ riêng.',
      kiengKy: [
        'Lễ chay tuyệt đối',
        'Không sờ vào tượng Phật',
        'Không chen lấn',
        'Mặc đồ trang nhã',
      ],
      nguonThamKhao: 'Khảo sát chùa Bái Đính',
      doPhoBien: 85,
    ),

    VanKhan(
      id: 'vk_045',
      tenBai: 'Văn khấn chùa Hương (Hà Nội)',
      phanLoai: 'chua',
      dipDung: ['Lễ hội chùa Hương (6/1 - hết tháng 3 âm)', 'Cầu tự, cầu duyên'],
      leVat: ['Hương, hoa sen', 'Mâm ngũ quả', 'Oản trắng', 'Bánh chay'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Nam mô Đại từ Đại bi Quan Thế Âm Bồ Tát! (3 lần)

Con kính lạy Mười phương Chư Phật, chư vị Bồ Tát, chư Hiền Thánh Tăng.
Đặc biệt con kính lạy Đức Đại Từ Đại Bi Quan Thế Âm Bồ Tát hiển thánh tại Hương Sơn.

Đệ tử con là:..................................................................
Ngụ tại:.........................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Đệ tử con đến chùa Hương - cõi Phật Hương Sơn - thành tâm kính lễ Đức Quan Âm Nam Hải hiển linh.

Cúi xin Đức Quan Âm Bồ Tát từ bi chứng giám:
- Cứu khổ cứu nạn cho đệ tử con và gia đình
- Ban cho sức khỏe, bình an, tâm thanh tịnh
- (Cầu tự) Ban cho vợ chồng con một mụn con khỏe mạnh
- (Cầu duyên) Ban cho con duyên phận tốt đẹp
- Tránh tai ách, hướng về chính giáo

Đệ tử con nguyện sống thiện lương, tu tâm tích đức, không phụ ơn Phật.

Đệ tử con lễ bạc tâm thành, cúi xin chứng giám.

Nam mô A Di Đà Phật! (3 lần, lễ 3 lễ)''',
      huongDanDoc: 'Chùa Hương nổi tiếng cầu tự, cầu duyên. Đi đò + leo núi đến Động Hương Tích - nơi Quan Âm tu hành. Đông nhất tháng Giêng - tháng 3.',
      kiengKy: [
        'Lễ chay tuyệt đối',
        'Cẩn thận khi đi đò, leo núi',
        'Không vứt rác xuống suối Yến',
      ],
      nguonThamKhao: 'Khảo sát chùa Hương; Văn khấn dân gian',
      doPhoBien: 90,
    ),

    VanKhan(
      id: 'vk_046',
      tenBai: 'Văn khấn Đền Kiếp Bạc (Hải Dương - thờ Trần Hưng Đạo)',
      phanLoai: 'den_phu',
      dipDung: ['20/8 âm (giỗ Đức Thánh Trần)', 'Lễ hội mùa Thu'],
      leVat: [
        'Hương 9 nén',
        'Hoa cúc vàng',
        'Mâm ngũ quả',
        'Xôi gấc, gà luộc',
        'Rượu trắng',
        'Vàng mã, sớ',
        'Kiếm gỗ nhỏ (đặc trưng)',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy chín phương Trời, mười phương Chư Phật.
Con kính lạy Tứ Phủ Công Đồng Trần Triều.
Con kính lạy Đức Trần Triều hiển thánh Nhân Vũ Hưng Đạo Đại Vương - Đại Nguyên Soái Tổng quốc chính.
Con kính lạy Nhị vị Vương Cô Đại Hoàng Thánh.
Con kính lạy Tả quan Nam Tào, Hữu quan Bắc Đẩu.

Hương tử con là:................................................................
Ngụ tại:............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con đến Đền Kiếp Bạc - nơi Đức Thánh Trần đại bản doanh kháng Nguyên, thành tâm kính lễ, dâng hương hoa.

Cúi xin Đức Thánh Trần và chư vị anh linh nhà Trần:
- Phù hộ cho hương tử con và gia đình bình an
- Tránh tà ma quấy nhiễu (Đức Thánh Trần nổi tiếng trị tà)
- Công danh sự nghiệp thăng tiến
- Sức khỏe dồi dào, gặp dữ hóa lành
- Đất nước Việt Nam hùng cường, dân tộc Việt anh dũng

Hương tử con nguyện noi gương Đức Thánh Trần - trung quân ái quốc, sống có ích cho dân tộc.

Hương tử con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Lễ hội Kiếp Bạc tháng 8 âm rất đông. Đức Thánh Trần đặc biệt linh trong việc trị tà ma - người bị "ma làm" thường lễ tại đây.',
      kiengKy: [
        'Không xin việc trái pháp luật',
        'Không nói xấu các vị anh hùng',
        'Tránh đồ tang',
      ],
      nguonThamKhao: 'Khảo sát Đền Kiếp Bạc',
      doPhoBien: 88,
    ),

    VanKhan(
      id: 'vk_047',
      tenBai: 'Văn khấn Phủ Dầy (Nam Định - Phủ Mẫu lớn nhất)',
      phanLoai: 'tu_phu',
      dipDung: ['Lễ hội Phủ Dầy (3-10/3 âm)', 'Tháng 3 vía Mẫu'],
      leVat: [
        'Hoa hồng đỏ, sen hồng',
        'Mâm ngũ quả lớn',
        'Oản đỏ - vàng - trắng - xanh (4 màu Tứ Phủ)',
        'Trầu cau têm cánh phượng',
        'Vàng mã đủ 4 phủ',
        'Sớ lớn',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy Đức Vua Cha Ngọc Hoàng Thượng Đế.
Con kính lạy Tam Tòa Thánh Mẫu:
- Đức Đệ Nhất Thượng Thiên Mẫu Liễu Hạnh (Thiên Phủ)
- Đức Đệ Nhị Mẫu Thượng Ngàn (Nhạc Phủ)
- Đức Đệ Tam Mẫu Thoải (Thoải Phủ)
- Đức Đệ Tứ Khâm Sai Mẫu Địa (Địa Phủ)
Con kính lạy Tứ Phủ Vạn Linh - Năm Tòa Quan Lớn - Mười Hai Chầu Bà - Mười Hai Ông Hoàng - Mười Hai Thánh Cô - Bốn Vị Thánh Cậu - Ngũ Hổ Đại Tướng - Bạch Xà Thanh Xà Đại Tướng.

Hương tử con là:................................................................
Ngụ tại:............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con đến Phủ Dầy thiêng liêng - quê hương Đức Mẫu Liễu Hạnh, thành tâm kính lễ, dâng hương hoa, oản quả 4 màu, kính dâng lên Tứ Phủ.

Cúi xin Tam Tòa Thánh Mẫu cùng chư vị thần linh Tứ Phủ giáng đàn chứng giám, ban phúc lộc cho hương tử con:
- Sức khỏe dồi dào, gia đạo bình an
- Tài lộc hanh thông, công việc viên mãn
- Tình duyên tốt đẹp, gia đình hòa thuận
- Con cháu hiếu thảo, học hành đỗ đạt
- Bản mệnh được Mẫu che chở
- Vạn sự cát tường, sở cầu như ý

Hương tử con xin hứa sống lương thiện, không phụ ơn các Mẫu.

Hương tử con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần, lễ 4 lễ)''',
      huongDanDoc: 'Phủ Dầy là trung tâm Đạo Mẫu Việt Nam. Lễ hội mùng 3/3 âm vía Mẫu rất lớn - có hầu đồng. Lễ Mẫu lạy 4 lạy.',
      kiengKy: [
        'Không khấn xin điều ác',
        'Phụ nữ kinh nguyệt nên đứng ngoài chính điện',
        'Không mặc đồ phản cảm',
        'Không nói tục, cười cợt',
      ],
      nguonThamKhao: 'Tín ngưỡng thờ Mẫu Tứ Phủ - Ngô Đức Thịnh; Khảo sát Phủ Dầy',
      doPhoBien: 95,
    ),

    VanKhan(
      id: 'vk_048',
      tenBai: 'Văn khấn Đền Trần (Khai Ấn đêm 14 rạng 15/1 âm)',
      phanLoai: 'den_phu',
      dipDung: ['Đêm 14 rạng 15/1 âm (Khai Ấn)', 'Cầu công danh'],
      leVat: ['Hương 9 nén', 'Hoa cúc vàng', 'Mâm cỗ mặn', 'Rượu, trầu cau', 'Vàng mã, sớ'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy chín phương Trời, mười phương Chư Phật.
Con kính lạy 14 vị vua Trần - các bậc anh quân dựng nước.
Con kính lạy Đức Thánh Trần - Hưng Đạo Đại Vương.

Hương tử con là:................................................................
Ngụ tại:............................................................................

Hôm nay là đêm Khai Ấn năm... âm lịch.

Hương tử con đến Đền Trần Nam Định, thành tâm kính lễ, dâng hương hoa, dự lễ Khai Ấn truyền thống.

Cúi xin các bậc vua Trần anh minh và Đức Thánh Trần phù hộ độ trì:
- Công danh sự nghiệp thăng tiến
- Học hành thi cử đỗ đạt
- Quan lộ hanh thông (cho người làm quan)
- Gia đạo bình an, vạn sự cát tường

Xin lộc Ấn để cầu mong năm mới làm việc thuận lợi.

Hương tử con xin hứa sống có ích, không phụ niềm tin của các vua Trần.

Hương tử con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Lễ Khai Ấn rất đông, đi sớm để xin được Ấn lộc. Ấn cầu công danh - không xin Ấn để trục lợi cá nhân.',
      kiengKy: [
        'Không tranh giành Ấn',
        'Không xin Ấn để buôn bán Ấn',
        'Đi cùng nhóm, cẩn thận tài sản',
      ],
      nguonThamKhao: 'Khảo sát Đền Trần Nam Định',
      doPhoBien: 90,
    ),

    VanKhan(
      id: 'vk_049',
      tenBai: 'Văn khấn Phủ Tây Hồ (Hà Nội)',
      phanLoai: 'tu_phu',
      dipDung: ['Mùng 1, Rằm', 'Vía Mẫu (3/3 âm)', 'Cầu duyên - cầu tài'],
      leVat: ['Hoa sen, hồng đỏ', 'Oản đỏ', 'Trầu cau têm phượng', 'Vàng mã đỏ', 'Bánh phu thê'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy Đức Vua Cha Ngọc Hoàng Thượng Đế.
Con kính lạy Tam Tòa Thánh Mẫu.
Đặc biệt con kính lạy Đức Thiên Tiên Quỳnh Hoa Mẫu Liễu Hạnh - Chế Thắng Hòa Diệu Đại Vương - Bà Chúa Tây Hồ.

Hương tử con là:................................................................
Ngụ tại:............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con đến Phủ Tây Hồ - nơi Mẫu Liễu Hạnh hiển linh giữa lòng Hà Nội, thành tâm kính lễ, dâng hương hoa.

Cúi xin Đức Mẫu Liễu Hạnh từ bi giáng lâm chứng giám lòng thành, ban phúc lộc cho hương tử con:
- Sức khỏe dồi dào, tinh thần an vui
- Gia đạo bình an, công việc hanh thông
- Tài lộc hanh thông (cầu tài) / Duyên phận tốt đẹp (cầu duyên)
- Con cháu khỏe mạnh, học hành thành đạt
- Bản mệnh được Mẫu che chở

Hương tử con xin hứa khi nguyện thành sẽ về tạ lễ, làm việc thiện.

Hương tử con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần, lễ 4 lễ)''',
      huongDanDoc: 'Phủ Tây Hồ là 1 trong 3 nơi thờ chính Mẫu Liễu Hạnh (cùng Phủ Dầy và Đền Sòng). Nổi tiếng cầu duyên cho người Hà Nội.',
      kiengKy: [
        'Không khấn xin điều ác',
        'Không khấn xin trúng số',
        'Phải tạ lễ khi nguyện thành',
      ],
      nguonThamKhao: 'Khảo sát Phủ Tây Hồ; Tín ngưỡng thờ Mẫu',
      doPhoBien: 93,
    ),

    VanKhan(
      id: 'vk_050',
      tenBai: 'Văn khấn cúng Phật tại nhà',
      phanLoai: 'chua',
      dipDung: ['Hàng ngày (gia đình theo Phật)', 'Mùng 1 - Rằm', 'Ngày vía Phật'],
      leVat: ['Hương, hoa tươi', 'Quả ngọt', 'Nước trong, trà', 'Bánh chay', 'Đèn dầu / nến'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Nam mô Bổn Sư Thích Ca Mâu Ni Phật! (3 lần)

Con kính lạy Mười phương Chư Phật.
Con kính lạy Đức Phật A Di Đà - giáo chủ Tây Phương Cực Lạc.
Con kính lạy Đức Bổn Sư Thích Ca Mâu Ni Phật.
Con kính lạy Đức Đại Từ Đại Bi Quan Thế Âm Bồ Tát.
Con kính lạy Đức Đại Hạnh Phổ Hiền Bồ Tát.
Con kính lạy Đức Đại Trí Văn Thù Sư Lợi Bồ Tát.
Con kính lạy Đức Đại Nguyện Địa Tạng Vương Bồ Tát.

Đệ tử con là:..................................................................
Ngụ tại:.........................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Đệ tử con thành tâm kính lễ Tam Bảo, dâng hương hoa lễ vật tại tư gia.

Đệ tử con nguyện:
- Quy y Phật, quy y Pháp, quy y Tăng
- Sống đời đạo đức, không sát sinh, không tà hạnh
- Tu tâm dưỡng tính, học hỏi Phật pháp
- Hồi hướng công đức cho:
  + Cha mẹ sống lâu trăm tuổi, khỏe mạnh
  + Cha mẹ đã khuất vãng sinh tịnh độ
  + Vợ chồng con cái hòa thuận, hạnh phúc
  + Tất cả chúng sinh an lạc

Cúi xin chư Phật, chư Bồ Tát từ bi gia hộ.

Nam mô A Di Đà Phật! (3 lần, lễ 3 lễ)''',
      huongDanDoc: 'Bàn thờ Phật đặt cao hơn bàn thờ gia tiên. Cúng Phật bằng đồ chay tuyệt đối. Hàng ngày thắp hương buổi sáng và tối.',
      kiengKy: [
        'Không đặt đồ mặn lên bàn thờ Phật',
        'Không đặt tượng Phật thấp hơn người',
        'Không quay tượng Phật vào nhà vệ sinh',
        'Bàn thờ Phật phải sạch sẽ',
      ],
      nguonThamKhao: 'Giáo lý nhà Phật; Văn khấn dân gian',
      doPhoBien: 88,
    ),

    VanKhan(
      id: 'vk_051',
      tenBai: 'Văn khấn cúng Tam Tai (giải hạn năm Tam Tai)',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Năm bị Tam Tai (3 năm liên tiếp)', 'Đầu năm âm lịch'],
      leVat: [
        'Hương, hoa tươi',
        'Mâm ngũ quả',
        'Bài vị Tam Tai',
        'Hình nhân thế mạng (giấy)',
        'Tiền vàng, áo giấy',
        'Bộ tam sên',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy chín phương Trời, mười phương Chư Phật.
Con kính lạy Đức Vua Cha Ngọc Hoàng Thượng Đế.
Con kính lạy Đức Thái Tuế Chí Đức Tôn Thần.
Con kính lạy ba vị Tam Tai cai quản năm:....
- Năm Thái Tuế:...
- Năm Tang Môn:...
- Năm Bệnh Phù:...

Gia chủ con là:..................................................................
Sinh năm:..................
Năm nay phạm Tam Tai năm thứ:.... (1, 2 hoặc 3)
Ngụ tại:.............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Gia chủ con biết năm nay phạm Tam Tai, lòng bất an. Nay thành tâm sửa biện hương hoa lễ vật, hình nhân thế mạng, kính dâng lên các Ngài.

Cúi xin các Ngài Tam Tai từ bi rủ lòng:
- Giải trừ tai ách 3 năm Tam Tai
- Tránh tang sự, bệnh tật, kiện tụng
- Cho con bình an qua 3 năm khó khăn
- Đại sự không gặp, tiểu sự không phiền
- Gia đạo yên ổn, công việc giữ được

Con xin hình nhân thế mạng - chịu thay cho con những tai ách trong năm.

Gia chủ con xin sống lương thiện, kiêng cử việc lớn (xây nhà, cưới hỏi, đầu tư lớn) trong năm Tam Tai.

Chúng con lễ bạc tâm thành, cúi xin chứng giám phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Tam Tai tính theo tam hợp tuổi: Thân-Tý-Thìn (TT năm Dần-Mão-Thìn), Tỵ-Dậu-Sửu (TT năm Hợi-Tý-Sửu), Dần-Ngọ-Tuất (TT năm Thân-Dậu-Tuất), Hợi-Mão-Mùi (TT năm Tỵ-Ngọ-Mùi). Nên nhờ thầy có uy tín làm lễ.',
      kiengKy: [
        'Không xây nhà, cưới hỏi, đầu tư lớn trong năm Tam Tai',
        'Không khoe khoang, gây thù chuốc oán',
        'Tránh đi xa, đặc biệt cuối năm',
        'Năm thứ 2 Tam Tai khó nhất - cẩn thận hơn',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 80,
    ),

    VanKhan(
      id: 'vk_052',
      tenBai: 'Văn khấn cúng Cắt Tiền Duyên',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Người gặp khó khăn về tình duyên do "duyên âm"'],
      leVat: [
        'Hương, hoa',
        'Mâm cỗ chay',
        'Áo giấy, tiền vàng',
        'Bài vị ghi tên "tiền duyên"',
        'Kéo nhỏ (biểu tượng "cắt")',
        'Sớ cắt tiền duyên',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Nam mô Đại từ Đại bi Quan Thế Âm Bồ Tát! (3 lần)
Nam mô Đại Nguyện Địa Tạng Vương Bồ Tát! (3 lần)

Con kính lạy chư Phật, chư vị Bồ Tát.
Con kính lạy Đức Mẫu Liễu Hạnh từ bi.
Con kính lạy chư vị Tổ tiên.

Gia chủ con là:..................................................................
Sinh ngày... tháng... năm...
Ngụ tại:.............................................................................

Hôm nay là ngày... tháng... năm... âm lịch.

Gia chủ con từ nhiều kiếp trước có thể đã kết duyên với một người (hoặc vong linh) ở cõi âm. Vì duyên cũ chưa giải, nên kiếp này tình duyên gặp nhiều trắc trở:
- Hay yêu nhầm người không phù hợp
- Mối tình tan vỡ liên tục không rõ lý do
- Đến tuổi mà chưa có nhân duyên
- Có cảm giác bị "ai đó" cản trở tình duyên

Hôm nay con thành tâm sám hối, cầu xin chư Phật, chư Bồ Tát và các vị tiền duyên từ bi rủ lòng:
- Cắt đứt duyên cũ giữa con và:....................... (Người tiền duyên - vô danh)
- Hồi hướng công đức cho vong linh tiền duyên được siêu thoát
- Cho con được giải thoát khỏi duyên cũ
- Mở duyên mới ở kiếp này
- Sớm gặp người có duyên phận tốt đẹp

Con xin cảm tạ tiền duyên đã đồng hành kiếp trước. Nay duyên đã hết, xin để mỗi người đi con đường riêng.

Gia chủ con lễ bạc tâm thành, cúi xin được giải thoát.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Lễ cắt tiền duyên nên nhờ chùa hoặc thầy có uy tín. KHÔNG tự ý làm tại nhà. Tâm thành sám hối là quan trọng nhất.',
      kiengKy: [
        'KHÔNG nhờ thầy không uy tín, lừa đảo',
        'Không phán xét, oán giận tiền duyên',
        'Sau khi cắt phải sống tốt, mở lòng yêu thương',
        'Không hứa hẹn không giữ',
      ],
      nguonThamKhao: 'Văn hóa dân gian Việt Nam (lưu ý: nên đến chùa nhờ tăng ni hướng dẫn)',
      doPhoBien: 65,
    ),

    VanKhan(
      id: 'vk_053',
      tenBai: 'Văn khấn cúng tạ ơn cuối năm',
      phanLoai: 'gia_tien',
      dipDung: ['Cuối tháng Chạp (sau 23 Chạp, trước Tất Niên)'],
      leVat: ['Mâm cỗ chay/mặn', 'Hoa quả, hương đèn', 'Trầu cau, rượu, vàng mã'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy chín phương Trời, mười phương Chư Phật.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy ngài Bản cảnh Thành Hoàng, Bản gia Táo quân.
Con kính lạy Tổ tiên nội ngoại.

Gia chủ con là:..................................................................
Ngụ tại:.............................................................................

Hôm nay là ngày... tháng Chạp năm... âm lịch.

Năm cũ sắp qua, năm mới sắp đến. Gia chủ con thành tâm sửa biện hương hoa lễ vật để tạ ơn:

Tạ ơn Trời Đất:
- Đã cho mưa thuận gió hòa
- Cho mùa màng tốt tươi
- Cho cuộc sống bình an

Tạ ơn các vị Thần Linh:
- Thành Hoàng, Thổ Công, Táo Quân
- Thần Tài (nếu kinh doanh)
- Đã phù hộ trong năm qua

Tạ ơn Tổ tiên:
- Đã che chở cho con cháu
- Đã ban phúc đức gia đình
- Đã cho con cháu khỏe mạnh

Kiểm điểm trong năm qua:
- Con đã làm được:....................... (việc thiện)
- Con còn thiếu sót:................. (sám hối)

Năm mới sắp đến, con nguyện:
- Tiếp tục sống lương thiện
- Hiếu thảo với cha mẹ
- Tốt với anh em, bạn bè
- Làm tròn bổn phận với gia đình - xã hội

Cúi xin các Ngài tiếp tục phù hộ độ trì cho gia đạo bình an, năm mới vạn sự cát tường.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Lễ tạ ơn cuối năm là dịp nhìn lại năm cũ, biết ơn các đấng đã phù hộ. Tâm thành biết ơn là quan trọng nhất.',
      kiengKy: ['Không cau có, oán trách năm cũ', 'Tâm phải biết ơn'],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam',
      doPhoBien: 75,
    ),

    VanKhan(
      id: 'vk_054',
      tenBai: 'Văn khấn cúng Sao Hạn theo tháng',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Theo ngày của từng sao (riêng theo lịch)'],
      leVat: ['Đèn nến (số lượng theo sao)', 'Hương, hoa', 'Mâm quả', 'Bài vị', 'Tiền vàng'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)

Con kính lạy chín phương Trời, mười phương Chư Phật.
Con kính lạy Đức Vua Cha Ngọc Hoàng Thượng Đế.
Con kính lạy chư vị Tinh Quân:
- Mặt Trời Thái Dương (Sao Thái Dương - ngày 27 âm)
- Mặt Trăng Thái Âm (Sao Thái Âm - ngày 26 âm)
- Sao Mộc Đức (ngày 25 âm)
- Sao Vân Hớn (ngày 29 âm)
- Sao Thổ Tú (ngày 19 âm)
- Sao Thái Bạch (ngày 15 âm)
- Sao Thủy Diệu (ngày 21 âm)
- Sao La Hầu (ngày 8 âm)
- Sao Kế Đô (ngày 18 âm)

Gia chủ con là:..................................................................
Sinh năm:..................
Năm nay sao chiếu mệnh là:.................. (1 trong 9 sao trên)
Ngụ tại:.............................................................................

Hôm nay là ngày... (ngày tương ứng với sao) tháng... năm... âm lịch.

Gia chủ con thành tâm sửa biện hương hoa lễ vật, thắp.... đèn (số đèn theo sao), kính dâng lên Ngài Tinh Quân:.....

Cúi xin Ngài Tinh Quân:..... rủ lòng từ bi:
- Sao tốt thì tăng thêm phúc lộc
- Sao xấu thì giải trừ tai ách
- Bệnh tật tiêu trừ, gia đạo bình an
- Công việc hanh thông, tâm thân thanh tịnh

Con xin sám hối lỗi lầm, nguyện làm việc thiện.

Gia chủ con lễ bạc tâm thành, cúi xin chứng giám phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Mỗi sao cúng vào ngày riêng trong tháng. Số đèn: La Hầu 9, Kế Đô 21, Thái Bạch 8, Thổ Tú 5, Thái Dương 12, Thái Âm 7, Mộc Đức 20, Thủy Diệu 7, Vân Hớn 15.',
      kiengKy: [
        'Cúng đúng ngày sao - không cúng nhầm',
        'Sống tốt sau khi cúng',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 70,
    ),

    VanKhan(
      id: 'vk_055',
      tenBai: 'Văn khấn Trình Đồng Mở Phủ (sơ lược)',
      phanLoai: 'tu_phu',
      dipDung: ['Người có "căn đồng" - được Mẫu chọn để hầu đồng'],
      leVat: [
        'Lễ vật rất nhiều - cần thầy đồng hướng dẫn',
        'Mâm lễ 4 phủ (đỏ - xanh - trắng - vàng)',
        'Áo lễ 4 phủ',
        'Vàng mã đầy đủ 4 phủ',
        'Sớ trình đồng',
        '...rất chi tiết, cần có thủ nhang/đồng thầy chuyên môn',
      ],
      noiDung: '''⚠️ LƯU Ý QUAN TRỌNG:

Nghi lễ Trình Đồng Mở Phủ là nghi lễ ĐẶC BIỆT của Đạo Mẫu Tứ Phủ, chỉ dành cho người có "căn đồng" thật sự. KHÔNG nên tự ý làm.

Quy trình tổng quan:
1. Người có căn đồng được Mẫu "gọi" qua các biểu hiện (ốm đau không rõ lý do, mơ thấy Mẫu...)
2. Tìm đồng thầy có uy tín - phải tin tưởng được
3. Đồng thầy "xem căn số" - xác định Mẫu nào chọn
4. Chuẩn bị lễ Trình Đồng (rất tốn kém)
5. Làm lễ Mở Phủ - chính thức trở thành đồng nhân
6. Học hầu đồng dưới sự hướng dẫn của đồng thầy

Văn khấn TRÌNH ĐỒNG (mẫu sơ lược):

Nam mô A Di Đà Phật! (3 lần)

Con kính lạy Đức Vua Cha Ngọc Hoàng Thượng Đế.
Con kính lạy Tam Tòa Thánh Mẫu, Tứ Phủ Vạn Linh.
Con kính lạy Tứ Phủ Công Đồng - Năm Tòa Quan Lớn - 12 Chầu Bà - 10 Hoàng - 12 Cô - 4 Cậu.

Hương tử con là:..................................................................
Sinh năm:.................. Ngụ tại:..........................................

Hôm nay là ngày... tháng... năm... âm lịch.

Hương tử con vì có căn đồng số mệnh, nay được Đức Mẫu... (Mẫu nào chọn) gọi về làm con của Mẫu, đứng dưới lá cờ Tứ Phủ.

Hôm nay hương tử con xin được TRÌNH ĐỒNG MỞ PHỦ tại đền:.... do đồng thầy:.... chứng đàn.

Cúi xin Tam Tòa Thánh Mẫu và chư vị Tứ Phủ:
- Chứng giám lòng thành của hương tử
- Cho hương tử được làm con của Mẫu
- Hướng dẫn hương tử trên con đường tu hành Đạo Mẫu
- Bản mệnh được Mẫu che chở
- Sống xứng đáng với danh xưng đồng nhân

Hương tử con nguyện:
- Hầu Mẫu trọn đời, không bỏ giữa chừng
- Sống đời lương thiện, không trục lợi từ Đạo Mẫu
- Hướng dẫn người khác hiểu đúng về tín ngưỡng

Hương tử con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'QUAN TRỌNG: Không tự ý mở phủ. Phải gặp đồng thầy có uy tín, làm lễ chính thức. Trình đồng là chuyện cả đời - không phải để khoe khoang hay kiếm tiền.',
      kiengKy: [
        '⚠️ TUYỆT ĐỐI không nhờ đồng thầy giả mạo, lừa đảo',
        'Không mở phủ chỉ vì người khác mở',
        'Không trục lợi từ việc hầu đồng',
        'Phải tu tâm dưỡng tính - không phản bội Mẫu',
        'Tốn kém - cần chuẩn bị kỹ về tài chính',
      ],
      nguonThamKhao: 'Tín ngưỡng thờ Mẫu Tứ Phủ - Ngô Đức Thịnh; Cần học từ đồng thầy có chuyên môn',
      doPhoBien: 50,
    ),

    VanKhan(
      id: 'vk_056',
      tenBai: 'Văn khấn lễ Hằng Thuận (đám cưới tại chùa)',
      phanLoai: 'nghi_le_dac_biet',
      dipDung: ['Đám cưới Phật tử tại chùa'],
      leVat: ['Hoa cô dâu', 'Mâm quả ngọt', 'Hương đèn', 'Bánh phu thê', 'Trầu cau (cặp)'],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Nam mô Bổn Sư Thích Ca Mâu Ni Phật! (3 lần)

Con kính lạy Đức Phật Thích Ca Mâu Ni.
Con kính lạy chư vị Bồ Tát, chư Hiền Thánh Tăng.
Con kính lạy chư vị Tổ tiên hai họ.

Vợ chồng chúng con:
Chú rể:............................................. Tuổi:..................
Cô dâu:............................................. Tuổi:..................

Hôm nay là ngày... tháng... năm... âm lịch - ngày lành tháng tốt.

Vợ chồng chúng con thành tâm đến cửa chùa, dưới sự chứng minh của chư Tăng, làm lễ Hằng Thuận để chính thức nên duyên vợ chồng theo nghi thức Phật giáo.

Chúng con thề nguyện trước Tam Bảo:
1. Sống chung thủy, yêu thương nhau trọn đời
2. Cùng nhau tu tâm dưỡng tính, hướng về chánh pháp
3. Hiếu thảo với cha mẹ hai bên
4. Nuôi dạy con cái thành người tử tế
5. Không sân hận, biết tha thứ, biết lắng nghe
6. Cùng nhau vượt qua mọi khó khăn của cuộc đời
7. Khi có khó khăn sẽ quay về cửa Phật xin chỉ dạy

Cúi xin Tam Bảo từ bi chứng minh, gia hộ cho:
- Vợ chồng con hạnh phúc, hòa thuận trọn đời
- Sớm có con cháu khỏe mạnh, ngoan ngoãn
- Sự nghiệp hai vợ chồng thuận lợi
- Gia đình hai bên hòa hợp, vui vẻ
- Tránh xa thị phi, ác duyên

Chúng con lễ bạc tâm thành, cúi xin chứng minh.

Nam mô A Di Đà Phật! (3 lần, lễ 3 lễ)''',
      huongDanDoc: 'Lễ Hằng Thuận là đám cưới Phật tử - tổ chức tại chùa, có sư chứng minh. Cô dâu chú rể cùng quỳ trước Phật thề nguyện. Văn minh, ý nghĩa.',
      kiengKy: [
        'Lễ chay tuyệt đối',
        'Trang phục trang nhã (áo dài, không váy ngắn)',
        'Không pháo, không nhạc ồn ào tại chùa',
        'Tôn trọng không gian chùa',
      ],
      nguonThamKhao: 'Giáo hội Phật giáo Việt Nam',
      doPhoBien: 78,
    ),
    VanKhan(
      id: 'vk_057',
      tenBai: 'Văn khấn lễ Điền Hoàn Địa Mạch (Bồi hoàn Long Mạch)',
      phanLoai: 'khoa_nghi',
      dipDung: ['Lễ bồi hoàn địa mạch', 'Lễ tạ đất cuối năm', 'Lễ hoàn thổ sau xây dựng'],
      leVat: [
        'Hương, đăng, hoa, trà, quả',
        'Mâm lễ mặn hoặc chay (thường cúng xôi gà)',
        'Vàng mã cúng Thần linh thổ địa',
        'Bột bồi hoàn long mạch hoặc cát ngũ sắc',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Đức U minh Giáo chủ Địa Tạng Vương Bồ Tát.
Con kính lạy Đức Hoàng thiên Hậu Thổ chư vị Tôn thần.
Con kính lạy các Ngài Ngũ phương, Ngũ đế, Ngũ nhạc thánh đế, Nhị thập thái khí thần quan, Địa mạch thần quan, Thanh Long Bạch Hổ, chư vị thổ thần cùng quyến thuộc.
Con kính lạy các ngài Kim Niên Đương cai Tôn thần, Bản cảnh Thành hoàng Tôn thần và các vị thần minh cai quản trong khu vực này.

Gia chủ con là:.........................................................................
Ngụ tại:....................................................................................

Hôm nay là ngày...... tháng...... năm...... âm lịch.
Gia chủ con thành tâm sắm sửa hương hoa lễ vật, thiết lập hương án trước ban tiền dâng lên các đấng tôn thần, cầu xin được bồi hoàn địa mạch.

Gia chủ con có lời thưa rằng: Bởi vì trước đây, trong quá trình sinh sống, xây dựng dựng nhà cửa hoặc đào xới đất cát, vô tình làm tổn thương đến Long Mạch, mạo phạm thần uy, ảnh hưởng khí mạch đất đai khu vực này. 

Nay chúng con thành tâm thiết lễ sám hối, dâng lên lễ vật hương đăng kim ngân tài bảo cùng ngũ hành thổ linh tôn vật, cầu xin chư vị Thần linh chứng giám tâm thành, gia ân xá tội, phục hồi địa mạch, an định long thần.

Cúi xin phù hộ cho phong thổ an hoà, long mạch hưng vượng, xua đuổi tà khí, gia đạo hưng thịnh, mọi người trong gia đình được mạnh khỏe, tai qua nạn khỏi, tài lộc hanh thông, vạn sự cát tường.

Chúng con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần, vái 3 vái)''',
      huongDanDoc: 'Đọc với tâm thế trang nghiêm, thành kính. Thắp hương cúng trước cửa hoặc tại nơi mạch đất bị tác động.',
      kiengKy: [
        'Không cúng đồ ôi thiu, héo úa',
        'Hạn chế ồn ào đi lại trong lúc làm lễ',
        'Tránh để thú nuôi phóng uế gần khu vực cúng',
      ],
      nguonThamKhao: 'Văn khấn cổ truyền Việt Nam - Trương Thìn',
      doPhoBien: 85,
    ),
    VanKhan(
      id: 'vk_058',
      tenBai: 'Văn khấn lễ Trấn Trạch trừ tà, an gia cát khánh',
      phanLoai: 'khoa_nghi',
      dipDung: ['Lễ Trấn Trạch', 'Khi dọn về nhà mới trạch khí bất ổn', 'Lễ cúng trừ tà khí'],
      leVat: [
        'Hương, nến, hoa tươi, quả tươi',
        'Mâm cúng mặn xôi gà hoặc chân giò luộc',
        'Gạo, muối (dùng rắc góc nhà)',
        'Vật phẩm trấn trạch (gương bát quái, bùa trấn trạch nếu có)',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Con lạy chín phương Trời, mười phương chư Phật, chư Phật mười phương.
Con kính lạy Hoàng thiên, Hậu thổ chư vị Tôn thần.
Con kính lạy Huyền Thiên Trấn Vũ Bản Tôn Đại Đế.
Con kính lạy Ngũ Phương Ngũ Đế Long Thần, Đông Trù Tư Mệnh Táo Phủ Thần Quân, Bản thổ Địa Mạch Thần Quan, chư vị Thổ Công Thổ Địa thần kỳ cai quản nơi này.

Gia chủ chúng con là:..................................................................
Ngụ tại:....................................................................................

Hôm nay ngày...... tháng...... năm...... âm lịch.
Gia chủ con thành tâm sắm sửa hương hoa trà quả, kim ngân lễ vật, thiết lập hương án trấn trạch an gia dâng lên trước án các vị Tôn Thần.

Kính trình chư vị minh thần: Ngôi nhà chúng con vừa hoàn tất tân cơ/hoặc cư ngụ bấy lâu nay. Cầu xin chư vị linh thần ngự tọa an vị, hiển linh chứng giám lòng thành, cho phép chúng con được thực hiện nghi thức trấn trạch an gia, xua đuổi tà ma, bài trừ chướng khí, tẩy tịnh dương cơ.

Cầu xin chư vị Tôn Thần từ bi che chở:
- Trấn trạch an bài, gia đạo hưng thịnh.
- Tà khí tiêu tan, cát tinh chiếu lâm.
- Mọi người khỏe mạnh, nhân khẩu bình an, bệnh tật tiêu trừ.
- Tài lộc hanh thông, công thành danh toại.

Gạo muối sau lễ xin được rắc bốn góc đất để thanh tẩy tà ma cát bụi.

Gia đình chúng con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần, vái 3 vái)''',
      huongDanDoc: 'Đọc to, rõ ràng, uy nghiêm. Sau khi khấn xong, hóa sớ hóa vàng, lấy gạo muối rắc từ trong nhà ra ngoài và quanh bốn góc tường.',
      kiengKy: [
        'Người cúng phải tắm rửa sạch sẽ, trang phục nghiêm trang trước khi làm lễ',
        'Không cúng vật phẩm giả (trừ vàng mã)',
      ],
      nguonThamKhao: 'Chư khoa thông dụng - Khoa Trấn Trạch',
      doPhoBien: 80,
    ),
    VanKhan(
      id: 'vk_059',
      tenBai: 'Văn khấn trước khi Cải Táng (Xin phép động mộ tại huyệt cũ)',
      phanLoai: 'khoa_nghi',
      dipDung: ['Lễ cải táng (bốc mộ)', 'Ngày mở nắp mộ cũ'],
      leVat: [
        'Hương hoa oản quả, trầu cau',
        'Mâm xôi gà, rượu, nước',
        'Vàng tiền giấy thế mạng',
        'Giấy sớ Cải Táng',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Đức Địa Tạng Vương Bồ Tát cứu độ chúng sinh.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn Thần.
Con kính lạy các ngài Bản xứ Thần Linh Thổ Địa, Sơn Thần Long Mạch Tôn Thần cai quản khu vực nghĩa trang này.

Gia chủ con là:.........................................................................
Ngụ tại:....................................................................................

Hôm nay ngày...... tháng...... năm...... âm lịch.
Gia đình chúng con thành tâm sắm sửa hương hoa trà quả, kim ngân tài bảo dâng lên trước án các vị Tôn Thần.

Kính lạy các vị linh thần: Nhân ngày lành tháng tốt, tiết trời thuận hòa, gia quyến chúng con xin phép được khởi công cải táng, di dời mộ phần của vong linh tổ tiên/người thân là hương linh:...................................................... mất ngày...... tháng...... năm...... đang an táng tại khu vực này.

Kính xin chư vị Thần linh thương xót chứng giám, khai thông mạch đất, hộ vệ thần linh cho việc di dời cát táng được hanh thông suôn sẻ, mẹ tròn con vuông, không gặp chướng trở.

Gia chủ con lại kính xin hương linh người đã khuất hoan hỷ chứng tri lòng hiếu thảo của con cháu, chuyển nơi an nghỉ sang cát địa mới yên ấm thuận lợi.

Chúng con lễ bạc tâm thành, trước án kính lễ, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần)''',
      huongDanDoc: 'Đọc khấn tại khu mộ cũ trước giờ động đất bốc mộ (thường thực hiện ban đêm hoặc rạng sáng). Đọc xong hóa vàng tạ ơn Thổ thần.',
      kiengKy: [
        'Người cúng phải là trưởng nam hoặc người đại diện hợp tuổi vong linh',
        'Không làm lễ động mộ vào những ngày đại kỵ phá mộ',
      ],
      nguonThamKhao: 'Việt Nam phong tục - Phan Kế Bính',
      doPhoBien: 90,
    ),
    VanKhan(
      id: 'vk_060',
      tenBai: 'Văn khấn lúc Hạ Huyệt Cải Táng (Tại huyệt mới)',
      phanLoai: 'khoa_nghi',
      dipDung: ['Lễ đặt tiểu quách xuống huyệt mộ mới'],
      leVat: [
        'Hương hoa oản quả, trầu cau',
        'Chén rượu, chén nước sạch',
        'Tiền vàng tạ thần linh tại nơi đặt mộ mới',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Con lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Đức Địa Tạng Vương Bồ Tát.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn Thần.
Con kính lạy Bản xứ Thần Linh Thổ Địa, Sơn Thần Long Mạch cai quản nơi đất mới này.

Gia chủ con là:.........................................................................
Ngụ tại:....................................................................................

Hôm nay ngày...... tháng...... năm...... âm lịch.
Chúng con thành tâm sắm sửa lễ vật hương đăng hoa quả dâng lên trước án minh thần.

Kính xin chư vị Sơn Thần Thổ Địa chứng giám: Nay gia quyến chúng con cải táng hạ huyệt phần mộ hương linh:................................................ về đặt tại khu đất này. Thiết nghĩ đất lành chim đậu, âm trạch yên ấm thì dương cơ mới vững bền.

Cúi xin các Ngài chấp thuận cho hương linh chúng con được an vị nhập trạch nơi cát địa, được long mạch che chở, thần linh hộ trì. Phù hộ cho hương linh sớm siêu sinh cực lạc, phù trì hộ độ cho con cháu gia quyến mạnh khỏe, gia tộc hưng hựu cát tường.

Chúng con kính dâng lễ bạc, cúi xin chư vị linh thần thụ hưởng chứng giám.

Nam mô A Di Đà Phật! (3 lần, vái 3 vái)''',
      huongDanDoc: 'Đọc khấn khi chuẩn bị đặt tiểu quách xuống huyệt mộ mới. Đọc xong lấp đất, thắp hương và hóa vàng.',
      kiengKy: [
        'Tránh để ánh sáng mặt trời chiếu trực tiếp vào xương cốt (phải che ô/dù hoặc làm ban đêm)',
        'Không lấp đất quá vội vã',
      ],
      nguonThamKhao: 'Việt Nam phong tục - Phan Kế Bính',
      doPhoBien: 88,
    ),
    VanKhan(
      id: 'vk_061',
      tenBai: 'Văn khấn lễ Chung Thất (Cúng 49 ngày cho người mới mất)',
      phanLoai: 'khoa_nghi',
      dipDung: ['Lễ cúng 49 ngày', 'Ngày chung thất'],
      leVat: [
        'Hương đăng trà quả, hoa tươi',
        'Mâm cơm cúng (chay hoặc mặn tùy gia đình)',
        'Tiền vàng mã, quần áo, đồ dùng cho người âm',
        'Sớ cúng Chung Thất',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Con kính lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy Đức Phật Bổn Sư Thích Ca Mâu Ni, Đức Phật A Di Đà giáo chủ Tây Phương Cực Lạc.
Con kính lạy Đại từ đại bi Tầm thanh cứu khổ cứu nạn Quan Thế Âm Bồ Tát, Đại nguyện Địa Tạng Vương Bồ Tát.
Con kính lạy chư vị Tôn Thần, Thập điện Diêm Vương Minh Ty.

Hôm nay là ngày...... tháng...... năm...... âm lịch.
Là ngày lễ Chung Thất (49 ngày) cho hương linh:...................................
Mất ngày...... tháng...... năm...... âm lịch.

Hiếu tử / Chúng con là:.............................................................
Ngụ tại:....................................................................................

Thay mặt gia quyến, chúng con sắm sửa mâm cơm kính dâng hương hoa trà quả trà nước dâng lên án tiền. 

Kính dâng chư Phật, chư Bồ Tát chứng giám tiếp dẫn hương linh vong nhân sớm lánh xa đường dữ, siêu thăng tịnh độ, vãng sinh về Tây Phương Cực Lạc thế giới.

Kính lạy chư vị thần quan diêm vương đại xá tội khiên, mở rộng cửa từ bi cho hương linh được tiêu trừ chướng nghiệp, thụ hưởng lễ vật lòng thành của con cháu quyến thuộc hồi hướng.

Kính nguyện hương linh được an nhàn âm cảnh, hộ độ độ trì cho gia đình con cháu luôn được hòa thuận, bình an khỏe mạnh, công thành danh toại.

Chúng con lễ bạc tâm thành, cúi xin được phù hộ độ trì.

Nam mô A Di Đà Phật! (3 lần, vái 3 vái)''',
      huongDanDoc: 'Đọc trước bàn thờ vong (hoặc trước bàn thờ Phật nếu cúng tại chùa). Đọc giọng trầm ấm, thành tâm hướng linh hồn.',
      kiengKy: [
        'Nên hạn chế sát sinh trong thời gian này, cúng đồ chay là tốt nhất để tích đức cho vong linh',
        'Không khóc lóc quá nhiều làm vong luyến tiếc trần gian khó siêu thoát',
      ],
      nguonThamKhao: 'Nghi lễ thờ cúng gia tiên cổ truyền',
      doPhoBien: 95,
    ),
    VanKhan(
      id: 'vk_062',
      tenBai: 'Văn khấn lễ Bách Nhật (Cúng 100 ngày cho người mới mất)',
      phanLoai: 'khoa_nghi',
      dipDung: ['Lễ cúng 100 ngày', 'Ngày Bách Nhật'],
      leVat: [
        'Hương hoa oản quả, trà, nước',
        'Mâm cơm cúng đầy đủ tinh khiết',
        'Đồ mã cúng vong linh',
        'Sớ cúng Bách Nhật',
      ],
      noiDung: '''Nam mô A Di Đà Phật! (3 lần)
Con kính lạy chín phương Trời, mười phương Chư Phật, Chư Phật mười phương.
Con kính lạy chư Phật, chư Bồ Tát, chư Hiền Thánh Tăng.
Con kính lạy Hoàng Thiên Hậu Thổ chư vị Tôn Thần.
Con kính lạy các ngài Thần quan cai quản minh giới.

Hôm nay là ngày...... tháng...... năm...... âm lịch.
Tròn ngày Bách Nhật (100 ngày) của hương linh:...................................
Tạ thế ngày...... tháng...... năm...... âm lịch.

Hiếu tử / Gia quyến con là:...........................................................
Ngụ tại:....................................................................................

Nhân ngày Bách Nhật tốt lành, chúng con sắm sửa hương hoa đăng trà oản quả, kim ngân lễ vật thiết lập đàn cúng tạ vong trước hương án linh tiền.

Cầu xin chư vị linh thần tạ vong linh được định lực kiên cố, vứt bỏ ưu phiền cõi trần, siêu sinh tịnh độ. Cầu xin chư vị Tôn Thần xá tội cho hương linh khỏi chốn u đồ đọa đày.

Kính xin hương linh hoan hỷ thụ nhận lễ vật, chứng giám tấm lòng hiếu thảo của con cháu, phù hộ độ trì cho gia quyến trong ngoài thuận hòa cát tường, nhân khang vật thịnh.

Chúng con lễ bạc tâm thành trước án kính lễ, cúi xin chứng giám.

Nam mô A Di Đà Phật! (3 lần, vái 3 vái)''',
      huongDanDoc: 'Đọc tại bàn thờ vong trong nhà. Thắp 3 nén hương cúng trước khi đọc khấn.',
      kiengKy: [
        'Tránh cúng thức ăn ôi thiu',
        'Tập trung cúng bái thành tâm, không làm lễ sơ sài',
      ],
      nguonThamKhao: 'Nghi lễ thờ cúng gia tiên cổ truyền',
      doPhoBien: 92,
    ),
  ];
}
