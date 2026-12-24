import 'package:material_ui/material_ui.dart';

import '../models/product.dart';

const catalog = <Product>[
  Product(
    id: 'urea',
    name: 'Pupuk Urea',
    category: 'Nitrogen',
    price: 285000,
    unit: '50 kg',
    stock: 40,
    description:
        'Sumber nitrogen untuk pertumbuhan daun. Cocok untuk padi, jagung, dan sayuran pada fase vegetatif.',
    accent: Color(0xFF2E7D32),
    icon: Icons.grass,
  ),
  Product(
    id: 'npk',
    name: 'Pupuk NPK Phonska',
    category: 'Majemuk',
    price: 410000,
    unit: '50 kg',
    stock: 28,
    description:
        'Pupuk majemuk NPK untuk kebutuhan hara lengkap. Dipakai sebagai pupuk dasar maupun susulan.',
    accent: Color(0xFF1565C0),
    icon: Icons.energy_savings_leaf,
  ),
  Product(
    id: 'za',
    name: 'Pupuk ZA',
    category: 'Nitrogen',
    price: 195000,
    unit: '50 kg',
    stock: 35,
    description:
        'Mengandung nitrogen dan belerang. Membantu tanaman yang tumbuh di tanah kekurangan sulfur.',
    accent: Color(0xFF00897B),
    icon: Icons.spa,
  ),
  Product(
    id: 'kcl',
    name: 'Pupuk KCL',
    category: 'Majemuk',
    price: 520000,
    unit: '50 kg',
    stock: 18,
    description:
        'Sumber kalium untuk memperkuat batang, bunga, dan hasil panen. Cocok untuk tanaman buah.',
    accent: Color(0xFF6A1B9A),
    icon: Icons.local_florist,
  ),
  Product(
    id: 'sp36',
    name: 'Pupuk SP-36',
    category: 'Majemuk',
    price: 360000,
    unit: '50 kg',
    stock: 22,
    description:
        'Sumber fosfor untuk pertumbuhan akar dan pembungaan. Diberikan saat olah tanah.',
    accent: Color(0xFFEF6C00),
    icon: Icons.park,
  ),
  Product(
    id: 'kompos',
    name: 'Kompos Organik',
    category: 'Organik',
    price: 75000,
    unit: '25 kg',
    stock: 50,
    description:
        'Bahan organik matang untuk memperbaiki struktur tanah dan menambah hara secara bertahap.',
    accent: Color(0xFF6D4C41),
    icon: Icons.compost,
  ),
  Product(
    id: 'kandang',
    name: 'Pupuk Kandang',
    category: 'Organik',
    price: 55000,
    unit: '30 kg',
    stock: 46,
    description:
        'Pupuk kandang fermentasi untuk bedengan sayuran dan tanaman tahunan.',
    accent: Color(0xFF5D4037),
    icon: Icons.yard,
  ),
  Product(
    id: 'cair',
    name: 'Pupuk Cair Daun',
    category: 'Cair',
    price: 45000,
    unit: '1 liter',
    stock: 60,
    description:
        'Pupuk daun yang disemprotkan. Hara cepat terserap saat tanaman menunjukkan gejala kekurangan.',
    accent: Color(0xFF0277BD),
    icon: Icons.water_drop,
  ),
  Product(
    id: 'kapur',
    name: 'Kapur Pertanian',
    category: 'Organik',
    price: 68000,
    unit: '40 kg',
    stock: 30,
    description:
        'Menetralkan tanah masam supaya pupuk lain lebih mudah diserap akar.',
    accent: Color(0xFF546E7A),
    icon: Icons.landscape,
  ),
];

const categories = <String>['Semua', 'Nitrogen', 'Majemuk', 'Organik', 'Cair'];

Product? findProduct(String id) {
  for (final product in catalog) {
    if (product.id == id) {
      return product;
    }
  }
  return null;
}
