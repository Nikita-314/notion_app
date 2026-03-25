import 'package:flutter/material.dart';

/// Subtle “premium” depth: gentle scale + soft shadow emphasis on press.
/// Kept minimal — avoids gimmicky distortion while still feeling responsive.
class PremiumFocusNudge extends StatefulWidget {
  const PremiumFocusNudge({
    super.key,
    required this.child,
    this.pressedScale = 1.035,
    this.duration = const Duration(milliseconds: 160),
  });

  final Widget child;
  final double pressedScale;
  final Duration duration;

  @override
  State<PremiumFocusNudge> createState() => _PremiumFocusNudgeState();
}

class _PremiumFocusNudgeState extends State<PremiumFocusNudge> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => setState(() => _down = true),
      onPointerUp: (_) => setState(() => _down = false),
      onPointerCancel: (_) => setState(() => _down = false),
      child: AnimatedScale(
        scale: _down ? widget.pressedScale : 1,
        duration: widget.duration,
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: widget.duration,
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: _down ? 0.09 : 0.04),
                blurRadius: _down ? 22 : 12,
                offset: Offset(0, _down ? 10 : 5),
              ),
            ],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
