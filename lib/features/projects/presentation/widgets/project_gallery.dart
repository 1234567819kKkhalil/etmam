import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// معرض صور الإعلان (330): سحب بين الصور، صور مصغّرة («+3» على آخر وحدة)، «1 / 8»،
/// وأزرار الرجوع والمفضلة والمشاركة. الضغط على الصورة بيفتحها بشاشة كاملة.
class ProjectGallery extends StatefulWidget {
  const ProjectGallery({
    required this.images,
    required this.heroTag,
    required this.favorite,
    required this.onFavorite,
    required this.onShare,
    super.key,
    this.overlay,
    this.locked = false,
  });

  final List<String> images;

  /// فوق الصور (ختم «تم البيع»).
  final Widget? overlay;

  /// المشاريع الخاصة: الصور مغبّشة بقفل، وبدون صور مصغّرة ولا فتح بشاشة كاملة.
  final bool locked;
  final Object heroTag;
  final bool favorite;

  /// null = لسا التفاصيل ما وصلت (الأزرار بتطلع معطّلة).
  final VoidCallback? onFavorite;
  final VoidCallback? onShare;

  static const double height = 330;

  @override
  State<ProjectGallery> createState() => _ProjectGalleryState();
}

class _ProjectGalleryState extends State<ProjectGallery> {
  final _pages = PageController();
  int _index = 0;

  static const int _visibleThumbs = 5;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _goTo(int index) {
    unawaited(HapticFeedback.selectionClick());
    _pages.animateToPage(index, duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic);
  }

  void _openViewer() {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: false,
        barrierColor: Colors.black,
        transitionDuration: const Duration(milliseconds: 260),
        reverseTransitionDuration: const Duration(milliseconds: 220),
        pageBuilder: (_, _, _) => _PhotoViewer(images: widget.images, initial: _index),
        transitionsBuilder: (_, animation, _, child) => FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.images;
    final top = MediaQuery.paddingOf(context).top;
    final thumbs = images.length > _visibleThumbs ? _visibleThumbs : images.length;

    return SizedBox(
      height: ProjectGallery.height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            onTap: images.isEmpty || widget.locked ? null : _openViewer,
            child: PageView.builder(
              controller: _pages,
              itemCount: images.isEmpty ? 1 : images.length,
              onPageChanged: (index) => setState(() => _index = index),
              itemBuilder: (context, index) {
                final image = EtmamImage(images.isEmpty ? null : images[index]);
                return index == 0 ? Hero(tag: widget.heroTag, child: image) : image;
              },
            ),
          ),
          // ظل فوق (عشان الأزرار) وتحت (عشان الصور المصغّرة)
          const IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0, 0.35, 0.6, 1],
                  colors: [Color(0x66000000), Color(0x00000000), Color(0x00000000), Color(0x99000000)],
                ),
              ),
            ),
          ),
          if (widget.locked) const LockedPhotosOverlay(),
          ?widget.overlay,
          PositionedDirectional(
            top: top + 8,
            start: 16,
            end: 16,
            child: Row(
              children: [
                _CircleButton(
                  icon: AppIcons.arrowBack,
                  label: MaterialLocalizations.of(context).backButtonTooltip,
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                const Spacer(),
                _CircleButton(icon: AppIcons.share, label: context.l10n.share, onTap: widget.onShare),
                const SizedBox(width: 8),
                _FavoriteButton(favorite: widget.favorite, onTap: widget.onFavorite),
              ],
            ),
          ),
          if (images.length > 1 && !widget.locked)
            PositionedDirectional(
              start: 16,
              bottom: 40,
              child: Row(
                children: [
                  for (var i = 0; i < thumbs; i++) ...[
                    if (i > 0) const SizedBox(width: 8),
                    _Thumb(
                      image: images[i],
                      selected: i == _index || (i == thumbs - 1 && _index >= thumbs),
                      more: i == thumbs - 1 ? images.length - thumbs : 0,
                      onTap: () => _goTo(i),
                    ),
                  ],
                ],
              ),
            ),
          if (images.isNotEmpty && !widget.locked)
            PositionedDirectional(
              end: 16,
              bottom: 54,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.shade.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '${_index + 1} / ${images.length}',
                  textDirection: TextDirection.ltr,
                  style: AppTextStyles.caption.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                    height: 1.2,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// PVD · «الصور مقفولة»: غبش ودائرة قفل و«تواصل مع المعلن عشان تشوفها».
class LockedPhotosOverlay extends StatelessWidget {
  const LockedPhotosOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 11, sigmaY: 11),
        child: ColoredBox(
          color: AppColors.shade.withValues(alpha: 0.45),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                  child: const AppIcon(AppIcons.lock, color: AppColors.primary),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.lockedPhotosTitle,
                  style: AppTextStyles.bodyLg.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.lockedPhotosBody,
                  style: AppTextStyles.captionMedium.copyWith(color: AppColors.white, height: 1.2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.image, required this.selected, required this.more, required this.onTap});

  final String image;
  final bool selected;

  /// عدد الصور الباقية («+3»). صفر = ولا إشي.
  final int more;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        scale: selected ? 1.06 : 1,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutBack,
        child: AnimatedOpacity(
          opacity: selected ? 1 : 0.85,
          duration: const Duration(milliseconds: 200),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.white, width: selected ? 2.5 : 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(selected ? 9.5 : 11),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  EtmamImage(image),
                  if (more > 0)
                    ColoredBox(
                      color: Colors.black.withValues(alpha: 0.55),
                      child: Center(
                        child: Text(
                          '+$more',
                          textDirection: TextDirection.ltr,
                          style: AppTextStyles.bodyMd.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                            height: 1.2,
                          ),
                        ),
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

/// دائرة بيضا 92% (40) فوق الصورة.
class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, required this.label, required this.onTap});

  final String icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: AppColors.white.withValues(alpha: 0.92),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: 40,
            child: Center(child: AppIcon(icon, size: 20, color: AppColors.ink)),
          ),
        ),
      ),
    );
  }
}

