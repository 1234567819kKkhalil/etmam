import 'package:etmam/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// مؤشر التحميل تبع إتمام (بدل السبنر الدائري): 3 نقاط بألوان الهوية بتنط ورا بعض.
class EtmamLoader extends StatefulWidget {
  const EtmamLoader({super.key, this.size = 10});

  /// قطر النقطة.
  final double size;

  @override
  State<EtmamLoader> createState() => _EtmamLoaderState();
}

class _EtmamLoaderState extends State<EtmamLoader> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat();

  static const List<Color> _colors = [AppColors.primary, AppColors.primaryGradientStart, AppColors.secondary];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    return Semantics(
      label: MaterialLocalizations.of(context).refreshIndicatorSemanticLabel,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < _colors.length; i++) ...[
              if (i > 0) SizedBox(width: size * 0.6),
              _dot(i, size),
            ],
          ],
        ),
      ),
    );
  }

  Widget _dot(int index, double size) {
    // كل نقطة متأخرة تلت دورة عن اللي قبلها
    final t = (_controller.value - index / 3) % 1;
    final bounce = t < 0.5 ? Curves.easeOut.transform(t * 2) : Curves.easeIn.transform((1 - t) * 2);
    return Transform.translate(
      offset: Offset(0, -size * 0.9 * bounce),
      child: Opacity(
        opacity: 0.55 + 0.45 * bounce,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(color: _colors[index], shape: BoxShape.circle),
        ),
      ),
    );
  }
}
