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
    final provider = providerFor(imageUrl);
    final child = provider == null
        ? _fallback()
        : Image(
            image: provider,
            width: width,
            height: height,
            fit: fit,
            frameBuilder: (_, child, frame, wasSynchronouslyLoaded) =>
                wasSynchronouslyLoaded || frame != null
                    ? child
                    : _fallback(loading: true),
            errorBuilder: (_, _, _) => _fallback(),
          );
    return borderRadius == null
        ? child
        : ClipRRect(borderRadius: borderRadius!, child: child);
  }

  /// Both thumbnails and details resolve the same image-cache key, without
  /// decoding a different thumbnail size or fading in a cached frame.
  static ImageProvider<Object>? providerFor(String imageUrl) {
    final image = imageUrl.trim();
    if (image.startsWith('https://') || image.startsWith('http://')) {
      return CachedNetworkImageProvider(image);
    }
    if (image.startsWith('assets/')) {
      return AssetImage(image);
    }
    return null;
  }

  Widget _fallback({bool loading = false}) {
    final asset = fallbackAsset?.trim();
    return asset != null && asset.isNotEmpty
        ? _asset(asset)
        : _placeholder(loading: loading);
  }

  Widget _asset(String name) => Image.asset(
        name,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, _, _) => _placeholder(),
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
