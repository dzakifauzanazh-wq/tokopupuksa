import 'package:material_ui/material_ui.dart';

import '../data/catalog.dart';
import '../models/product.dart';

class CartController extends ChangeNotifier {
  final Map<String, int> _quantities = {};

  int quantityOf(String productId) => _quantities[productId] ?? 0;

  int get totalItems => _quantities.values.fold(0, (sum, qty) => sum + qty);

  List<Product> get items {
    return catalog
        .where((product) => quantityOf(product.id) > 0)
        .toList(growable: false);
  }

  int get totalPrice {
    var total = 0;
    for (final product in items) {
      total += product.price * quantityOf(product.id);
    }
    return total;
  }

  /// Menambah jumlah barang. Mengembalikan false jika stok tidak cukup.
  bool add(Product product, [int amount = 1]) {
    if (amount <= 0) {
      return false;
    }
    final next = quantityOf(product.id) + amount;
    if (next > product.stock) {
      return false;
    }
    _quantities[product.id] = next;
    notifyListeners();
    return true;
  }

  void change(String productId, int delta) {
    final product = findProduct(productId);
    if (product == null || delta == 0) {
      return;
    }
    final next = quantityOf(productId) + delta;
    if (next > product.stock) {
      return;
    }
    if (next <= 0) {
      _quantities.remove(productId);
    } else {
      _quantities[productId] = next;
    }
    notifyListeners();
  }
}

class CartScope extends InheritedNotifier<CartController> {
  const CartScope({
    super.key,
    required CartController controller,
    required super.child,
  }) : super(notifier: controller);

  static CartController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CartScope>();
    assert(scope != null, 'CartScope tidak ditemukan di atas widget ini.');
    return scope!.notifier!;
  }
}