/// القلب: بيتعبّى برتقالي وبينطّ لما ينضاف للمفضلة.
class _FavoriteButton extends StatelessWidget {
  const _FavoriteButton({required this.favorite, required this.onTap});

  final bool favorite;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      toggled: favorite,
      label: context.l10n.favorite,
      child: Material(
        color: AppColors.white.withValues(alpha: 0.92),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: 40,
            child: Center(
              child: TweenAnimationBuilder<double>(
                key: ValueKey(favorite),
                tween: Tween(begin: favorite ? 0.6 : 1, end: 1),
                duration: const Duration(milliseconds: 380),
                curve: Curves.elasticOut,
                builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
                child: favorite
                    ? const AppIcon(AppIcons.likeFilled, size: 20, color: AppColors.secondary)
                    : const AppIcon(AppIcons.heart, size: 20, color: AppColors.ink),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// الصور بشاشة كاملة: سحب بينهم وتكبير بإصبعين.
class _PhotoViewer extends StatefulWidget {
  const _PhotoViewer({required this.images, required this.initial});

  final List<String> images;
  final int initial;

  @override
  State<_PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<_PhotoViewer> {
  late final PageController _pages = PageController(initialPage: widget.initial);
  late int _index = widget.initial;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            PageView.builder(
              controller: _pages,
              itemCount: widget.images.length,
              onPageChanged: (index) => setState(() => _index = index),
              itemBuilder: (context, index) => InteractiveViewer(
                maxScale: 4,
                child: Center(child: EtmamImage(widget.images[index], fit: BoxFit.contain)),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: context.l10n.close,
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const AppIcon(AppIcons.x, size: 20, color: AppColors.white),
                    ),
                    const Spacer(),
                    Text(
                      '${_index + 1} / ${widget.images.length}',
                      textDirection: TextDirection.ltr,
                      style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.white),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
