import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';
import '../cart/cart_controller.dart';
import '../format_rupiah.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _amount = 1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final cart = CartScope.of(context);
    final remaining = product.stock - cart.quantityOf(product.id);
    final amount = remaining <= 0 ? 1 : _amount.clamp(1, remaining);

    return Scaffold(
      appBar: AppBar(title: const Text('Detail produk')),
      body: ListView(
        children: [
          ColoredBox(
            color: product.accent.withValues(alpha: 0.14),
            child: SizedBox(
              height: 220,
              child: Icon(product.icon, size: 96, color: product.accent),
            ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formatRupiah(product.price),
                  style: const TextStyle(
                    color: brandColor,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  product.name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  '${product.unit} · ${product.category} · Stok ${product.stock}',
                  style: const TextStyle(color: Color(0xFF757575)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.white,
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Deskripsi',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(product.description, style: const TextStyle(height: 1.4)),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
          child: Row(
            children: [
              _QuantityStepper(
                amount: amount,
                canDecrease: amount > 1,
                canIncrease: amount < remaining,
                onDecrease: () => setState(() => _amount = amount - 1),
                onIncrease: () => setState(() => _amount = amount + 1),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: remaining <= 0
                      ? null
                      : () {
                          final added = cart.add(product, amount);
                          final message = added
                              ? '${product.name} masuk keranjang'
                              : 'Stok tidak cukup';
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(SnackBar(content: Text(message)));
                        },
                  child: Text(remaining <= 0 ? 'Stok habis' : 'Masukkan Keranjang'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper({
    required this.amount,
    required this.canDecrease,
    required this.canIncrease,
    required this.onDecrease,
    required this.onIncrease,
  });

  final int amount;
  final bool canDecrease;
  final bool canIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE0E0E0)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Kurangi',
            onPressed: canDecrease ? onDecrease : null,
            icon: const Icon(Icons.remove),
          ),
          Text('$amount', style: const TextStyle(fontWeight: FontWeight.w700)),
          IconButton(
            tooltip: 'Tambah jumlah',
            onPressed: canIncrease ? onIncrease : null,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
