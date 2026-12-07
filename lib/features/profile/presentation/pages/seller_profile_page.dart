import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_action_sheet.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_listings_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_profile_cubit.dart';
import 'package:etmam/features/profile/presentation/seller_actions.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_common.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_listings_grid.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_profile_sections.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// SP01 · بروفايل البائع: الغلاف، الهوية، الأرقام، التواصل، الثقة، النبذة،
/// الإعلانات (تاب «الإعلانات» و«تم البيع») والتقييمات والإبلاغ.
class SellerProfilePage extends StatefulWidget {
  const SellerProfilePage({super.key});

  @override
  State<SellerProfilePage> createState() => _SellerProfilePageState();
}

class _SellerProfilePageState extends State<SellerProfilePage> {
  final _reviewsKey = GlobalKey();
  SellerTab _tab = SellerTab.listings;

  /// فيجما: الغلاف 210 والهوية بتطلع فوقه بـ 54.
  static const double _coverHeight = 210;
  static const double _overlap = 54;

  void _selectTab(SellerTab tab) {
    unawaited(HapticFeedback.selectionClick());
    final listings = context.read<SellerListingsCubit>();
    switch (tab) {
      case SellerTab.reviews:
        // التقييمات تحت بنفس الصفحة: بننزل عليها
        final target = _reviewsKey.currentContext;
        if (target != null) {
          unawaited(Scrollable.ensureVisible(target, duration: const Duration(milliseconds: 450), curve: Curves.easeOutCubic));
        }
        return;
      case SellerTab.sold:
        unawaited(listings.selectKind(ListingKind.sold));
      case SellerTab.listings:
        unawaited(listings.selectKind(null));
    }
    setState(() => _tab = tab);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.surfaceSoft,
        body: BlocBuilder<SellerProfileCubit, SellerProfileState>(
          builder: (context, state) {
            final profile = state.profile;
            if (profile == null) {
              return state.status == LoadStatus.failure
                  ? _ErrorView(message: state.errorMessage, onRetry: context.read<SellerProfileCubit>().load)
                  : const _LoadingView();
            }
            return RefreshIndicator(
              color: AppColors.primary,
              edgeOffset: MediaQuery.paddingOf(context).top,
              onRefresh: () => Future.wait([
                context.read<SellerProfileCubit>().load(),
                context.read<SellerListingsCubit>().load(),
              ]),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Stack(
                      children: [
                        SellerCoverBackground(
                          height: _coverHeight,
                          child: _CoverBar(
                            title: context.l10n.sellerProfile,
                            following: profile.isFollowing,
                            onFollow: () => SellerActions.toggleFollow(context),
                            onShare: () => SellerActions.share(context, profile),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: _coverHeight - 44 + MediaQuery.paddingOf(context).top - _overlap),
                          child: SellerIdentity(profile: profile),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(16, 20, 16, 32 + MediaQuery.paddingOf(context).bottom),
                      child: _Body(
                        profile: profile,
                        tab: _tab,
                        reviewsKey: _reviewsKey,
                        onTab: _selectTab,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// رجوع، «بروفايل البائع» بالنص، ومتابعة ومشاركة.
class _CoverBar extends StatelessWidget {
  const _CoverBar({required this.title, required this.following, required this.onFollow, required this.onShare});

  final String title;
  final bool following;
  final VoidCallback onFollow;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, MediaQuery.paddingOf(context).top + 8, 16, 0),
      child: Align(
        alignment: Alignment.topCenter,
        child: Row(
          children: [
            CoverCircleButton(
              icon: AppIcons.arrowBack,
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onTap: () => Navigator.of(context).maybePop(),
            ),
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: AppTextStyles.title.copyWith(fontSize: 17, color: AppColors.white),
              ),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: CoverCircleButton(
                key: ValueKey(following),
                icon: following ? AppIcons.check : AppIcons.userPlus,
                tooltip: following ? l10n.unfollow : l10n.follow,
                onTap: onFollow,
              ),
            ),
            const SizedBox(width: 8),
            CoverCircleButton(icon: AppIcons.share, tooltip: l10n.share, onTap: onShare),
          ],
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.profile, required this.tab, required this.reviewsKey, required this.onTab});

  final SellerProfile profile;
  final SellerTab tab;
  final GlobalKey reviewsKey;
  final ValueChanged<SellerTab> onTab;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const gap = SizedBox(height: 20);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SellerStatsCard(stats: profile.stats),
        gap,
        SellerContactActions(
          onChat: () => SellerActions.chat(context, profile),
          onWhatsApp: () => SellerActions.whatsApp(context, profile),
          onCall: () => SellerActions.call(context, profile),
        ),
        gap,
        SellerTrustBadges(trust: profile.trust),
        if (profile.bio.isNotEmpty) ...[gap, SellerBioCard(bio: profile.bio)],
        gap,
        SellerTabs(selected: tab, counts: profile.listingCounts, onSelect: onTab),
        gap,
        _ListingsSection(profile: profile, soldTab: tab == SellerTab.sold),
        gap,
        Row(
          key: reviewsKey,
          children: [
            Expanded(
              child: Text(l10n.sellerTabReviews, style: AppTextStyles.title.copyWith(fontSize: 17, color: AppColors.ink)),
            ),
            if (profile.rating.count > 0)
              GestureDetector(
                onTap: () => SellerActions.allReviews(context, profile),
                child: Text(
                  l10n.seeAll,
                  style: AppTextStyles.labelMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                ),
              ),
          ],
        ),
        gap,
        SellerRatingSummary(rating: profile.rating),
        gap,
        EtmamSheetPillButton(
          label: l10n.rateSellerCta,
          fontSize: 14.5,
          onPressed: () => SellerActions.rate(context, profile),
        ),
        for (final review in profile.reviews) ...[gap, SellerReviewCard(review: review)],
        gap,
        ReportSellerTile(onTap: () => SellerActions.report(context, profile)),
      ],
    );
  }
}

/// شيبس النوع + أول 4 إعلانات + «عرض كل الإعلانات».
class _ListingsSection extends StatelessWidget {
  const _ListingsSection({required this.profile, required this.soldTab});

  final SellerProfile profile;
  final bool soldTab;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final counts = profile.listingCounts;
    return BlocBuilder<SellerListingsCubit, SellerListingsState>(
      builder: (context, state) {
        final cubit = context.read<SellerListingsCubit>();
        final total = soldTab ? counts.sold : (state.kind == null ? counts.all : counts.of(state.kind!));
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!soldTab) ...[
              SellerKindChips(counts: counts, selected: state.kind, onSelect: cubit.selectKind),
              const SizedBox(height: 20),
            ],
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: KeyedSubtree(
                key: ValueKey('${state.kind}-${state.status}'),
                child: switch (state.status) {
                  LoadStatus.loading => const SellerListingsGrid(items: [], loading: true),
                  LoadStatus.failure => _InlineMessage(
                    text: state.errorMessage ?? l10n.genericError,
                    action: l10n.retry,
                    onAction: cubit.load,
                  ),
                  LoadStatus.ready when state.items.isEmpty => _InlineMessage(text: l10n.sellerNoListings),
                  LoadStatus.ready => SellerListingsGrid(items: state.items),
                },
              ),
            ),
            if (total > 0) ...[
              const SizedBox(height: 20),
              OutlinedButton(
                onPressed: () => context.push(
                  AppRoutes.sellerListings(profile.id, kind: (soldTab ? ListingKind.sold : state.kind)?.apiValue),
                  extra: profile,
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary, width: 1.2),
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  textStyle: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700),
                ),
                child: Text(l10n.viewAllListings(total)),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _InlineMessage extends StatelessWidget {
  const _InlineMessage({required this.text, this.action, this.onAction});

  final String text;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          Text(text, textAlign: TextAlign.center, style: SellerText.muted.copyWith(fontSize: 13)),
          if (action != null) TextButton(onPressed: onAction, child: Text(action!)),
        ],
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SellerCoverBackground(
          height: 210,
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, MediaQuery.paddingOf(context).top + 8, 16, 0),
            child: Align(
              alignment: AlignmentDirectional.topStart,
              child: CoverCircleButton(
                icon: AppIcons.arrowBack,
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                onTap: () => Navigator.of(context).maybePop(),
              ),
            ),
          ),
        ),
        Transform.translate(
          offset: const Offset(0, -54),
          child: const Column(
            children: [
              EtmamSkeleton(width: 108, height: 108, shape: BoxShape.circle),
              SizedBox(height: 12),
              EtmamSkeleton(width: 140, height: 24, radius: 8),
              SizedBox(height: 10),
              EtmamSkeleton(width: 220, height: 14, radius: 7),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              EtmamSkeleton(height: 74, radius: 22),
              SizedBox(height: 20),
              EtmamSkeleton(height: 52, radius: 26),
              SizedBox(height: 20),
              EtmamSkeleton(height: 112, radius: 20),
            ],
          ),
        ),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String? message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: Column(
        children: [
          Align(
            alignment: AlignmentDirectional.topStart,
            child: IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const AppIcon(AppIcons.arrowBack, size: 22, color: AppColors.ink),
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            ),
          ),
          Expanded(
            child: Center(child: _InlineMessage(text: message ?? l10n.genericError, action: l10n.retry, onAction: onRetry)),
          ),
        ],
      ),
    );
  }
}
