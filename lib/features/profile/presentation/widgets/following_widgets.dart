import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/profile/domain/entities/followed_seller.dart';
import 'package:flutter/material.dart';

/// FO01 · الهيدر البنفسجي (200 مع الستاتس بار، زوايا 32 من تحت): رجوع، «المتابَعين» 22، وسطر العدد 13.
class FollowingHeader extends StatelessWidget {
  const FollowingHeader({required this.subtitle, super.key});

  final String subtitle;

  static const double height = 200;

  static const LinearGradient _gradient = LinearGradient(
    begin: Alignment(-0.37, -1),
    end: Alignment(0.37, 1),
    colors: [AppColors.primaryGradientStart, AppColors.primary],
    stops: [0.14, 0.86],
  );

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
      child: Container(
        // فيجما 200 مع ستاتس بار 44
        height: height - 44 + top,
        decoration: const BoxDecoration(gradient: _gradient),
        child: Stack(
          children: [
            _circle(left: 240, top: -90, size: 220, alpha: 0.10),
            _circle(left: -40, top: 110 - 44 + top, size: 120, alpha: 0.08),
            Padding(
              padding: EdgeInsets.fromLTRB(16, top + 8, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Tooltip(
                    message: MaterialLocalizations.of(context).backButtonTooltip,
                    child: Material(
                      color: AppColors.white.withValues(alpha: 0.18),
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => Navigator.of(context).maybePop(),
                        child: const SizedBox.square(
                          dimension: 40,
                          child: Center(child: AppIcon(AppIcons.arrowBack, size: 20, color: AppColors.white)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 4),
                    child: Text(
                      context.l10n.followingTitle,
                      style: AppTextStyles.h2.copyWith(fontSize: 22, color: AppColors.white, height: 1.2),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 4),
                    child: Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelMd.copyWith(color: AppColors.white.withValues(alpha: 0.8), height: 1.2),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circle({required double left, required double top, required double size, required double alpha}) {
    return Positioned(
      left: left,
      top: top,
      child: IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.white.withValues(alpha: alpha),
          ),
        ),
      ),
    );
  }
}

/// البحث الأبيض فوق حافة الهيدر: 52 ارتفاع، زوايا 18، حدود #EDE8F7 وظل بنفسجي.
class FollowingSearchField extends StatelessWidget {
  const FollowingSearchField({required this.onChanged, super.key});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: AppColors.divider),
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withValues(alpha: 0.14), blurRadius: 24, offset: const Offset(0, 8)),
        ],
      ),
      child: TextField(
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        cursorColor: AppColors.primary,
        style: AppTextStyles.bodyMd.copyWith(fontSize: 15, color: AppColors.ink),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.white,
          isDense: true,
          hintText: context.l10n.searchSellersHint,
          hintStyle: AppTextStyles.bodyMd.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: AppColors.textMuted,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
          prefixIcon: const Padding(
            padding: EdgeInsetsDirectional.only(start: 16, end: 10),
            child: AppIcon(AppIcons.search, size: 20, color: AppColors.textMuted),
          ),
          prefixIconConstraints: const BoxConstraints(),
          border: border,
          enabledBorder: border,
          focusedBorder: border.copyWith(borderSide: const BorderSide(color: AppColors.primary, width: 1.2)),
        ),
      ),
    );
  }
}

/// ترتيب: كبسولات (14×7) بمسافة 8، المختار بالتدرّج.
class FollowingSortChips extends StatelessWidget {
  const FollowingSortChips({required this.selected, required this.onSelect, super.key});

