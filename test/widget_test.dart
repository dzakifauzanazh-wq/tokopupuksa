import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:tokopupuksa/main.dart';

void main() {
  testWidgets('Beranda menampilkan produk dan keranjang bisa diisi', (tester) async {
    await tester.pumpWidget(const TokoPupukApp());

    expect(find.text('TokoPupukSA'), findsOneWidget);
    expect(find.text('Pupuk Urea'), findsOneWidget);

    await tester.tap(find.text('Pupuk Urea'));
    await tester.pumpAndSettle();

    expect(find.text('Masukkan Keranjang'), findsOneWidget);
    await tester.tap(find.text('Masukkan Keranjang'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Keranjang'));
    await tester.pumpAndSettle();

    expect(find.text('Pupuk Urea'), findsOneWidget);
    expect(find.text('Rp285.000'), findsOneWidget);
  });
}
