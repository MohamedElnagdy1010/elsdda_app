import 'package:flutter/material.dart';

/// A presentation-only overlay. CartCubit owns the actual cart mutation.
class CartFlyAnimation {
  const CartFlyAnimation._();

  static Future<void> play({
    required BuildContext context,
    required TickerProvider vsync,
    required GlobalKey sourceKey,
    required GlobalKey targetKey,
    required Widget image,
  }) async {
    final source = sourceKey.currentContext?.findRenderObject();
    final target = targetKey.currentContext?.findRenderObject();
    if (source is! RenderBox || target is! RenderBox ||
        !source.hasSize || !target.hasSize) {
      return;
    }
    final overlay = Overlay.of(context, rootOverlay: true);
    final root = overlay.context.findRenderObject();
    if (root is! RenderBox) return;

    final start = source.localToGlobal(
      Offset(source.size.width / 2, source.size.height / 2),
      ancestor: root,
    );
    final end = target.localToGlobal(
      Offset(target.size.width / 2, target.size.height / 2),
      ancestor: root,
    );

    final controller = AnimationController(
      duration: const Duration(milliseconds: 560),
      vsync: vsync,
    );
    final curve = CurvedAnimation(
      parent: controller,
      curve: Curves.easeInOutCubic,
    );
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => Positioned.fill(
        child: IgnorePointer(
          child: AnimatedBuilder(
            animation: curve,
            builder: (_, _) {
            final progress = curve.value;
            final center = Offset.lerp(start, end, progress)!;
            final arc = 55 * 4 * progress * (1 - progress);
            final size = 84 - 48 * progress;
            return Stack(
              children: [
                Positioned(
                  left: center.dx - size / 2,
                  top: center.dy - size / 2 - arc,
                  width: size,
                  height: size,
                  child: Transform.rotate(
                    angle: progress * 0.18,
                    child: ClipOval(child: image),
                  ),
                ),
              ],
            );
            },
          ),
        ),
      ),
    );
    overlay.insert(entry);
    try {
      await controller.forward().orCancel;
    } on TickerCanceled {
      // The route can disappear during the flight.
    } finally {
      entry.remove();
      entry.dispose();
      curve.dispose();
      controller.dispose();
    }
  }
}
