import 'package:flutter/material.dart';

/// أي كرت بينضغط: بيصغر شوي وقت الضغط وبيرجع بنعومة (إحساس إنه زر حقيقي).
class EtmamPressable extends StatefulWidget {
  const EtmamPressable({required this.child, required this.onTap, super.key, this.pressedScale = 0.96});

  final Widget child;
  final VoidCallback? onTap;

  /// الحجم وقت الضغط.
  final double pressedScale;

  @override
  State<EtmamPressable> createState() => _EtmamPressableState();
}

class _EtmamPressableState extends State<EtmamPressable> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        child: AnimatedScale(
          scale: _pressed ? widget.pressedScale : 1,
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOut,
          child: widget.child,
        ),
      ),
    );
  }
}
