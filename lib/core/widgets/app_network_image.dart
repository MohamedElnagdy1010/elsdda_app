import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// One reusable entry point for remote, bundled, and fallback food imagery.
/// The mobile cache is managed by cached_network_image / flutter_cache_manager.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.imageUrl,
    this.fallbackAsset,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  final String imageUrl;
  final String? fallbackAsset;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final image = imageUrl.trim();
    final Widget child;
    if (image.startsWith('https://') || image.startsWith('http://')) {
      child = CachedNetworkImage(
        imageUrl: image,
        width: width,
        height: height,
        fit: fit,
        fadeInDuration: const Duration(milliseconds: 220),
        fadeOutDuration: const Duration(milliseconds: 90),
        placeholder: (_, __) => _placeholder(loading: true),
        errorWidget: (_, __, ___) => _fallback(),
      );
    } else if (image.startsWith('assets/')) {
      child = _asset(image);
    } else {
      child = _fallback();
    }
    return borderRadius == null
        ? child
        : ClipRRect(borderRadius: borderRadius!, child: child);
  }

  Widget _fallback() {
    final asset = fallbackAsset?.trim();
    return asset != null && asset.isNotEmpty
        ? _asset(asset)
        : _placeholder();
  }

  Widget _asset(String name) => Image.asset(
        name,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => _placeholder(),
      );

  Widget _placeholder({bool loading = false}) => Container(
        width: width,
        height: height,
        color: const Color(0xFFF8F1EF),
        alignment: Alignment.center,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 180),
          opacity: loading ? 0.55 : 1,
          child: const Icon(Icons.restaurant_rounded,
              size: 34, color: Color(0xFFB60F1A)),
        ),
      );
}
