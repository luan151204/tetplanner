import 'dish.dart';

// Defines 18 Mock dishes for Tet Meal Planner
final List<Dish> mockTetDishes = [
  Dish(
    id: 'dish_1',
    name: 'Bánh Chưng',
    image: 'assets/images/banhchung.webp',
    description: 'Món bánh truyền thống không thể thiếu trong ngày Tết.',
    ingredients: ['1kg Gạo nếp', '300g Đậu xanh', '500g Thịt ba chỉ', '1 bó Lá dong', '1 cuộn Lạt giang'],
    steps: [
      'Ngâm gạo nếp và đậu xanh qua đêm cho mềm.',
      'Thái thịt ba chỉ thành miếng vừa, ướp với gia vị (tiêu, muối, hành).',
      'Rửa sạch lá dong, lau khô.',
      'Cho gạo nếp, đậu xanh, thịt bắp chỉ vào gói bằng lá dong.',
      'Luộc bánh trong nồi ngập nước khoảng 10-12 tiếng.'
    ],
  ),
  Dish(
    id: 'dish_2',
    name: 'Thịt Kho Hột Vịt',
    image: 'assets/images/Vietnamese-Caramelized-Pork-Belly-Thit-Kho-Tau.jpg',
    description: 'Thịt heo kho với trứng đậm đà đưa cơm.',
    ingredients: ['1kg Thịt ba chỉ', '10 quả Trứng vịt', '1 quả Dừa tươi', '2 thìa Nước mắm', '1 thìa Đường', '1 củ Tỏi'],
    steps: [
      'Thái thịt miếng to, ướp tỏi, nước mắm trong 1 tiếng.',
      'Luộc chín trứng vịt, bóc vỏ.',
      'Đun nước màu, cho thịt vào xào săn rồi đổ nước dừa.',
      'Kho riu riu 1 tiếng sau đó cho trứng vào kho mềm.'
    ],
  ),
  Dish(
    id: 'dish_3',
    name: 'Gà Luộc',
    image: 'assets/images/galuoc.webp',
    description: 'Gà luộc vàng ươm thường dùng để cúng tổ tiên.',
    ingredients: ['1 con Gà ta', '2 củ Hành khô', '1 nhánh Gừng', '1 thìa Muối', '1 thìa Nước mắm'],
    steps: [
      'Làm sạch gà bằng muối và gừng.',
      'Cho gà vào nồi nước lạnh, ngập mặt gà, thêm gừng và hành củ đập dập.',
      'Đun sôi rồi vặn lửa nhỏ, luộc trong 20-30 phút.',
      'Vớt gà ra, ngâm nước đá lạnh để da giòn rồi chặt miếng vừa ăn.'
    ],
  ),
  Dish(
    id: 'dish_4',
    name: 'Canh Khổ Qua Nhồi Thịt',
    image: 'assets/images/bi-quyet-nau-canh-kho-qua-don-thit-khong-bao-gio-bi-dang-202107301211370247.jpg',
    description: 'Món canh mang ý nghĩa cái "khổ" sẽ "qua" đi.',
    ingredients: ['4 trái Khổ qua lớn', '300g Thịt băm', '50g Nấm mèo', '50g Miến', '1 thìa Bột nêm'],
    steps: [
      'Khổ qua cắt một đường dọc bỏ ruột.',
      'Trộn thịt băm, nấm mèo, miến với gia vị.',
      'Nhồi nhân thịt vào trong khổ qua sao cho chặt.',
      'Hầm trong nước xương đến khi khổ qua mềm.'
    ],
  ),
  Dish(
    id: 'dish_5',
    name: 'Dưa Hành',
    image: 'assets/images/duahanh.webp',
    description: 'Hành muối giòn ngon, chua chua chua ngọt ngọt.',
    ingredients: ['1kg Hành củ', '2 thìa Đường', '2 thìa Muối', '500ml Giấm ngon'],
    steps: [
      'Ngâm hành trong nước vo gạo qua đêm, cắt bỏ rễ và bóc vỏ.',
      'Đun sôi hỗn hợp nước pha muối, đường, giấm rồi để thật nguội.',
      'Cho hành vào lọ thủy tinh, đổ ngập nước muối, đậy kín trong 3-4 ngày.'
    ],
  ),
  Dish(
    id: 'dish_6',
    name: 'Xôi Gấc',
    image: 'assets/images/xoigac.webp',
    description: 'Xôi gấc màu đỏ tượng trưng cho sự may mắn.',
    ingredients: ['1kg Gạo nếp', '1 quả Gấc chín', '3 thìa Đường', '100ml Cốt dừa', '1 thìa Rượu trắng'],
    steps: [
      'Ngâm nếp qua đêm, để ráo.',
      'Bổ gấc, lấy ruột bóp với chút rượu trắng để lên màu.',
      'Trộn gấc với nếp, cho vào chõ đồ chín.',
      'Thêm chút cốt dừa và đường lúc xôi vừa chín tới.'
    ],
  ),
  Dish(
    id: 'dish_7',
    name: 'Nem Rán',
    image: 'assets/images/nemran.webp',
    description: 'Nem rán giòn rụm, vỏ mỏng nhân thịt thơm phức.',
    ingredients: ['300g Thịt băm', '50g Miến', '50g Mộc nhĩ', '2 quả Trứng gà', '1 gói Bánh đa nem'],
    steps: [
      'Sơ chế mộc nhĩ, miến rồi băm nhỏ trộn với thịt, trứng gà.',
      'Gói nhân vào bánh đa nem cuộn tròn gọn gàng.',
      'Chiên nem ngập dầu ở lửa vừa cho tới khi vàng giòn.'
    ],
  ),
  Dish(
    id: 'dish_8',
    name: 'Chả Lụa',
    image: 'assets/images/chalua.webp',
    description: 'Giò lụa thơm dai, cắt miếng hoa đẹp mắt.',
    ingredients: ['1kg Thịt heo nạc dăm', '1 thìa Nước mắm', '1 bó Lá chuối'],
    steps: [
      'Xay nhuyễn thịt nạc nhiều lần sao cho thật mịn dẻo.',
      'Nêm nước mắm tiêu rồi gói chặt tay bằng lá chuối.',
      'Luộc chín trong khoảng 45 phút rồi vớt ra để nguội.'
    ],
  ),
  Dish(
    id: 'dish_9',
    name: 'Giò Thủ',
    image: 'assets/images/giothu.webp',
    description: 'Giò xào tai heo sần sật bùi béo dẻo thơm.',
    ingredients: ['500g Tai heo', '300g Lưỡi heo', '50g Nấm hương', '50g Mộc nhĩ', '1 thìa Nước mắm', '1 thìa Hạt tiêu'],
    steps: [
      'Làm sạch thịt, thái mỏng, luộc sơ.',
      'Xào săn thịt cùng nấm nhĩ, nêm nhiều hạt tiêu và mắm mặn.',
      'Cho hỗn hợp thịt xào lúc đang nóng vào khuôn giò, nén thật chặt.',
      'Để tủ lạnh vài tiếng cho giò keo lại rồi cắt khoanh.'
    ],
  ),
  Dish(
    id: 'dish_10',
    name: 'Nem Chua',
    image: 'assets/images/nemchua.webp',
    description: 'Nem chua Thanh Hóa cay nồng mùi tỏi ớt.',
    ingredients: ['500g Thịt heo nạc', '200g Bì heo thái sợi', '50g Thính gạo', '1 củ Tỏi', '2 quả Ớt', '1 bó Lá chuối'],
    steps: [
      'Xay nhuyễn thịt heo (không đảo nhiệt).',
      'Trộn thịt, bì heo dai, thính gạo, nêm tỏi ớt.',
      'Gói nem lót kèm 1 lá đinh lăng hoặc lá ổi, ủ trong vài ngày cho lên men.'
    ],
  ),
  Dish(
    id: 'dish_11',
    name: 'Bánh Tét',
    image: 'assets/images/banhtet.webp',
    description: 'Bánh Tết phổ biến miền Nam gói bằng lá chuối.',
    ingredients: ['1kg Gạo nếp', '300g Đậu xanh', '300g Thịt mỡ', '1 bó Lá chuối'],
    steps: [
      'Chuẩn bị nếp, nhân đậu xanh và mỡ dải.',
      'Gói thành đòn trụ dài, kín bằng lá chuối và buộc lạt sáu nút.',
      'Luộc dền trong lửa râm khoảng 10-12 tiếng.'
    ],
  ),
  Dish(
    id: 'dish_12',
    name: 'Thịt Đông',
    image: 'assets/images/thitdong.webp',
    description: 'Món thịt đông lạnh truyền thống miền Bắc.',
    ingredients: ['500g Thịt chân giò', '300g Tai heo', '50g Nấm hương', '50g Mộc nhĩ', '1 thìa Nước mắm', '1 thìa Tiêu'],
    steps: [
      'Thái nhỏ chân giò và tai heo.',
      'Xào săn với mộc nhĩ nấm hương, thêm chút nước mắm.',
      'Hầm lửa nhỏ liu riu tới khi thật mềm.',
      'Đổ ra bát con, để tủ lạnh cho đông lại tạo lớp thạch sương sa.'
    ],
  ),
  Dish(
    id: 'dish_13',
    name: 'Canh Măng Hầm Xương',
    image: 'assets/images/canhmanghamxuong.webp',
    description: 'Bát canh măng móng giò đậm vị ngày Tết.',
    ingredients: ['300g Măng khô', '500g Móng giò', '1 mớ Hành ngò'],
    steps: [
      'Ngâm và luộc măng khô nhiều lần cho bớt đắng ngai ngái, thái sợi vừa.',
      'Ninh móng giò cho ra chất ngọt tiết.',
      'Cho măng xào qua với hành mỡ, thả vào nồi nước móng giò ninh mềm nhừ.'
    ],
  ),
  Dish(
    id: 'dish_14',
    name: 'Cá Trắm Kho Riềng',
    image: 'assets/images/catramkhorieng.webp',
    description: 'Cá kho riềng mặn ngọt ăn thủng nồi cơm.',
    ingredients: ['1kg Cá trắm', '1 củ Riềng', '1 bó Lá chè xanh', '2 thìa Đường', '3 thìa Nước mắm', '300g Thịt ba chỉ'],
    steps: [
      'Xếp riềng, lá chè lót đáy niêu đất.',
      'Xếp cá và thịt ba chỉ lên trên.',
      'Nêm gia vị và nước màu, đun nhỏ lửa trong 10-14 tiếng cho cá chắc thịt, nhừ xương.'
    ],
  ),
  Dish(
    id: 'dish_15',
    name: 'Lạp Xưởng',
    image: 'assets/images/lapxuong.webp',
    description: 'Lạp xưởng đỏ chiên ăn kèm cơm trắng.',
    ingredients: ['1kg Thịt nạc vai', '300g Mỡ lưng heo', '2 thìa Rượu mai quế lộ', '500g Ruột heo', '2 thìa Đường'],
    steps: [
      'Xắt nhuyễn ruột mỡ và thịt nạc, ướp cùng mai quế lộ dẻo sánh.',
      'Nhồi thịt vào ruột non heo (đã làm sạch).',
      'Đem phơi nắng hoặc sấy khô để bảo quản được lâu.',
      'Luộc sơ rồi chiên với nước cho chín giòn.'
    ],
  ),
  Dish(
    id: 'dish_16',
    name: 'Rau Xào Thập Cẩm',
    image: 'assets/images/rauxaothapcam.webp',
    description: 'Đĩa xào chống ngán tươi ngon ngày Tết.',
    ingredients: ['1 cây Súp lơ xanh', '1 củ Cà rốt', '1 củ Su hào', '50g Bóng bì', '50g Nấm', '200g Lòng gà'],
    steps: [
      'Tẩy rửa nấm, bóng bì, thái hoa đẹp mắt súp lơ và cà rốt.',
      'Xào tái gan dấm lòng gà, nêm chút dầu hào.',
      'Cho các loại củ cứng vào xào trước, rồi thêm bông cải.',
      'Trộn đều củ quả xào với lòng gà, rắc tiêu, dọn nóng.'
    ],
  ),
  Dish(
    id: 'dish_17',
    name: 'Bún Mọc',
    image: 'assets/images/bunmoc.webp',
    description: 'Tô bún nhẹ nhàng tươi mát những ngày Tết.',
    ingredients: ['1kg Bún tươi', '200g Giò sống', '50g Nấm rơm', '500g Sườn non', '2 quả Cà chua'],
    steps: [
      'Hầm nước sườn mọc cho ngọt thanh nước thanh trong.',
      'Trộn nấm mộc nhĩ với giò sống, vo viên thả vào nồi lúc nước sườn đang sôi.',
      'Thả thêm cà chua xào qua mỡ.',
      'Trần bún tươi, chan nước mọc lên rắc ngò.'
    ],
  ),
  Dish(
    id: 'dish_18',
    name: 'Chè Trôi Nước',
    image: 'assets/images/chetroinuoc.webp',
    description: 'Chè trôi nước gừng tròn đầy ngọt ngào.',
    ingredients: ['500g Bột nếp', '200g Đỗ xanh', '100g Đường phèn', '1 củ Gừng tươi', '200ml Nước cốt dừa'],
    steps: [
      'Làm nhân đỗ xanh sên dừa ngọt.',
      'Trộn bột nếp với nước ấm, nhào dẻo rối nặn bánh nhân đỗ xanh.',
      'Đun nước đường phèn và gừng thái chỉ sôi lăn tăn.',
      'Luộc vớt viên chè bỏ sang nồi nước đường.',
      'Rưới cốt dừa loãng ngậy khi thưởng thức.'
    ],
  ),
];
