import 'package:flutter/material.dart';

/// العنصر بيطلع من تحت لفوق مع ظهور تدريجي، وبتقدر تأخّره عشان الكروت تطلع ورا بعض.
class EtmamFadeUpIn extends StatelessWidget {
  const EtmamFadeUpIn({
    required this.child,
    super.key,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 360),
    this.offset = 14,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;

  /// المسافة اللي بيطلع منها (بكسل).
  final double offset;

  @override
  Widget build(BuildContext context) {
    final total = duration + delay;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: total,
      curve: Interval(delay.inMilliseconds / total.inMilliseconds, 1, curve: Curves.easeOutCubic),
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(offset: Offset(0, offset * (1 - value)), child: child),
      ),
      child: child,
    );
  }
}
