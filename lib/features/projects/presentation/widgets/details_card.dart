import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// كرت أبيض بصفحة التفاصيل (r20، حد #EFEAF6، ظل خفيف) مع عنوان بشريطة بنفسجية.
class DetailsCard extends StatelessWidget {
  const DetailsCard({
    required this.child,
    super.key,
    this.title,
    this.trailing,
    this.gap = 16,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
  });

  final String? title;

  /// بآخر سطر العنوان («4 ملفات»، «فتح في الخرائط»).
  final Widget? trailing;
  final Widget child;

  /// المسافة بين العنوان والمحتوى.
  final double gap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderCard),
        boxShadow: [
          BoxShadow(color: AppColors.primaryInk.withValues(alpha: 0.05), blurRadius: 14, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) ...[
            Row(
              children: [
                Container(
                  width: 4,
                  height: 18,
                  decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(2)),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(title!, style: DetailsText.cardTitle)),
                ?trailing,
              ],
            ),
            SizedBox(height: gap),
          ],
          child,
        ],
      ),
    );
  }
}

/// مربع رمادي فاتح (عنوان رمادي وقيمة بولد) بكروت الأرقام والإيجار.
class StatTile extends StatelessWidget {
  const StatTile({required this.label, required this.value, super.key});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: DetailsText.muted),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.2),
          ),
        ],
      ),
    );
  }
}

/// شبكة مربعات بعمودين (كل صف بطول أعلى مربع فيه).
class StatGrid extends StatelessWidget {
  const StatGrid({required this.tiles, super.key});

  final List<(String, String)> tiles;

  static const double _gap = 10;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < tiles.length; i += 2) ...[
          if (i > 0) const SizedBox(height: _gap),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: StatTile(label: tiles[i].$1, value: tiles[i].$2),
              ),
              const SizedBox(width: _gap),
              Expanded(
                child: i + 1 < tiles.length
                    ? StatTile(label: tiles[i + 1].$1, value: tiles[i + 1].$2)
                    : const SizedBox(),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// شريط تقدّم (8) بيتعبّى بحركة أول ما يبين.
class AnimatedBar extends StatelessWidget {
  const AnimatedBar({required this.value, required this.color, super.key});

  /// 0 – 1.
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 8,
      decoration: BoxDecoration(color: AppColors.borderCard, borderRadius: BorderRadius.circular(4)),
      alignment: AlignmentDirectional.centerStart,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value.clamp(0, 1)),
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
        builder: (context, fraction, _) => FractionallySizedBox(
          widthFactor: fraction,
          heightFactor: 1,
          child: DecoratedBox(
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
          ),
        ),
      ),
    );
  }
}

abstract final class DetailsText {
  static TextStyle get cardTitle =>
      AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.2);

  /// التسميات الرمادية (12 ميديوم).
  static TextStyle get muted => AppTextStyles.captionMedium.copyWith(color: AppColors.textMuted, height: 1.2);

  static TextStyle get mutedMd => AppTextStyles.labelMd.copyWith(color: AppColors.textMuted, height: 1.2);

  static TextStyle get tinyMuted => AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted, height: 1.2);
}
