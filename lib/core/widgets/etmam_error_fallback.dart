import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// بديل الشاشة الرمادية تبع فلاتر (ErrorWidget) بنسخة الإطلاق:
/// إذا انكسرت صفحة كاملة بتطلع رسالة وزر «رجوع للرئيسية» بدل ما يعلق المستخدم ويضطر يسكّر التطبيق،
/// وإذا انكسر عنصر صغير بيختفي بهدوء.
class EtmamErrorFallback extends StatelessWidget {
  const EtmamErrorFallback({required this.onGoHome, super.key});

  /// بيرجّع المستخدم للرئيسية (من main: الراوتر).
  final VoidCallback onGoHome;

  /// أصغر من هيك منعتبره عنصر جوا الصفحة، مش صفحة كاملة.
  static const double _pageMinHeight = 320;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxHeight < _pageMinHeight) return const SizedBox.shrink();
        final l10n = lookupAppLocalizations(Localizations.maybeLocaleOf(context) ?? const Locale('ar'));
        return Directionality(
          textDirection: l10n.localeName == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: ColoredBox(
            color: AppColors.scaffold,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(color: AppColors.lavender, shape: BoxShape.circle),
                      child: const AppIcon(AppIcons.info, size: 28, color: AppColors.primary),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.errorFallbackTitle,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.title.copyWith(color: AppColors.ink, decoration: TextDecoration.none),
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: onGoHome,
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Text(
                          l10n.errorFallbackAction,
                          style: AppTextStyles.button.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w700,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
