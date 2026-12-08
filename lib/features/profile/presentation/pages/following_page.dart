import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_action_sheet.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/profile/domain/entities/followed_seller.dart';
import 'package:etmam/features/profile/presentation/cubit/following_cubit.dart';
import 'package:etmam/features/profile/presentation/widgets/following_widgets.dart';
import 'package:etmam/features/profile/presentation/widgets/unfollow_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// FO01–FO04 · المتابَعين: الهيدر، البحث فوق حافته، الترتيب، وكروت البائعين.
class FollowingPage extends StatelessWidget {
  const FollowingPage({super.key});

  static Future<void> _openSeller(BuildContext context, FollowedSeller seller) async {
    final cubit = context.read<FollowingCubit>();
    await context.push(AppRoutes.sellerProfile(seller.id));
    // ممكن يكون ألغى المتابعة أو شاف الجديد من البروفايل
    if (!cubit.isClosed) unawaited(cubit.load(silent: true));
  }

  /// FO02 ← FO04.
  static Future<void> _confirmUnfollow(BuildContext context, FollowedSeller seller) async {
    final cubit = context.read<FollowingCubit>();
    final l10n = context.l10n;
    final unfollow = await showEtmamActionSheet<bool>(
      context,
      builder: (_) => UnfollowSheet(
        seller: seller,
        onNotificationsChanged: (enabled) => unawaited(_setNotifications(context, cubit, seller, enabled: enabled)),
      ),
    );
    if (unfollow != true || !context.mounted) return;
    unawaited(HapticFeedback.mediumImpact());
    final removed = await cubit.unfollow(seller);
    if (!context.mounted) return;
    if (removed == null) {
      context.showSnack(cubit.state.errorMessage ?? l10n.genericError, isError: true);
      return;
    }
    showEtmamToast(
      context,
      title: l10n.unfollowedSeller(seller.name),
      subtitle: l10n.unfollowedToastBody,
      icon: AppIcons.info,
      actionLabel: l10n.undoAction,
      onAction: () => unawaited(cubit.undoUnfollow(removed)),
    );
  }

  static Future<void> _setNotifications(
    BuildContext context,
    FollowingCubit cubit,
    FollowedSeller seller, {
    required bool enabled,
  }) async {
    final ok = await cubit.setNotifications(seller, enabled: enabled);
    if (!context.mounted) return;
    final l10n = context.l10n;
    if (!ok) {
      context.showSnack(cubit.state.errorMessage ?? l10n.genericError, isError: true);
      return;
    }
    showEtmamToast(
      context,
      title: enabled ? l10n.followNotificationsOn(seller.name) : l10n.followNotificationsOff(seller.name),
      icon: enabled ? AppIcons.bell : AppIcons.bellOff,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FollowingCubit>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.surfaceSoft,
        body: BlocBuilder<FollowingCubit, FollowingState>(
          builder: (context, state) {
            final l10n = context.l10n;
            // FO03: ما بيتابع حدا أصلاً (مش نتيجة بحث فاضية)
            final empty = state.status == LoadStatus.ready && state.total == 0 && !state.isSearching;
            final header = FollowingHeader(subtitle: l10n.followingSubtitle(empty ? 0 : state.total));
            if (empty) {
              return Column(
                children: [
                  header,
                  const Expanded(child: _EmptyState()),
                ],
              );
            }
            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () => cubit.load(silent: true),
              child: CustomScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  // البحث 28 فوق آخر الهيدر (فيجما: الهيدر 200 والبحث من 172)
                  SliverToBoxAdapter(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Padding(padding: const EdgeInsets.only(bottom: 24), child: header),
                        PositionedDirectional(
                          start: 20,
                          end: 20,
                          bottom: 0,
                          child: FollowingSearchField(onChanged: cubit.search),
                        ),
                      ],
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                    sliver: SliverToBoxAdapter(
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: FollowingSortChips(
                          selected: state.sort,
                          onSelect: (sort) {
                            unawaited(HapticFeedback.selectionClick());
                            unawaited(cubit.setSort(sort));
                          },
                        ),
                      ),
                    ),
                  ),
                  ..._list(context, state),
                  SliverToBoxAdapter(child: SizedBox(height: MediaQuery.paddingOf(context).bottom + 24)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  List<Widget> _list(BuildContext context, FollowingState state) {
    final l10n = context.l10n;
    const padding = EdgeInsets.fromLTRB(16, 16, 16, 0);
    if (state.status == LoadStatus.loading && state.sellers.isEmpty) {
      return [
        SliverPadding(
          padding: padding,
          sliver: SliverList.separated(
            itemCount: 4,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (_, _) => const FollowedSellerSkeleton(),
          ),
        ),
      ];
    }
    if (state.status == LoadStatus.failure) {
      return [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(32, 40, 32, 0),
            child: Column(
              children: [
                Text(
                  state.errorMessage ?? l10n.genericError,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySm.copyWith(color: AppColors.textMuted),
                ),
                TextButton(
                  onPressed: () => unawaited(context.read<FollowingCubit>().load()),
                  child: Text(l10n.retry),
                ),
              ],
            ),
          ),
        ),
      ];
    }
    if (state.sellers.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(32, 40, 32, 0),
            child: Text(
              l10n.noFollowingResults,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMd.copyWith(color: AppColors.textMuted),
            ),
          ),
        ),
      ];
    }
    return [
      SliverPadding(
        padding: padding,
        sliver: SliverList.separated(
          itemCount: state.sellers.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final seller = state.sellers[index];
            return EtmamFadeUpIn(
              key: ValueKey(seller.id),
              delay: Duration(milliseconds: 40 * index.clamp(0, 6)),
              child: FollowedSellerTile(
                seller: seller,
                onTap: () => unawaited(_openSeller(context, seller)),
                onFollowed: () => unawaited(_confirmUnfollow(context, seller)),
              ),
            );
          },
        ),
      ),
    ];
  }
}

/// FO03 · «لسا ما تابعت حدا»: دائرة فاتحة 112 جواها دائرة متدرّجة 80 بأيقونة الأشخاص، و«تصفّح المشاريع».
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 36),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 112,
            height: 112,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.lavender, shape: BoxShape.circle),
            child: Container(
              width: 80,
              height: 80,
              alignment: Alignment.center,
              decoration: const BoxDecoration(gradient: AppColors.bubbleGradient, shape: BoxShape.circle),
              child: const AppIcon(AppIcons.users, size: 34, color: AppColors.white),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.noFollowingTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.h3.copyWith(fontSize: 20, color: AppColors.ink, height: 1.2),
          ),
          const SizedBox(height: 10),
          Text(
            l10n.noFollowingBody,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySm.copyWith(fontSize: 13.5, height: 22 / 13.5, color: AppColors.textMuted),
          ),
          const SizedBox(height: 16),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: AppColors.bubbleGradient,
              borderRadius: BorderRadius.circular(999),
              boxShadow: [
                BoxShadow(color: AppColors.primary.withValues(alpha: 0.25), blurRadius: 16, offset: const Offset(0, 6)),
              ],
            ),
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: () => context.go(AppRoutes.projects),
                borderRadius: BorderRadius.circular(999),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  child: Text(
                    l10n.browseProjects,
                    style: AppTextStyles.title.copyWith(fontSize: 16, color: AppColors.white, height: 1.2),
                  ),
                ),
              ),
            ),
          ),
          // فيجما: المحتوى أعلى من النص شوي
          const SizedBox(height: 60),
        ],
      ),
    );
  }
}
