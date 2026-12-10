import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

/// محتوى شاشة النجاح البنفسجية (إنشاء حساب، الانضمام، تغيير كلمة المرور).
class AccountReadyArgs {
  const AccountReadyArgs({
    required this.title,
    required this.body,
    this.icon = AppIcons.check,
    this.actionLabel,
    this.actionRoute = AppRoutes.home,
    this.celebrate = true,
  });

  final String title;
  final String body;

  /// الأيقونة جوا الدائرة البرتقالية (صح، أو قفل بـ«تم تغيير كلمة المرور»).
  final String icon;

  /// نص الزر (افتراضياً «ابدأ الآن»).
  final String? actionLabel;
  final String actionRoute;

  /// قصاصات الاحتفال (بس لإنشاء الحساب).
  final bool celebrate;
}

/// «تم إنشاء حسابك» (فيجما 64:169)، «شكراً لك على انضمامك» (A06)
/// و«تم تغيير كلمة المرور» (65:452): خلفية بنفسجية، وشارة بتدخل بحركة.
class AccountReadyPage extends StatelessWidget {
  const AccountReadyPage({required this.args, super.key});

  final AccountReadyArgs args;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: PopScope(
        canPop: false,
        child: Scaffold(
          backgroundColor: AppColors.primary,
          body: SafeArea(
            child: Stack(
              children: [
                if (args.celebrate) const Positioned.fill(child: _Confetti()),
                // سهم رجوع: الحساب انعمل، فبيكمّل لنفس وجهة الزر بدل ما يرجع للتسجيل
                PositionedDirectional(
                  top: 8,
                  start: 16,
                  child: Semantics(
                    button: true,
                    label: MaterialLocalizations.of(context).backButtonTooltip,
                    child: InkResponse(
                      onTap: () => context.go(args.actionRoute),
                      radius: 22,
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: AppIcon(AppIcons.arrowBack, size: 22, color: AppColors.white),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
                  child: Column(
                    children: [
                      const Spacer(flex: 3),
                      _SuccessBadge(icon: args.icon),
                      const SizedBox(height: 34),
                      _FadeUp(
                        delay: const Duration(milliseconds: 250),
                        child: Text(
                          args.title,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.h1.copyWith(color: AppColors.white, height: 42 / 22),
                        ),
                      ),
                      const SizedBox(height: 14),
                      _FadeUp(
                        delay: const Duration(milliseconds: 350),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 11),
                          child: Text(
                            args.body,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.bodySm.copyWith(
                              color: AppColors.white.withValues(alpha: 0.78),
                              height: 23 / 13,
                            ),
                          ),
                        ),
                      ),
                      const Spacer(flex: 5),
                      EtmamPillButton(
                        label: args.actionLabel ?? context.l10n.startNow,
                        variant: EtmamPillVariant.whiteAccent,
                        onPressed: () => context.go(args.actionRoute),
                      ),
                      const SizedBox(height: 22),
                    ],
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

/// الشارة: مربع شفاف 148 ← أبيض 112 ← دائرة برتقالية 60 فيها الأيقونة.
class _SuccessBadge extends StatelessWidget {
  const _SuccessBadge({required this.icon});

  final String icon;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.elasticOut,
      builder: (context, value, child) => Transform.scale(scale: 0.6 + (0.4 * value), child: child),
      child: Container(
        width: 148,
        height: 148,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(44),
        ),
        child: Container(
          width: 112,
          height: 112,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(34)),
          child: Container(
            width: 60,
            height: 60,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
            child: AppIcon(icon, size: icon == AppIcons.check ? 32 : 30, color: AppColors.white),
          ),
        ),
      ),
    );
  }
}

class _FadeUp extends StatelessWidget {
  const _FadeUp({required this.child, required this.delay});

  final Widget child;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    const duration = Duration(milliseconds: 450);
    final total = duration + delay;
    final start = delay.inMilliseconds / total.inMilliseconds;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: total,
      curve: Interval(start, 1, curve: Curves.easeOut),
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(offset: Offset(0, 12 * (1 - value)), child: child),
      ),
      child: child,
    );
  }
}

/// القصاصات بأماكنها من فيجما (نسبة لعرض 390 وارتفاع 844).
class _Confetti extends StatelessWidget {
  const _Confetti();

  static const _pieces = <({double x, double y, double w, double h, bool orange, bool round})>[
    (x: 60, y: 96, w: 8, h: 8, orange: true, round: true),
    (x: 317, y: 74, w: 18, h: 7, orange: false, round: false),
    (x: 96, y: 194, w: 6, h: 6, orange: false, round: true),
    (x: 300, y: 216, w: 8, h: 8, orange: true, round: true),
    (x: 148, y: 58, w: 11, h: 4, orange: false, round: false),
    (x: 250, y: 42, w: 8, h: 8, orange: true, round: true),
  ];

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final sx = constraints.maxWidth / 390;
          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOut,
            builder: (context, value, _) => Stack(
              children: [
                for (final piece in _pieces)
                  Positioned(
                    left: piece.x * sx,
                    top: piece.y - (16 * (1 - value)),
                    child: Opacity(
                      opacity: value,
                      child: Transform.rotate(
                        angle: piece.round ? 0 : 0.5,
                        child: Container(
                          width: piece.w,
                          height: piece.h,
                          decoration: BoxDecoration(
                            color: piece.orange ? AppColors.secondary : AppColors.white.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(piece.round ? piece.w : 3),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
