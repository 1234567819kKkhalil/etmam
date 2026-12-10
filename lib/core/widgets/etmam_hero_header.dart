import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

/// الهيدر البنفسجي بزوايا مدوّرة من تحت (إنشاء حساب، تسجيل الدخول، رمز التحقق...).
/// - [progress] (0..1): شريط الخطوات البرتقالي تحت العنوان.
/// - [bottom]: أي محتوى إضافي تحت (مثلاً خطوات رمز التحقق).
/// - [showLogo]: شعار «إتمام» بالنص وسهم الرجوع ع الطرف (تسجيل الدخول، فيجما 65:174).
///
/// المسافات من فيجما (58:57): السهم 8 تحت الستاتس بار، العنوان 16 تحت السهم،
/// الوصف 4 تحت العنوان، و28 تحت لآخر الهيدر.
class EtmamHeroHeader extends StatelessWidget {
  const EtmamHeroHeader({
    required this.title,
    super.key,
    this.subtitle,
    this.onBack,
    this.progress,
    this.bottom,
    this.showLogo = false,
  });

  final bool showLogo;

  final String title;
  final String? subtitle;

  /// إذا null بيرجع للشاشة اللي قبل (وإذا ما في، للواجهة الافتتاحية).
  final VoidCallback? onBack;
  final double? progress;
  final Widget? bottom;

  static const LinearGradient _progressGradient = LinearGradient(
    colors: [Color(0xFFFF9E52), AppColors.secondary],
    begin: AlignmentDirectional.centerEnd,
    end: AlignmentDirectional.centerStart,
  );

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;

    // مع الشعار (فيجما 65:174): الشعار 16 تحت الستاتس بار، العنوان 24 تحته، و38 تحت لآخر الهيدر
    // مع الخطوات (فيجما 65:290): الشرايط 18 تحت الوصف، و21 تحت التسميات لآخر الهيدر
    final bottomPadding = progress != null ? 12.0 : (bottom != null ? 21.0 : (showLogo ? 38.0 : 28.0));

    return Container(
      width: double.infinity,
      padding: EdgeInsetsDirectional.fromSTEB(AppSizes.lg, topInset + (showLogo ? 16 : 8), AppSizes.lg, bottomPadding),
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showLogo)
            // الشعار بالنص وسهم الرجوع ع الطرف (كل شاشة فيها رجوع)
            SizedBox(
              height: 32,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const _HeroLogo(),
                  PositionedDirectional(start: 0, child: _BackArrow(onBack: onBack)),
                ],
              ),
            )
          else
            _BackArrow(onBack: onBack),
          SizedBox(height: showLogo ? 24 : 16),
          Text(title, style: AppTextStyles.h1.copyWith(color: AppColors.white)),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: AppTextStyles.bodySm.copyWith(
                color: AppColors.white.withValues(alpha: 0.75),
                height: showLogo || bottom != null ? 20 / 13 : null,
              ),
            ),
          ],
          if (progress != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: Container(
                height: 6,
                color: AppColors.white.withValues(alpha: 0.25),
                alignment: AlignmentDirectional.centerStart,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: progress!.clamp(0.0, 1.0)),
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) => FractionallySizedBox(
                    widthFactor: value,
                    heightFactor: 1,
                    child: const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: _progressGradient,
                        borderRadius: BorderRadius.all(Radius.circular(3)),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
          if (bottom != null) ...[const SizedBox(height: 18), bottom!],
        ],
      ),
    );
  }
}

/// سهم الرجوع الأبيض. إذا ما في شاشة قبل (مثلاً فتحها رابط أو تحويل من الحارس) بيرجع للرئيسية.
class _BackArrow extends StatelessWidget {
  const _BackArrow({this.onBack});

  final VoidCallback? onBack;

  void _back(BuildContext context) {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.maybePop();
    } else {
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: MaterialLocalizations.of(context).backButtonTooltip,
      child: InkResponse(
        onTap: onBack ?? () => _back(context),
        radius: 22,
        child: const AppIcon(AppIcons.arrowBack, size: 22, color: AppColors.white),
      ),
    );
  }
}

/// «إتمام» + الشعار الأبيض 32 (فيجما 65:245).
class _HeroLogo extends StatelessWidget {
  const _HeroLogo();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(AppIcons.logoMarkWhite, width: 32, height: 32),
        const SizedBox(width: 10),
        Text(context.l10n.appName, style: AppTextStyles.h3.copyWith(color: AppColors.white)),
      ],
    );
  }
}
