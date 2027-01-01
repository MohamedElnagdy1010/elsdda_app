import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sufra_app/core/widgets/app_network_image.dart';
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

  test('remote food images use the same cache key at all display sizes', () {
    const url = 'https://example.com/food.jpg';
    final source = AppNetworkImage.providerFor('  $url  ');
    final details = AppNetworkImage.providerFor(url);
    expect(source, isA<CachedNetworkImageProvider>());
    expect(source, details);
    expect(AppNetworkImage.providerFor('assets/food.png'), isA<AssetImage>());
    expect(AppNetworkImage.providerFor(''), isNull);
  });

  testWidgets('source Hero tag survives rebuilds and is unique per card',
      (tester) async {
    final tags = <Object>[];
    Widget card() => Builder(builder: (context) {
      final tag = ProductHeroImage.tagFor(context, 'same-product');
      tags.add(tag);
      return ProductHeroImage(
        imageUrl: '',
        fallbackAsset: null,
        heroTag: tag,
        width: 80,
        height: 80,
      );
    });
    Widget page() => MaterialApp(
      home: Scaffold(body: Row(children: [card(), card()])),
    );

    await tester.pumpWidget(page());
    final first = tags[0];
    final second = tags[1];
    expect(first, isNot(second));

    tags.clear();
    await tester.pumpWidget(page());
    expect(tags, [first, second]);
  });

  testWidgets('matching product Hero completes push and pop without errors',
      (tester) async {
    final tag = Object();
    Widget photo(double size) => ProductHeroImage(
      imageUrl: '',
      fallbackAsset: null,
      heroTag: tag,
      width: size,
      height: size,
    );
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Builder(builder: (context) => GestureDetector(
          onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
            builder: (_) => Scaffold(body: Center(child: photo(220))),
          )),
          child: photo(90),
        )),
      ),
    ));
    await tester.tap(find.byType(ProductHeroImage));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(tester.widget<ProductHeroImage>(find.byType(ProductHeroImage)).height,
        220);
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(tester.widget<ProductHeroImage>(find.byType(ProductHeroImage)).height,
        90);
  });
}
