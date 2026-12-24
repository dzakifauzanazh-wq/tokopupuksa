import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';
import '../data/catalog.dart';
import '../models/product.dart';
import '../widgets/product_grid.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onOpenSearch,
    required this.onOpenProduct,
  });

  final VoidCallback onOpenSearch;
  final ValueChanged<Product> onOpenProduct;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _category = 'Semua';

  List<Product> get _visibleProducts {
    if (_category == 'Semua') {
      return catalog;
    }
    return catalog.where((product) => product.category == _category).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _HomeHeader(),
        Material(
          color: Colors.white,
          child: InkWell(
            onTap: widget.onOpenSearch,
            child: Container(
              margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F3F3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Color(0xFF757575)),
                  SizedBox(width: 8),
                  Text(
                    'Cari pupuk, kompos, atau kapur',
                    style: TextStyle(color: Color(0xFF757575)),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final category = categories[index];
              final selected = category == _category;
              return ChoiceChip(
                label: Text(category),
                selected: selected,
                selectedColor: const Color(0xFFFFE8E3),
                labelStyle: TextStyle(
                  color: selected ? brandColor : const Color(0xFF424242),
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
                side: BorderSide(
                  color: selected ? brandColor : const Color(0xFFE0E0E0),
                ),
                onSelected: (_) => setState(() => _category = category),
              );
            },
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(12, 8, 12, 0),
          child: _PromoBanner(),
        ),
        Expanded(
          child: ProductGrid(
            products: _visibleProducts,
            onOpenProduct: widget.onOpenProduct,
          ),
        ),
      ],
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: brandColor,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TokoPupukSA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Dikirim ke Kebun Demo',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      const SnackBar(content: Text('Belum ada notifikasi baru.')),
                    );
                },
                color: Colors.white,
                icon: const Icon(Icons.notifications_none),
                tooltip: 'Notifikasi',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PromoBanner extends StatelessWidget {
  const _PromoBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [Color(0xFFEE4D2D), Color(0xFFFF8A50)],
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Gratis ongkir',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 2),
          Text(
            'Untuk belanja di atas Rp500.000',
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
