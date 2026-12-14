import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/features/home/domain/entities/promo.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

/// كاروسيل البانرات الإعلانية لإتمام (فيجما Ad carousel 129:523): كل بانر صورة أو فيديو
/// وفوقه النص والزر. بيقلب لحاله (الصورة 4 ثواني والفيديو 8)، وبيوقف لما المستخدم يمسكه،
/// والنقطة الحالية بتطوّل وبتصير برتقالية.
class PromoCarousel extends StatefulWidget {
  const PromoCarousel({required this.promos, required this.onTap, super.key, this.onAddListing});

  final List<Promo> promos;
  final ValueChanged<Promo> onTap;

  /// زر «أضف إعلانك» الثابت فوق البانر (null = بدون زر).
  final VoidCallback? onAddListing;

  @override
  State<PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<PromoCarousel> {
  final _controller = PageController();
  Timer? _autoPlay;
  int _page = 0;

  static const Duration _imageInterval = Duration(seconds: 4);
  static const Duration _videoInterval = Duration(seconds: 8);

  @override
  void initState() {
    super.initState();
    _startAutoPlay();
  }

  /// مؤقّت لمرة وحدة على مدة البانر الحالي (الفيديو بياخد وقت أطول)، وبيتجدّد مع كل قلبة.
  void _startAutoPlay() {
    _autoPlay?.cancel();
    final promos = widget.promos;
    if (promos.length < 2) return;
    final current = promos[_page.clamp(0, promos.length - 1)];
    final interval = current.mediaType == PromoMediaType.video ? _videoInterval : _imageInterval;
    _autoPlay = Timer(interval, () {
      if (!_controller.hasClients) return;
      final next = (_page + 1) % promos.length;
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
          child: Stack(
            children: [
              Positioned.fill(child: _pages(promos)),
              // زر «أضف إعلانك» ثابت فوق البانر (ما بيتحرك مع القلب) وبارز
              if (widget.onAddListing != null)
                PositionedDirectional(
                  end: 34,
                  bottom: 12,
                  child: _PinnedAddButton(onTap: widget.onAddListing!),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _Dots(count: promos.length, current: _page),
      ],
    );
  }

  Widget _pages(List<Promo> promos) => Listener(
      // المستخدم ماسك البانر: وقّف القلب التلقائي، وبعد ما يترك رجّعه
      onPointerDown: (_) => _autoPlay?.cancel(),
      onPointerUp: (_) => _startAutoPlay(),
      onPointerCancel: (_) => _startAutoPlay(),
      child: PageView.builder(
        controller: _controller,
        itemCount: promos.length,
        onPageChanged: (page) {
          setState(() => _page = page);
          _startAutoPlay();
        },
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
            child: _PromoSlide(
              promo: promos[index],
              active: index == _page,
              onTap: () => widget.onTap(promos[index]),
            ),
          ),
        ),
      ),
  );
}

class _PromoSlide extends StatelessWidget {
  const _PromoSlide({required this.promo, required this.active, required this.onTap});

  final Promo promo;

  /// البانر الظاهر هلّق: الفيديو بيشتغل بس وهو ظاهر.
  final bool active;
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
            fit: StackFit.expand,
            children: [
              if (promo.mediaUrl case final media?) ...[
                // صورة أو فيديو الإعلان، وفوقه تظليل من جهة النص عشان يضل مقروء
                if (promo.mediaType == PromoMediaType.video)
                  _PromoVideo(url: media, posterUrl: promo.posterUrl, playing: active)
                else
                  EtmamImage(media),
                DecoratedBox(decoration: BoxDecoration(gradient: _mediaShade)),
              ] else ...[
                // الدوائر الزخرفية (مواقعها من فيجما، يسار البانر)
                _Blob(left: -60, top: -70, size: 200, color: style.glow),
                _Blob(left: -20, top: 80, size: 120, color: AppColors.white.withValues(alpha: 0.08)),
                _Blob(left: 250, top: -40, size: 90, color: AppColors.white.withValues(alpha: 0.07)),
                Positioned(
                  left: 8,
                  top: 22,
                  child: Opacity(opacity: 0.22, child: AppIcon(style.icon, size: 110, color: AppColors.white)),
                ),
              ],
              if (promo.mediaType == PromoMediaType.video && promo.mediaUrl != null)
                const PositionedDirectional(top: 14, end: 14, child: _VideoBadge()),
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

/// تظليل الصورة / الفيديو: غامق من جهة النص وبيخفّ للطرف التاني.
final LinearGradient _mediaShade = LinearGradient(
  begin: AlignmentDirectional.centerStart,
  end: AlignmentDirectional.centerEnd,
  colors: [
    AppColors.shade.withValues(alpha: 0.85),
    AppColors.shade.withValues(alpha: 0.4),
    AppColors.shade.withValues(alpha: 0.1),
  ],
  stops: const [0, 0.6, 1],
);

/// فيديو الإعلان: صامت وبيعيد لحاله، وبيشتغل بس والبانر ظاهر. لحد ما يحمّل (أو إذا فشل) بتطلع [posterUrl].
class _PromoVideo extends StatefulWidget {
  const _PromoVideo({required this.url, required this.playing, this.posterUrl});

  final String url;
  final String? posterUrl;
  final bool playing;

  @override
  State<_PromoVideo> createState() => _PromoVideoState();
}

class _PromoVideoState extends State<_PromoVideo> {
  late final VideoPlayerController _video = widget.url.startsWith('assets/')
      ? VideoPlayerController.asset(widget.url)
      : VideoPlayerController.networkUrl(Uri.parse(widget.url));
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    unawaited(_init());
  }

  Future<void> _init() async {
    try {
      await _video.initialize();
      await _video.setLooping(true);
      await _video.setVolume(0);
      if (!mounted) return;
      setState(() => _ready = true);
      _sync();
    } on Object {
      // ما في نت أو الفيديو خربان: بتضل صورة الغلاف
    }
  }

  void _sync() {
    if (!_ready) return;
    unawaited(widget.playing ? _video.play() : _video.pause());
  }

  @override
  void didUpdateWidget(covariant _PromoVideo oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.playing != widget.playing) _sync();
  }

  @override
  void dispose() {
    unawaited(_video.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = _video.value.size;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: _ready && size.width > 0
          ? FittedBox(
              key: const ValueKey('video'),
              fit: BoxFit.cover,
              clipBehavior: Clip.hardEdge,
              child: SizedBox(width: size.width, height: size.height, child: VideoPlayer(_video)),
            )
          : EtmamImage(widget.posterUrl, key: const ValueKey('poster')),
    );
  }
}

/// شارة ▶ «فيديو» الصغيرة بزاوية البانر.
class _VideoBadge extends StatelessWidget {
  const _VideoBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColors.white.withValues(alpha: 0.22), shape: BoxShape.circle),
      child: const AppIcon(AppIcons.play, size: 12, color: AppColors.white),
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
      child: Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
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
    PromoKind.realEstate => _PromoStyle(
      gradient: _purple,
      glow: AppColors.secondary.withValues(alpha: 0.22),
      icon: AppIcons.building,
      ctaColor: AppColors.primaryInk,
    ),
    PromoKind.cars => _PromoStyle(
      gradient: _purple,
      glow: AppColors.secondary.withValues(alpha: 0.22),
      icon: AppIcons.car,
      ctaColor: AppColors.primaryInk,
    ),
  };

  static const LinearGradient _purple = LinearGradient(colors: [Color(0xFF2A0759), Color(0xFF6B1FC4)]);

  final Gradient gradient;
  final Color glow;
  final String icon;
  final Color ctaColor;
}

/// «+ أضف إعلانك»: برتقالي بظل، وبينبض بهدوء عشان يلفت النظر.
class _PinnedAddButton extends StatefulWidget {
  const _PinnedAddButton({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_PinnedAddButton> createState() => _PinnedAddButtonState();
}

class _PinnedAddButtonState extends State<_PinnedAddButton> with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100))
    ..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 1, end: 1.06).animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut)),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppColors.white, width: 1.5),
          boxShadow: [
            BoxShadow(color: AppColors.secondary.withValues(alpha: 0.5), blurRadius: 16, offset: const Offset(0, 6)),
          ],
        ),
        child: Material(
          color: AppColors.secondary,
          borderRadius: BorderRadius.circular(999),
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(999),
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 10, end: 14, top: 7, bottom: 7),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                    child: const AppIcon(AppIcons.plus, size: 12, color: AppColors.secondary),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    context.l10n.addYourListing,
                    style: AppTextStyles.captionMedium.copyWith(
                      color: AppColors.white,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
