import 'package:etmam/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// مربع تحميل بيلمع بهدوء (بدل السبنر) لحد ما توصل البيانات.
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
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween<double>(
        begin: 0.45,
        end: 1,
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut)),
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: AppColors.surfaceSunken,
          shape: widget.shape,
          borderRadius: widget.shape == BoxShape.circle ? null : BorderRadius.circular(widget.radius),
        ),
      ),
    );
  }
}
