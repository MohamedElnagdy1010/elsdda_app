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
                    child: const Column(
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
