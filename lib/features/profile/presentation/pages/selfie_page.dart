import 'dart:async';
import 'dart:math' as math;

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/features/profile/presentation/cubit/verification_cubits.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// ST05-2 · السيلفي (خطوة 3 من 3): إطار بيضاوي منقّط، وزر الالتقاط.
/// الكاميرا الأمامية بتنفتح من زر الالتقاط، والصورة بتطلع جوّا الإطار قبل الإرسال.
class SelfiePage extends StatelessWidget {
  const SelfiePage({super.key});

  Future<void> _shutter(BuildContext context) async {
    final cubit = context.read<SelfieCubit>();
    if (cubit.state.path == null) {
      await cubit.capture();
      if (cubit.state.path != null) unawaited(HapticFeedback.lightImpact());
      return;
    }
    final verification = await cubit.submit();
    if (!context.mounted) return;
    if (verification == null) {
      context.showSnack(cubit.state.errorMessage ?? context.l10n.genericError, isError: true);
      return;
    }
    unawaited(HapticFeedback.mediumImpact());
    context.pushReplacement(AppRoutes.verificationSent, extra: verification);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final top = MediaQuery.paddingOf(context).top;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: BlocBuilder<SelfieCubit, SelfieState>(
        builder: (context, state) {
          final cubit = context.read<SelfieCubit>();
          final captured = state.path != null;
          return Scaffold(
            backgroundColor: AppColors.shade,
            body: Padding(
              padding: EdgeInsets.fromLTRB(20, top + 6, 20, 0),
              child: Column(
                children: [
                  SizedBox(
                    height: 44,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        _Badge(label: l10n.verifyStepOf(3, 3)),
                        PositionedDirectional(
                          end: 0,
                          child: SettingsCircleButton(
                            icon: AppIcons.x,
                            label: MaterialLocalizations.of(context).closeButtonTooltip,
                            background: AppColors.white.withValues(alpha: 0.12),
                            color: AppColors.white,
                            onTap: () => context.pop(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(l10n.selfieTitle, style: AppTextStyles.h2.copyWith(fontSize: 21, color: AppColors.white)),
                  const SizedBox(height: 6),
                  Text(
                    l10n.selfieBody,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.caption.copyWith(color: AppColors.white.withValues(alpha: 0.65)),
                  ),
                  Expanded(
                    child: Center(
                      child: AspectRatio(
                        aspectRatio: 0.75,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 18),
                          child: _FaceFrame(path: state.path),
                        ),
                      ),
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: captured
                        ? Container(
                            key: const ValueKey('detected'),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const AppIcon(AppIcons.check, size: 13, color: AppColors.white),
                                const SizedBox(width: 6),
                                Text(
                                  l10n.faceDetected,
                                  style: AppTextStyles.caption.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.white,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox(key: ValueKey('none'), height: 29),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      for (final tip in [l10n.selfieTipStraight, l10n.selfieTipLight, l10n.selfieTipGlasses])
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            tip,
                            style: AppTextStyles.tinyMedium.copyWith(color: AppColors.white.withValues(alpha: 0.85)),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 28 + MediaQuery.paddingOf(context).bottom * 0.5),
                  SizedBox(
                    height: 84,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        _Shutter(
                          busy: state.submitting,
                          ready: captured,
                          label: captured ? l10n.sendSelfie : l10n.takeSelfie,
                          onTap: () => unawaited(_shutter(context)),
                        ),
                        PositionedDirectional(
                          end: 24,
                          child: SettingsCircleButton(
                            icon: captured ? AppIcons.x : AppIcons.camera,
                            label: captured ? l10n.retake : l10n.fromGallery,
                            background: AppColors.white.withValues(alpha: 0.12),
                            color: AppColors.white,
                            onTap: captured ? cubit.retake : () => unawaited(cubit.capture(fromCamera: false)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24 + MediaQuery.paddingOf(context).bottom),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w800, color: AppColors.white),
      ),
    );
  }
}

/// الإطار البيضاوي: توهّج بنفسجي وحدود منقّطة، والصورة جوّاه بعد الالتقاط.
class _FaceFrame extends StatelessWidget {
  const _FaceFrame({required this.path});

  final String? path;

  @override
  Widget build(BuildContext context) {
    final path = this.path;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.elliptical(200, 260)),
        boxShadow: [BoxShadow(color: AppColors.violet.withValues(alpha: 0.35), blurRadius: 60, spreadRadius: 4)],
      ),
      child: CustomPaint(
        foregroundPainter: _DashedOvalPainter(color: AppColors.violet.withValues(alpha: 0.9)),
        child: ClipOval(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: path == null
                ? ColoredBox(key: const ValueKey('empty'), color: AppColors.primaryDark.withValues(alpha: 0.45))
                : SizedBox.expand(
                    key: ValueKey(path),
                    child: EtmamImage(path, placeholderIcon: AppIcons.user),
                  ),
          ),
        ),
      ),
    );
  }
}

class _DashedOvalPainter extends CustomPainter {
  _DashedOvalPainter({required this.color});

  final Color color;

  static const int _dashes = 44;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    final rect = Rect.fromLTWH(1.5, 1.5, size.width - 3, size.height - 3);
    const sweep = 2 * math.pi / _dashes;
    for (var index = 0; index < _dashes; index++) {
      canvas.drawArc(rect, index * sweep, sweep * 0.55, false, paint);
    }
  }

  @override
  bool shouldRepaint(_DashedOvalPainter oldDelegate) => oldDelegate.color != color;
}

/// زر الالتقاط: دائرة بيضاء 72 بإطار، وبعد الالتقاط بتصير بنفسجية بسهم الإرسال.
class _Shutter extends StatelessWidget {
  const _Shutter({required this.busy, required this.ready, required this.label, required this.onTap});

  final bool busy;
  final bool ready;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: busy ? null : onTap,
        child: Container(
          width: 84,
          height: 84,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.white, width: 4),
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            alignment: Alignment.center,
            decoration: BoxDecoration(shape: BoxShape.circle, color: ready ? AppColors.primary : AppColors.white),
            child: busy
                ? const SizedBox.square(
                    dimension: 24,
                    child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.white),
                  )
                : ready
                ? const AppIcon(AppIcons.arrowUp, size: 26, color: AppColors.white)
                : null,
          ),
        ),
      ),
    );
  }
}
