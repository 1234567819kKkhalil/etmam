import 'dart:ui' show ImageFilter;

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/features/home/domain/entities/story.dart';
import 'package:etmam/features/home/presentation/widgets/listing_kind_ui.dart';
import 'package:flutter/material.dart';

/// ظل أسود فوق (65%) وتحت (85%) عشان النصوص تبين على أي صورة.
class StoryShades extends StatelessWidget {
  const StoryShades({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SizedBox(
          height: 200,
          width: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xA6000000), Color(0x00000000)],
              ),
            ),
          ),
        ),
        Spacer(),
        SizedBox(
          height: 320,
          width: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x00000000), Color(0xD9000000)],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// شرايط التقدّم فوق (وحدة لكل قصة، بتتعبّى من اليمين).
class StoryProgressBars extends StatelessWidget {
  const StoryProgressBars({required this.count, required this.current, required this.progress, super.key});

  final int count;
  final int current;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < count; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: Container(
                height: 3,
                color: AppColors.white.withValues(alpha: 0.35),
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: i < current ? 1 : (i == current ? progress : 0),
                  heightFactor: 1,
                  child: const ColoredBox(color: AppColors.white),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// صورة صاحب القصة، اسمه، الوقت والمدينة، وأزرار ⋯ و ✕.
class StoryHeader extends StatelessWidget {
  const StoryHeader({
    required this.heroTag,
    required this.name,
    required this.subtitle,
    required this.onClose,
    required this.onMore,
    super.key,
    this.avatarUrl,
  });

  final String heroTag;
  final String? avatarUrl;
  final String name;
  final String subtitle;
  final VoidCallback onClose;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.white, width: 2),
          ),
          child: Hero(
            tag: heroTag,
            child: ClipOval(child: EtmamImage(avatarUrl)),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodyMd.copyWith(color: AppColors.white, fontWeight: FontWeight.w700, height: 1.2),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.tiny.copyWith(color: AppColors.white.withValues(alpha: 0.85), height: 1.2),
              ),
            ],
          ),
        ),
        _RoundButton(icon: AppIcons.more, label: l10n.more, onTap: onMore),
        const SizedBox(width: 8),
        _RoundButton(icon: AppIcons.x, label: l10n.close, onTap: onClose, iconSize: 18),
      ],
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, required this.label, required this.onTap, this.iconSize = 16});

  final String icon;
  final String label;
  final VoidCallback onTap;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: AppColors.white.withValues(alpha: 0.18),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: 32,
            child: Center(
              child: AppIcon(icon, size: iconSize, color: AppColors.white),
            ),
          ),
        ),
      ),
    );
  }
}

/// كرت الإعلان المربوط (زجاج مغبّش): النوع، العنوان، السعر، و«شوف الإعلان».
class StoryListingCard extends StatelessWidget {
  const StoryListingCard({required this.listing, required this.onOpen, super.key});

  final StoryListing listing;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final price = listing.price;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(offset: Offset(0, 24 * (1 - value)), child: child),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.white.withValues(alpha: 0.25)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(999)),
                  child: Text(
                    listing.kind.badgeLabel(l10n),
                    style: AppTextStyles.tiny.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  listing.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyLg.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        price == null ? l10n.priceOnRequest : CurrencyFormatter.format(price, listing.country),
                        style: AppTextStyles.bodyMd.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w500,
                          height: 1.2,
                        ),
                      ),
                    ),
                    Material(
                      color: AppColors.white,
                      shape: const StadiumBorder(),
                      child: InkWell(
                        onTap: onOpen,
                        customBorder: const StadiumBorder(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          child: Text(
                            l10n.viewListing,
                            style: AppTextStyles.caption.copyWith(
                              fontSize: 12.5,
                              color: AppColors.primaryInk,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// «رد على الستوري…» والقلب (بينبض لما ينضغط).
class StoryReplyBar extends StatefulWidget {
  const StoryReplyBar({
    required this.liked,
    required this.onLike,
    required this.onFocus,
    required this.onSend,
    super.key,
  });

  final bool liked;
  final VoidCallback onLike;
  final VoidCallback onFocus;
  final ValueChanged<String> onSend;

  @override
  State<StoryReplyBar> createState() => _StoryReplyBarState();
}

class _StoryReplyBarState extends State<StoryReplyBar> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() {
      if (_focus.hasFocus) widget.onFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _send(String text) {
    widget.onSend(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.white.withValues(alpha: 0.6), width: 1.2),
            ),
            child: TextField(
              controller: _controller,
              focusNode: _focus,
              textInputAction: TextInputAction.send,
              onSubmitted: _send,
              cursorColor: AppColors.white,
              style: AppTextStyles.bodySm.copyWith(color: AppColors.white),
              decoration: InputDecoration(
                hintText: l10n.storyReplyHint,
                hintStyle: AppTextStyles.bodySm.copyWith(color: AppColors.white),
                filled: false,
                isCollapsed: true,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 18),
        Semantics(
          button: true,
          toggled: widget.liked,
          label: l10n.like,
          child: GestureDetector(
            onTap: widget.onLike,
            child: TweenAnimationBuilder<double>(
              key: ValueKey(widget.liked),
              tween: Tween(begin: widget.liked ? 0.6 : 1, end: 1),
              duration: const Duration(milliseconds: 420),
              curve: Curves.elasticOut,
              builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
              child: AppIcon(
                widget.liked ? AppIcons.likeFilled : AppIcons.like,
                size: 26,
                color: widget.liked ? AppColors.secondary : AppColors.white,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}
