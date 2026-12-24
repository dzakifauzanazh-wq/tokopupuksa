import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';
import 'cart/cart_controller.dart';
import 'screens/main_shell.dart';

void main() {
  runApp(const TokoPupukApp());
}

class TokoPupukApp extends StatefulWidget {
  const TokoPupukApp({super.key});

  @override
  State<TokoPupukApp> createState() => _TokoPupukAppState();
}

class _TokoPupukAppState extends State<TokoPupukApp> {
  final _cart = CartController();

  @override
  void dispose() {
    _cart.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CartScope(
      controller: _cart,
      child: MaterialApp(
        title: 'TokoPupukSA',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        home: const MainShell(),
      ),
    );
  }
}
