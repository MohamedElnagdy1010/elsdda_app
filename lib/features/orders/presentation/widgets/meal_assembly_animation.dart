import 'package:flutter/material.dart';

/// Displayed only after OrdersCubit emits OrderCreatedSuccess.
/// The sequence is deliberately independent from order/network state.
class MealAssemblyAnimation extends StatefulWidget {
  const MealAssemblyAnimation({super.key});

  @override
  State<MealAssemblyAnimation> createState() => _MealAssemblyAnimationState();
}

class _MealAssemblyAnimationState extends State<MealAssemblyAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1150),
  )..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return const Icon(Icons.check_circle_rounded,
          size: 94, color: Color(0xFFB60F1A));
    }
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        final t = Curves.easeOutCubic.transform(_controller.value);
        final checked = ((_controller.value - 0.68) / 0.32).clamp(0.0, 1.0);
        return SizedBox(
          width: 160,
          height: 140,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                bottom: 8,
                child: Container(
                  width: 145,
                  height: 24,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEBE5),
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(color: const Color(0xFFFFC1B6), width: 3),
                  ),
                ),
              ),
              Transform.translate(
                offset: Offset(-90 * (1 - t), 0),
                child: const Icon(Icons.restaurant_menu_rounded,
                    color: Color(0xFFFFA53B), size: 38),
              ),
              Transform.translate(
                offset: Offset(90 * (1 - t), -6),
                child: const Icon(Icons.local_drink_rounded,
                    color: Color(0xFFB60F1A), size: 38),
              ),
              Transform.translate(
                offset: Offset(0, -75 * (1 - t) - 5),
                child: const Icon(Icons.lunch_dining_rounded,
                    color: Color(0xFF75401A), size: 55),
              ),
              Opacity(
                opacity: checked,
                child: Transform.scale(
                  scale: 0.4 + checked * 0.6,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.check_circle_rounded,
                        color: Color(0xFFB60F1A), size: 86),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
