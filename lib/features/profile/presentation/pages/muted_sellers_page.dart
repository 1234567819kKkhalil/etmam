import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/features/profile/domain/entities/followed_seller.dart';
import 'package:etmam/features/profile/presentation/cubit/following_cubit.dart';
import 'package:etmam/features/profile/presentation/widgets/following_widgets.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// ST06B · كتم أشخاص بتتابعهم: المفتاح شغّال = الإشعارات مكتومة (بيضل متابع).
class MutedSellersPage extends StatelessWidget {
  const MutedSellersPage({super.key});

  static Future<void> _setMuted(BuildContext context, FollowedSeller seller, {required bool muted}) async {
    final cubit = context.read<FollowingCubit>();
    unawaited(HapticFeedback.selectionClick());
    final ok = await cubit.setNotifications(seller, enabled: !muted);
    if (!context.mounted || ok) return;
    context.showSnack(cubit.state.errorMessage ?? context.l10n.genericError, isError: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<FollowingCubit, FollowingState>(
      builder: (context, state) {
        final cubit = context.read<FollowingCubit>();
        return SettingsScaffold(
          title: l10n.muteFollowedTitle,
          children: [
            Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [BoxShadow(color: AppColors.softShadow, blurRadius: 12, offset: Offset(0, 4))],
              ),
              child: TextField(
                onChanged: cubit.search,
                textInputAction: TextInputAction.search,
                style: AppTextStyles.bodySm,
                decoration: InputDecoration(
                  filled: false,
                  hintText: l10n.searchSellersHint,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  prefixIcon: const Padding(
                    padding: EdgeInsetsDirectional.only(start: 14, end: 8),
                    child: AppIcon(AppIcons.search, size: 18, color: AppColors.textMuted),
                  ),
                  prefixIconConstraints: const BoxConstraints(),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.muteFollowedHint,
              style: AppTextStyles.caption.copyWith(color: AppColors.textMuted, height: 1.6),
            ),
            const SizedBox(height: 14),
            if (state.status != LoadStatus.ready && state.sellers.isEmpty)
              SettingsLoadView(status: state.status, message: state.errorMessage, onRetry: cubit.load)
            else if (state.sellers.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Text(
                  l10n.noFollowedMatch,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySm.copyWith(color: AppColors.textMuted),
                ),
              )
            else
              EtmamFadeUpIn(
                child: SettingsCard(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  children: [
                    for (final (index, seller) in state.sellers.indexed) ...[
                      if (index > 0) const Divider(height: 1, color: AppColors.divider),
                      _SellerRow(
                        seller: seller,
                        onChanged: (muted) => unawaited(_setMuted(context, seller, muted: muted)),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _SellerRow extends StatelessWidget {
  const _SellerRow({required this.seller, required this.onChanged});

  final FollowedSeller seller;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = !seller.notificationsOn;
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            FollowedAvatar(seller: seller, size: 44),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    seller.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                  ),
                  const SizedBox(height: 2),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Text(
                      muted ? l10n.mutedSellerBody : l10n.activeSellerBody,
                      key: ValueKey(muted),
                      style: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
                    ),
                  ),
                ],
              ),
            ),
            SettingsSwitch(value: muted, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}
