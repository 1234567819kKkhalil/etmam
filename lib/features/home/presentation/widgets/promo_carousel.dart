import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/home/domain/entities/promo.dart';
import 'package:flutter/material.dart';

/// كاروسيل البانرات (فيجما Ad carousel 129:523): بيقلب لحاله كل 4 ثواني،
/// وبيوقف لما المستخدم يمسكه، والنقطة الحالية بتطوّل وبتصير برتقالية.
class PromoCarousel extends StatefulWidget {
  const PromoCarousel({required this.promos, required this.onTap, super.key});

  final List<Promo> promos;
  final ValueChanged<Promo> onTap;

  @override
  State<PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<PromoCarousel> {
  final _controller = PageController();
  Timer? _autoPlay;
  int _page = 0;

  static const Duration _interval = Duration(seconds: 4);

  @override
  void initState() {
    super.initState();
    _startAutoPlay();
  }

  void _startAutoPlay() {
    _autoPlay?.cancel();
    if (widget.promos.length < 2) return;
    _autoPlay = Timer.periodic(_interval, (_) {
      if (!_controller.hasClients) return;
      final next = (_page + 1) % widget.promos.length;
      _controller.animateToPage(next, duration: const Duration(milliseconds: 500), curve: Curves.easeOutCubic);
    });
  }

  @override
  void dispose() {
    _autoPlay?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final promos = widget.promos;
    return Column(
      children: [
        SizedBox(
          height: 150,
          child: Listener(
            // المستخدم ماسك البانر: وقّف القلب التلقائي، وبعد ما يترك رجّعه
            onPointerDown: (_) => _autoPlay?.cancel(),
            onPointerUp: (_) => _startAutoPlay(),
            onPointerCancel: (_) => _startAutoPlay(),
            child: PageView.builder(
              controller: _controller,
              itemCount: promos.length,
              onPageChanged: (page) => setState(() => _page = page),
              itemBuilder: (context, index) => AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  // البانر اللي طالع بيصغر شوي (عمق خفيف)
                  final page = _controller.hasClients && _controller.position.haveDimensions
                      ? _controller.page ?? _page.toDouble()
                      : _page.toDouble();
                  final distance = (page - index).abs().clamp(0.0, 1.0);
                  return Transform.scale(scale: 1 - (distance * 0.06), child: child);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: _PromoSlide(promo: promos[index], onTap: () => widget.onTap(promos[index])),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        _Dots(count: promos.length, current: _page),
      ],
    );
  }
}

class _PromoSlide extends StatelessWidget {
  const _PromoSlide({required this.promo, required this.onTap});

  final Promo promo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = _PromoStyle.of(promo.kind);

    return Semantics(
      button: true,
      label: '${promo.headline}، ${promo.cta}',
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(gradient: style.gradient, borderRadius: BorderRadius.circular(24)),
          child: Stack(
            children: [
              // الدوائر الزخرفية (مواقعها من فيجما، يسار البانر)
              _Blob(left: -60, top: -70, size: 200, color: style.glow),
              _Blob(left: -20, top: 80, size: 120, color: AppColors.white.withValues(alpha: 0.08)),
              _Blob(left: 250, top: -40, size: 90, color: AppColors.white.withValues(alpha: 0.07)),
              Positioned(
                left: 8,
                top: 22,
                child: Opacity(opacity: 0.22, child: AppIcon(style.icon, size: 110, color: AppColors.white)),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 20, end: 20, top: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        promo.tag,
                        style: AppTextStyles.tinyMedium.copyWith(color: AppColors.white, height: 1.2),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      promo.headline,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.title.copyWith(color: AppColors.white, fontSize: 17, height: 1.2),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      promo.body,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.tiny.copyWith(
                        color: AppColors.white.withValues(alpha: 0.85),
                        fontSize: 11.5,
                        height: 1.2,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      height: 32,
                      padding: const EdgeInsetsDirectional.only(start: 16, end: 10),
                      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(999)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            promo.cta,
                            style: AppTextStyles.captionMedium.copyWith(
                              color: style.ctaColor,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 12),
                          AppIcon(AppIcons.arrowNext, size: 14, color: style.ctaColor),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.left, required this.top, required this.size, required this.color});

  final double left;
  final double top;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == current ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == current ? AppColors.secondary : AppColors.borderMuted,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
      ],
    );
  }
}

/// ألوان كل نوع بانر (من فيجما).
class _PromoStyle {
  const _PromoStyle({required this.gradient, required this.glow, required this.icon, required this.ctaColor});

  factory _PromoStyle.of(PromoKind kind) => switch (kind) {
    PromoKind.auction => _PromoStyle(
      gradient: _purple,
      glow: AppColors.secondary.withValues(alpha: 0.22),
      icon: AppIcons.gavel,
      ctaColor: AppColors.primaryInk,
    ),
    PromoKind.financing => _PromoStyle(
      gradient: const LinearGradient(colors: [AppColors.secondary, Color(0xFFFF9A5C)]),
      glow: AppColors.white.withValues(alpha: 0.22),
      icon: AppIcons.coins,
      ctaColor: AppColors.secondaryDeep,
    ),
    PromoKind.listing => _PromoStyle(
      gradient: _purple,
      glow: const Color(0xFF9A94A6).withValues(alpha: 0.22),
      icon: AppIcons.store,
      ctaColor: AppColors.primaryInk,
    ),
  };

  static const LinearGradient _purple = LinearGradient(colors: [Color(0xFF2A0759), Color(0xFF6B1FC4)]);

  final Gradient gradient;
  final Color glow;
  final String icon;
  final Color ctaColor;
}