  final FollowingSort selected;
  final ValueChanged<FollowingSort> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Wrap(
      spacing: 8,
      children: [
        for (final (sort, label) in [
          (FollowingSort.newest, l10n.sortNewest),
          (FollowingSort.hasNew, l10n.sortHasNew),
          (FollowingSort.topRated, l10n.sortTopRated),
        ])
          Semantics(
            button: true,
            selected: sort == selected,
            child: GestureDetector(
              onTap: () => onSelect(sort),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  gradient: sort == selected ? AppColors.bubbleGradient : null,
                  color: sort == selected ? null : AppColors.white,
                  borderRadius: BorderRadius.circular(999),
                  border: sort == selected ? null : Border.all(color: AppColors.divider),
                ),
                child: Text(
                  label,
                  style: AppTextStyles.labelMd.copyWith(
                    fontSize: 12.5,
                    height: 1.2,
                    fontWeight: sort == selected ? FontWeight.w700 : FontWeight.w500,
                    color: sort == selected ? AppColors.white : AppColors.textMuted,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// FO01 · كرت البائع (14×12، زوايا 20): الصورة 58، الاسم 15 مع التوثيق، التقييم والإعلانات، «2 إعلان جديد»، وزر «متابَع ✓».
class FollowedSellerTile extends StatelessWidget {
  const FollowedSellerTile({required this.seller, required this.onTap, required this.onFollowed, super.key});

  final FollowedSeller seller;
  final VoidCallback onTap;

  /// زر «متابَع» ← شيت إلغاء المتابعة (FO02).
  final VoidCallback onFollowed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: AppColors.softShadow, blurRadius: 16, offset: Offset(0, 6))],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                FollowedAvatar(seller: seller),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              seller.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.ink, height: 1.2),
                            ),
                          ),
                          if (seller.verified) ...[
                            const SizedBox(width: 5),
                            Container(
                              width: 16,
                              height: 16,
                              alignment: Alignment.center,
                              decoration: const BoxDecoration(color: AppColors.verifiedBadge, shape: BoxShape.circle),
                              child: const AppIcon(AppIcons.check, size: 10, color: AppColors.white),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const AppIcon(AppIcons.starFilled, size: 13, color: AppColors.star),
                          const SizedBox(width: 6),
                          Text(
                            seller.rating.toStringAsFixed(1),
                            style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              [
                                l10n.sellerListingsCount(seller.activeListings),
                                if (seller.city.isNotEmpty) seller.city,
                              ].join(' · '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.caption.copyWith(
                                fontWeight: FontWeight.w500,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (seller.hasNew) ...[
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.secondarySoft,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            l10n.newListingsBadge(seller.newListings),
                            style: AppTextStyles.tiny.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.secondary,
                              height: 1.2,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                _FollowedButton(onTap: onFollowed, muted: !seller.notificationsOn),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// صورة 58: إذا نزّل جديد بتطلع بحلقة متدرّجة (58 ← أبيض 52 ← الصورة 48) ونقطة بنفسجية 13.
class FollowedAvatar extends StatelessWidget {
  const FollowedAvatar({required this.seller, super.key, this.size = 58});

  final FollowedSeller seller;
  final double size;

  @override
  Widget build(BuildContext context) {
    final image = ClipOval(
      child: ColoredBox(
        color: AppColors.lavender,
        child: EtmamImage(seller.avatarUrl, placeholderIcon: AppIcons.user),
      ),
    );
    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: seller.hasNew
                ? DecoratedBox(
                    decoration: const BoxDecoration(shape: BoxShape.circle, gradient: AppColors.storyRing),
                    child: Padding(
                      padding: EdgeInsets.all(size * 3 / 58),
                      child: DecoratedBox(
                        decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.white),
                        child: Padding(padding: EdgeInsets.all(size * 2 / 58), child: image),
                      ),
                    ),
                  )
                : image,
          ),
          if (seller.online)
            PositionedDirectional(
              end: size * 5 / 58,
              top: size * 40 / 58,
              child: Container(
                width: 13,
                height: 13,
                decoration: BoxDecoration(
                  color: AppColors.verifiedBadge,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// «متابَع ✓»: لافندر (12×8) ونص 12.5 بولد بنفسجي. إذا الإشعارات موقّفة بيطلع جرس مشطوب بدل الصح.
class _FollowedButton extends StatelessWidget {
  const _FollowedButton({required this.onTap, required this.muted});

  final VoidCallback onTap;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.lavender,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.followedButton,
                style: AppTextStyles.labelMd.copyWith(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                  height: 1.2,
                ),
              ),
              const SizedBox(width: 4),
              AppIcon(muted ? AppIcons.bellOff : AppIcons.check, size: 14, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class FollowedSellerSkeleton extends StatelessWidget {
  const FollowedSellerSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(20)),
      child: const Row(
        children: [
          EtmamSkeleton(width: 58, height: 58, shape: BoxShape.circle),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EtmamSkeleton(width: 120, height: 14, radius: 7),
                SizedBox(height: 8),
                EtmamSkeleton(width: 150, height: 12, radius: 6),
              ],
            ),
          ),
          SizedBox(width: 12),
          EtmamSkeleton(width: 72, height: 32, radius: 16),
        ],
      ),
    );
  }
}
