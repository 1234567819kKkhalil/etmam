import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/phone_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/presentation/widgets/account_avatar.dart';
import 'package:flutter/material.dart';

/// ST01 · الهيدر البنفسجي (230) وكرت البروفايل طالع فوقه.
class AccountHeader extends StatelessWidget {
  const AccountHeader({required this.account, required this.onEdit, required this.onShare, super.key});

  /// null = لسا بيحمّل.
  final MyAccount? account;
  final VoidCallback onEdit;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final top = MediaQuery.paddingOf(context).top;
    return Stack(
      children: [
        // الخلفية البنفسجية بطول 230 (مع الستاتس بار)
        Container(
          height: 230 - 44 + top,
          decoration: const BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
            child: Stack(
              children: [
                _circle(left: 230, top: -100, size: 260, alpha: 0.08),
                _circle(left: -60, top: 120, size: 160, alpha: 0.06),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(16, top + 8, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 40,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Text(
                      l10n.profile,
                      style: AppTextStyles.h2.copyWith(fontSize: 22, color: AppColors.white, height: 1.2),
                    ),
                    PositionedDirectional(
                      end: 0,
                      child: Semantics(
                        button: true,
                        label: l10n.share,
                        child: Material(
                          color: AppColors.white.withValues(alpha: 0.16),
                          shape: const CircleBorder(),
                          child: InkWell(
                            onTap: onShare,
                            customBorder: const CircleBorder(),
                            child: const SizedBox.square(
                              dimension: 40,
                              child: Center(child: AppIcon(AppIcons.share, size: 18, color: AppColors.white)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _ProfileCard(account: account, onEdit: onEdit),
            ],
          ),
        ),
      ],
    );
  }

  Widget _circle({required double left, required double top, required double size, required double alpha}) {
    return Positioned(
      left: left,
      top: top,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.white.withValues(alpha: alpha),
        ),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.account, required this.onEdit});

  final MyAccount? account;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final account = this.account;
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [BoxShadow(color: AppColors.softShadow, blurRadius: 24, offset: Offset(0, 10))],
      ),
      child: account == null
          ? const Column(
              children: [
                Row(
                  children: [
                    EtmamSkeleton(width: 68, height: 68, shape: BoxShape.circle),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          EtmamSkeleton(width: 130, height: 18, radius: 9),
                          SizedBox(height: 8),
                          EtmamSkeleton(width: 100, height: 12, radius: 6),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 22),
                EtmamSkeleton(height: 38, radius: 12),
              ],
            )
          : Column(
              children: [
                Row(
                  children: [
                    AccountAvatar(url: account.avatarUrl, size: 68, ring: true),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  account.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.title.copyWith(fontSize: 19, color: AppColors.ink, height: 1.2),
                                ),
                              ),
                              if (account.verification.isVerified) ...[
                                const SizedBox(width: 4),
                                const AppIcon(AppIcons.verified, size: 16, color: AppColors.verifiedBadge),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            PhoneFormatter.display(account.phone),
                            textDirection: TextDirection.ltr,
                            style: AppTextStyles.caption.copyWith(color: AppColors.textMuted, height: 1.2),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: AppColors.lilac, borderRadius: BorderRadius.circular(999)),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const AppIcon(AppIcons.user, size: 12, color: AppColors.primary),
                                const SizedBox(width: 4),
                                Text(
                                  l10n.greetingWelcome,
                                  style: AppTextStyles.tiny.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Semantics(
                      button: true,
                      label: l10n.editProfile,
                      child: Material(
                        color: AppColors.lavender,
                        shape: const CircleBorder(),
                        child: InkWell(
                          onTap: onEdit,
                          customBorder: const CircleBorder(),
                          child: const SizedBox.square(
                            dimension: 38,
                            child: Center(child: AppIcon(AppIcons.edit, size: 16, color: AppColors.primary)),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Divider(height: 1, color: AppColors.divider),
                ),
                Row(
                  children: [
                    for (final (value, label) in [
                      (account.myBidsCount, l10n.statMyBidsShort),
                      (account.myAdsCount, l10n.statMyAdsShort),
                      (account.favoritesCount, l10n.statFavorites),
                    ])
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              '$value',
                              style: AppTextStyles.h2.copyWith(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: AppColors.primary,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(label, style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted)),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
            ),
    );
  }
}

/// ST01 · «عندك مشروع للبيع؟» البرتقالي مع «أضف إعلان».
class BecomeSellerBanner extends StatelessWidget {
  const BecomeSellerBanner({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [AppColors.secondary, AppColors.expired]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: AppColors.secondary.withValues(alpha: 0.3), blurRadius: 18, offset: const Offset(0, 8)),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.becomeSellerTitle,
                  style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.white, height: 1.2),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.becomeSellerBody,
                  style: AppTextStyles.tinyMedium.copyWith(color: AppColors.white.withValues(alpha: 0.9), height: 1.3),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Material(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(999),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(999),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const AppIcon(AppIcons.plus, size: 14, color: AppColors.secondary),
                    const SizedBox(width: 6),
                    Text(
                      l10n.addListingShort,
                      style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.secondary),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
