import 'package:etmam/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// مربع تحميل بتمشي عليه لمعة (shimmer) بدل السبنر لحد ما توصل البيانات.
class EtmamSkeleton extends StatefulWidget {
  const EtmamSkeleton({super.key, this.width, this.height, this.radius = 14, this.shape = BoxShape.rectangle});

  final double? width;
  final double? height;
  final double radius;
  final BoxShape shape;

  @override
  State<EtmamSkeleton> createState() => _EtmamSkeletonState();
}

class _EtmamSkeletonState extends State<EtmamSkeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // لمعة بتمشي على المربع من جنب لجنب (shimmer)
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final x = -1.6 + 3.2 * _controller.value;
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            shape: widget.shape,
            borderRadius: widget.shape == BoxShape.circle ? null : BorderRadius.circular(widget.radius),
            gradient: LinearGradient(
              begin: Alignment(x - 0.6, -0.3),
              end: Alignment(x + 0.6, 0.3),
              colors: const [AppColors.surfaceSunken, AppColors.surfaceSoft, AppColors.surfaceSunken],
              stops: const [0.1, 0.5, 0.9],
            ),
          ),
        );
      },
    );
  }
}
