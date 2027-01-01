import 'package:flutter/material.dart';
import 'package:sufra_app/core/widgets/app_network_image.dart';

/// A unique source-specific tag avoids duplicate Hero tags when a product
/// appears in multiple home sections at the same time.
class ProductHeroImage extends StatelessWidget {
  const ProductHeroImage({
    super.key,
    required this.imageUrl,
    required this.fallbackAsset,
    required this.heroTag,
    required this.height,
    this.width = double.infinity,
    this.borderRadius,
  });

  final String? imageUrl;
  final String? fallbackAsset;
  final Object? heroTag;
  final double height;
  final double width;
  final BorderRadius? borderRadius;

  /// The card's Element remains stable across widget rebuilds. Including the
  /// product ID also prevents reusing a tag for a different item in a list.
  static Object tagFor(BuildContext cardContext, String productId) =>
      (cardContext, productId);

  @override
  Widget build(BuildContext context) {
    final image = AppNetworkImage(
      imageUrl: imageUrl ?? '',
      fallbackAsset: fallbackAsset,
      width: width,
      height: height,
      fit: BoxFit.cover,
      borderRadius: borderRadius,
    );
    if (heroTag == null || MediaQuery.disableAnimationsOf(context)) {
      return image;
    }
    return Hero(
      tag: heroTag!,
      transitionOnUserGestures: true,
      child: image,
    );
  }
}
