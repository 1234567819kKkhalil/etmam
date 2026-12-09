import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

/// 01 · Splash (فيجما 24:28): الشعار، «إتمام»، الوصف، ونقاط تحميل تحت.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      // المسجّل دخول بيروح عالرئيسية مباشرة، والجديد عالواجهة الافتتاحية
      final loggedIn = getIt<SessionManager>().isLoggedIn;
      context.go(loggedIn ? AppRoutes.home : AppRoutes.welcome);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Stack(
          children: [
            Center(
              // الشعار بيدخل بتكبير خفيف وظهور تدريجي
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) => Opacity(
                  opacity: value,
                  child: Transform.scale(scale: 0.88 + (0.12 * value), child: child),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(AppIcons.logoMark, width: 96, height: 96),
                    const SizedBox(height: 14),
                    Text(l10n.appName, style: AppTextStyles.display.copyWith(color: AppColors.primary)),
                    const SizedBox(height: 28),
                    Text(
                      l10n.splashTagline,
                      style: AppTextStyles.bodyMd.copyWith(color: AppColors.textTertiary),
                    ),
                  ],
                ),
              ),
            ),
            const PositionedDirectional(start: 0, end: 0, bottom: 68, child: _LoadingDots()),
          ],
        ),
      ),
    );
  }
}

/// 3 نقاط، النقطة النشطة طويلة (20) وبتتنقّل.
class _LoadingDots extends StatefulWidget {
  const _LoadingDots();

  @override
  State<_LoadingDots> createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<_LoadingDots> {
  static const _count = 3;
  int _active = _count - 1;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 450), (_) {
      if (mounted) setState(() => _active = (_active + 1) % _count);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < _count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == _active ? 20 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: i == _active ? AppColors.primary : AppColors.surfaceSunken,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
      ],
    );
  }
}
