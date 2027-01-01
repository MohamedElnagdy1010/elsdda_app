import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sufra_app/core/widgets/food_liquid_refresh.dart';
import 'package:sufra_app/core/widgets/product_hero_image.dart';

void main() {
  testWidgets('food refresh retains native pull-to-refresh semantics',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: FoodLiquidRefresh(
          onRefresh: () async {},
          child: ListView(children: const [Text('المنتجات')]),
        ),
      ),
    ));
    expect(find.byType(RefreshIndicator), findsOneWidget);
    expect(find.text('المنتجات'), findsOneWidget);
  });

  testWidgets('product image uses a source-provided Hero tag', (tester) async {
    final tag = Object();
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ProductHeroImage(
          imageUrl: '',
          fallbackAsset: '',
          heroTag: tag,
          height: 100,
        ),
      ),
    ));
    expect(find.byWidgetPredicate(
      (widget) => widget is Hero && widget.tag == tag,
    ), findsOneWidget);
  });
}
