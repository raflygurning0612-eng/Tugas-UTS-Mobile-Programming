import '../models/models.dart';

List<Laptop> laptops = [];
List<Laptop> cart = [];
List<PurchaseRecord> purchaseHistory = [];

PurchaseRecord? lastPurchaseRecord;

Map<String, String> savedAddress = {
  'nama': '',
  'noHp': '',
  'alamat': '',
};


Future<List<Laptop>> fetchProducts() async {
  await Future.delayed(const Duration(milliseconds: 1800));
  return const [
    Laptop(
      name: 'MacBook Air M3',
      image:
      'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/macbook-air-midnight-select-20220606?wid=904&hei=840&fmt=jpeg&qlt=90&.v=1653084303665',
      priceNum: 17999000,
      description:
      'Chip Apple M3 dengan performa luar biasa dan baterai tahan hingga 18 jam.',
    ),
    Laptop(
      name: 'ASUS ROG Zephyrus G14',
      image:
      'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=800&q=80',
      priceNum: 24500000,
      description:
      'Laptop gaming dengan RTX 4060 dan layar 165Hz untuk pengalaman gaming terbaik.',
    ),
    Laptop(
      name: 'Dell XPS 15',
      image:
      'https://images.unsplash.com/photo-1593642632559-0c6d3fc62b89?w=800&q=80',
      priceNum: 22300000,
      description:
      'Laptop premium dengan layar OLED 15 inch dan Intel Core i9 untuk kreator konten.',
    ),
    Laptop(
      name: 'Lenovo ThinkPad X1 Carbon',
      image:
      'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=800&q=80',
      priceNum: 19750000,
      description:
      'Laptop bisnis ultraportable dengan keamanan enterprise dan daya tahan militer.',
    ),
    Laptop(
      name: 'HP Spectre x360 14',
      image:
      'https://images.unsplash.com/photo-1525547719571-a2d4ac8945e2?w=800&q=80',
      priceNum: 18499000,
      description:
      'Laptop 2-in-1 dengan layar OLED touchscreen dan stylus bawaan.',
    ),
  ];
}