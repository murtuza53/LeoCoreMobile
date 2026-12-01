import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:leocore_mobile/theme/app_theme.dart';
import 'package:leocore_mobile/theme/tokens.dart';
import 'package:leocore_mobile/widgets/common.dart';

/// The brand goes FIRST on the item-code line and never makes a list row taller.
void main() {
  Widget host(Widget child) => MaterialApp(
        theme: buildTheme(LcColors.light, Brightness.light),
        home: Scaffold(body: SizedBox(width: 220, child: child)),
      );

  testWidgets('brand first, then code, supplier code, barcode - on one line', (t) async {
    await t.pumpWidget(host(const ItemCodes(code: '300729', supplierCode: 'SC-4410', barcode: '6281007', brand: 'LIFMEX')));
    final rich = t.widget<Text>(find.byType(Text)).textSpan!.toPlainText();
    expect(rich, 'LIFMEX  ·  300729  ·  SC-4410  ·  6281007');
  });

  testWidgets('a long brand scales the line down instead of adding height', (t) async {
    await t.pumpWidget(host(const ItemCodes(code: '300729', supplierCode: 'SC-4410')));
    final plain = t.getSize(find.byType(ItemCodes)).height;
    await t.pumpWidget(host(const ItemCodes(code: '300729', supplierCode: 'SC-4410', brand: 'A VERY LONG BRAND NAME INDEED LLC')));
    expect(t.getSize(find.byType(ItemCodes)).height, lessThanOrEqualTo(plain));
  });

  testWidgets('no brand = unchanged line', (t) async {
    await t.pumpWidget(host(const ItemCodes(code: '300729', supplierCode: 'SC-4410')));
    expect(t.widget<Text>(find.byType(Text)).textSpan!.toPlainText(), '300729  ·  SC-4410');
  });
}
