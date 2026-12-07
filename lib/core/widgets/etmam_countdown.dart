import 'dart:async';

import 'package:flutter/widgets.dart';

/// بيعيد بناء [builder] كل ثانية بالوقت الباقي لـ [endsAt] (السوم والمزادات).
/// المؤقّت بيوقف لحاله لما يخلص الوقت أو تنشال الشاشة.
class EtmamCountdown extends StatefulWidget {
  const EtmamCountdown({required this.endsAt, required this.builder, super.key});

  final DateTime endsAt;
  final Widget Function(BuildContext context, Duration left) builder;

  @override
  State<EtmamCountdown> createState() => _EtmamCountdownState();
}

class _EtmamCountdownState extends State<EtmamCountdown> {
  Timer? _timer;

  Duration get _left {
    final left = widget.endsAt.difference(DateTime.now());
    return left.isNegative ? Duration.zero : left;
  }

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void didUpdateWidget(EtmamCountdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.endsAt != widget.endsAt) _start();
  }

  void _start() {
    _timer?.cancel();
    if (_left == Duration.zero) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_left == Duration.zero) timer.cancel();
      setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _left);
}
