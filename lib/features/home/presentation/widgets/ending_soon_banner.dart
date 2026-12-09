import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/time_ago.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_countdown.dart';
import 'package:flutter/material.dart';

/// بانر «3 مزادات تنتهي خلال ساعة!» البرتقالي بعدّاد حيّ (ساعات : دقائق : ثواني).
class EndingSoonBanner extends StatelessWidget {
  const EndingSoonBanner({required this.count, required this.endsAt, required this.onTap, super.key});

  final int count;
  final DateTime endsAt;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Semantics(
        button: true,
        label: l10n.endingSoonTitle(count),
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            height: 76,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppColors.secondary, Color(0xFFFF9466)]),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: AppColors.secondary.withValues(alpha: 0.30),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Stack(
              children: [
                _circle(left: -30, top: -40, size: 130, alpha: 0.12),
                _circle(left: 40, top: 70, size: 90, alpha: 0.10),
                _circle(left: 250, top: -50, size: 70, alpha: 0.08),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 14, end: 14),
                  child: Row(
                    children: [
                      const _PulsingGavel(),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.endingSoonTitle(count),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.bodySm.copyWith(
                                color: AppColors.white,
                                fontWeight: FontWeight.w700,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 9),
                            EtmamCountdown(
                              endsAt: endsAt,
                              builder: (context, left) => _Clock(left: left),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 28,
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(999)),
                        child: Text(
                          l10n.bidNow,
                          style: AppTextStyles.tiny.copyWith(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.secondaryDeep,
                            height: 1.2,
                          ),
                        ),
                      ),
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

  Widget _circle({required double left, required double top, required double size, required double alpha}) =>
      Positioned(
        left: left,
        top: top,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: alpha),
            shape: BoxShape.circle,
          ),
        ),
      );
}

/// «00 س : 48 د : 09 ث» — كل خانة بتقلب بحركة لما يتغيّر رقمها.
class _Clock extends StatelessWidget {
  const _Clock({required this.left});

  final Duration left;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Unit(value: left.hh, unit: l10n.unitHour),
        const _Colon(),
        _Unit(value: left.mm, unit: l10n.unitMinute),
        const _Colon(),
        _Unit(value: left.ss, unit: l10n.unitSecond),
      ],
    );
  }
}

class _Unit extends StatelessWidget {
  const _Unit({required this.value, required this.unit});

  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyles.caption.copyWith(color: AppColors.white, fontWeight: FontWeight.w700, height: 1.2);
    return Container(
      width: 36,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColors.white.withValues(alpha: 0.22), borderRadius: BorderRadius.circular(8)),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween(begin: const Offset(0, -0.4), end: Offset.zero).animate(animation),
            child: child,
          ),
        ),
        child: Text('$value $unit', key: ValueKey(value), style: style),
      ),
    );
  }
}

class _Colon extends StatelessWidget {
  const _Colon();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 2),
    child: Text(
      ':',
      style: AppTextStyles.bodyMd.copyWith(color: AppColors.white, fontWeight: FontWeight.w700),
    ),
  );
}

/// المطرقة بدايرة شفافة بتنبض بهدوء (تنبيه إنه الوقت عم يخلص).
class _PulsingGavel extends StatefulWidget {
  const _PulsingGavel();

  @override
  State<_PulsingGavel> createState() => _PulsingGavelState();
}

class _PulsingGavelState extends State<_PulsingGavel> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 1, end: 1.08).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut)),
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: AppColors.white.withValues(alpha: 0.22), shape: BoxShape.circle),
        child: const AppIcon(AppIcons.gavel, size: 22, color: AppColors.white),
      ),
    );
  }
}
