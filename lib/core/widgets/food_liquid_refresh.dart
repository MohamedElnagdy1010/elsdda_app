import 'package:flutter/material.dart';

/// A food-themed liquid pull indicator, built on Flutter's no-spinner refresh
/// behavior so refresh semantics and scroll physics remain native.
class FoodLiquidRefresh extends StatefulWidget {
  const FoodLiquidRefresh({
    super.key,
    required this.onRefresh,
    required this.child,
  });

  final Future<void> Function() onRefresh;
  final Widget child;

  @override
  State<FoodLiquidRefresh> createState() => _FoodLiquidRefreshState();
}

class _FoodLiquidRefreshState extends State<FoodLiquidRefresh> {
  RefreshIndicatorStatus? _status;

  @override
  Widget build(BuildContext context) {
    final active = _status != null &&
        _status != RefreshIndicatorStatus.done &&
        _status != RefreshIndicatorStatus.canceled;
    return Stack(
      children: [
        RefreshIndicator.noSpinner(
          onRefresh: widget.onRefresh,
          onStatusChange: (status) {
            if (mounted) setState(() => _status = status);
          },
          displacement: 74,
          edgeOffset: 2,
          child: widget.child,
        ),
        Positioned(
          top: 8,
          left: 0,
          right: 0,
          child: IgnorePointer(
            child: Center(
              child: AnimatedScale(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutBack,
                scale: active ? 1 : 0,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 180),
                  opacity: active ? 1 : 0,
                  child: Container(
                    width: 84,
                    height: 64,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFDED7), Color(0xFFFFF4DC)],
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x1AB60F1A),
                          blurRadius: 14,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned.fill(
                          child: TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0, end: active ? 1 : 0),
                            duration: const Duration(milliseconds: 580),
                            curve: Curves.easeInOutCubic,
                            builder: (_, value, __) => ClipPath(
                              clipper: _LiquidSurfaceClipper(value),
                              child: const ColoredBox(color: Color(0xFFFFB8A0)),
                            ),
                          ),
                        ),
                        const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.lunch_dining_rounded,
                                size: 30, color: Color(0xFFB60F1A)),
                            SizedBox(height: 2),
                            Text('سفرة', style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFB60F1A),
                            )),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LiquidSurfaceClipper extends CustomClipper<Path> {
  const _LiquidSurfaceClipper(this.progress);

  final double progress;

  @override
  Path getClip(Size size) {
    final top = size.height * (1 - progress * 0.9);
    return Path()
      ..moveTo(0, top)
      ..quadraticBezierTo(size.width * 0.25, top - 9,
          size.width * 0.5, top)
      ..quadraticBezierTo(size.width * 0.75, top + 9,
          size.width, top)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant _LiquidSurfaceClipper oldClipper) =>
      oldClipper.progress != progress;
}
