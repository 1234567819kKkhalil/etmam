import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:flutter/material.dart';

/// نصوص بروفايل البائع (أحجام وأوزان فيجما SP01–SP10).
abstract final class SellerText {
  static TextStyle get muted => AppTextStyles.captionMedium.copyWith(color: AppColors.textMuted);
  static TextStyle get mutedSmall => muted.copyWith(fontSize: 11.5);
  static TextStyle get bold => AppTextStyles.title.copyWith(color: AppColors.ink);
}

/// الكرت الأبيض بالبروفايل: زوايا 22 وظل بنفسجي ناعم (0 6 18 · 7%).
class SellerPanel extends StatelessWidget {
  const SellerPanel({required this.child, super.key, this.padding = const EdgeInsets.all(16), this.radius = 22});

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  static List<BoxShadow> get shadow => const [
    BoxShadow(color: AppColors.cardShadow, blurRadius: 18, offset: Offset(0, 6)),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(radius), boxShadow: shadow),
      child: child,
    );
  }
}

/// صورة دائرية (البائع أو صاحب التقييم) مع أيقونة بديلة.
class SellerAvatar extends StatelessWidget {
  const SellerAvatar({required this.url, required this.size, super.key, this.border});

  final String? url;
  final double size;
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, border: border, color: AppColors.lavender),
      child: ClipOval(child: EtmamImage(url, placeholderIcon: AppIcons.user)),
    );
  }
}

/// صف نجوم: المعبّاة برتقالية والفاضية فاتحة.
class StarsRow extends StatelessWidget {
  const StarsRow({required this.value, super.key, this.size = 12, this.spacing = 2});

  /// من 0 لـ 5 (بيتقرّب لأقرب نجمة).
  final num value;
  final double size;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final filled = value.round();
    return Semantics(
      label: '$value / 5',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 5; i++) ...[
            if (i > 0) SizedBox(width: spacing),
            AppIcon(AppIcons.starFilled, size: size, color: i < filled ? AppColors.star : AppColors.starEmpty),
          ],
        ],
      ),
    );
  }
}

/// دائرة الإجراء الشفافة على الغلاف البنفسجي (رجوع، مشاركة، متابعة): 40 وأيقونة 20.
class CoverCircleButton extends StatelessWidget {
  const CoverCircleButton({required this.icon, required this.onTap, required this.tooltip, super.key});

  final String icon;
  final VoidCallback onTap;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: AppColors.white.withValues(alpha: 0.18),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox.square(
            dimension: 40,
            child: Center(child: AppIcon(icon, size: 20, color: AppColors.white)),
          ),
        ),
      ),
    );
  }
}

/// الغلاف البنفسجي المتدرّج بالدواير الشفافة (SP01 بطول 210، SP02 بطول 170).
class SellerCoverBackground extends StatelessWidget {
  const SellerCoverBackground({required this.height, required this.child, super.key});

  final double height;
  final Widget child;

  static const LinearGradient _gradient = LinearGradient(
    begin: Alignment(-0.37, -1),
    end: Alignment(0.37, 1),
    colors: [AppColors.primaryGradientStart, AppColors.primary],
    stops: [0.14, 0.86],
  );

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(36)),
      child: Container(
        // فيجما مرسوم مع ستاتس بار 44، فالباقي بيتزيد على مسافة الجهاز الحقيقية
        height: height - 44 + top,
        decoration: const BoxDecoration(gradient: _gradient),
        child: Stack(
          children: [
            _circle(left: 230, top: -80, size: 220, alpha: 0.10),
            _circle(left: -50, top: 90 - 44 + top, size: 140, alpha: 0.08),
            _circle(left: 300, top: 140 - 44 + top, size: 90, alpha: 0.10),
            Positioned.fill(child: child),
          ],
        ),
      ),
    );
  }

  Widget _circle({required double left, required double top, required double size, required double alpha}) {
    return Positioned(
      left: left,
      top: top,
      child: IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.white.withValues(alpha: alpha),
          ),
        ),
      ),
    );
  }
}

/// شيب النوع («الكل (14)»): المختار بنفسجي بنص أبيض Bold، والباقي أبيض بإطار.
class SellerKindChip extends StatelessWidget {
  const SellerKindChip({required this.label, required this.selected, required this.onTap, super.key});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: selected ? 9 : 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : AppColors.white,
            borderRadius: BorderRadius.circular(999),
            border: selected ? null : Border.all(color: AppColors.borderInput),
          ),
          child: Text(
            label,
            style: AppTextStyles.captionMedium.copyWith(
              color: selected ? AppColors.white : AppColors.chipText,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
