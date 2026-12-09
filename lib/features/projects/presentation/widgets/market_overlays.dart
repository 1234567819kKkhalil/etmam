import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// ختم «تم البيع» الدائري المايل (−12°): 150 بالتفاصيل و90 على الكرت.
/// بينزل بحركة ختم (بيكبر وبيرجع) أول ما يبين.
class SoldSeal extends StatelessWidget {
  const SoldSeal({super.key, this.size = 150});

  final double size;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final k = size / 150;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1.6, end: 1),
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) => Opacity(
        opacity: ((1.6 - scale) / 0.6).clamp(0.0, 1.0),
        child: Transform.scale(scale: scale, child: child),
      ),
      child: Transform.rotate(
        angle: -12 * math.pi / 180,
        child: Container(
          width: size,
          height: size,
          padding: EdgeInsets.all(11 * k),
          decoration: BoxDecoration(
            color: AppColors.seal.withValues(alpha: 0.94),
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.white, width: 3 * k),
            boxShadow: [BoxShadow(color: AppColors.shade.withValues(alpha: 0.35), blurRadius: 24 * k)],
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.white.withValues(alpha: 0.85), width: 1.5 * k),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 32 * k,
                  height: 32 * k,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                  child: AppIcon(AppIcons.check, size: 18 * k, color: AppColors.seal),
                ),
                SizedBox(height: 4 * k),
                Text(
                  l10n.soldTitle,
                  style: AppTextStyles.h2.copyWith(
                    fontSize: 24 * k,
                    fontWeight: FontWeight.w800,
                    color: AppColors.white,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 4 * k),
                Text(
                  l10n.soldSealCaption,
                  textDirection: TextDirection.ltr,
                  style: AppTextStyles.tiny.copyWith(
                    fontSize: 10 * k,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2.5 * k,
                    color: AppColors.white.withValues(alpha: 0.9),
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// التفاصيل المباعة: الصورة أغمق شوي والختم بالنص.
class SoldGalleryOverlay extends StatelessWidget {
  const SoldGalleryOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ColoredBox(
        color: AppColors.shade.withValues(alpha: 0.45),
        child: const Center(child: SoldSeal()),
      ),
    );
  }
}

/// كرت مباع: ختم صغير (90) فوق الصورة.
class SoldCardOverlay extends StatelessWidget {
  const SoldCardOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return const IgnorePointer(child: Center(child: SoldSeal(size: 90)));
  }
}

/// كرت «مشروع خاص» (PV01): الصورة مغبّشة، قفل، وشيب «مشروع خاص».
class PrivateCardOverlay extends StatelessWidget {
  const PrivateCardOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
          child: ColoredBox(
            color: AppColors.shade.withValues(alpha: 0.35),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                  child: const AppIcon(AppIcons.lock, size: 28, color: AppColors.primaryDeep),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(color: AppColors.primaryDeep, borderRadius: BorderRadius.circular(999)),
                  child: Text(
                    context.l10n.privateBadge,
                    style: AppTextStyles.caption.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// «🔒 مشروع خاص» جنب السعر بتفاصيل المشروع الخاص.
class PrivatePill extends StatelessWidget {
  const PrivatePill({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppIcon(AppIcons.lock, size: 13, color: AppColors.white),
          const SizedBox(width: 5),
          Text(
            context.l10n.privateBadge,
            style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.white, height: 1.2),
          ),
        ],
      ),
    );
  }
}
