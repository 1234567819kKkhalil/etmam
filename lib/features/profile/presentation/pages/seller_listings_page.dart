import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/home/presentation/widgets/listing_card.dart';
import 'package:etmam/features/profile/domain/entities/seller_listing.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_listings_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_profile_cubit.dart';
import 'package:etmam/features/profile/presentation/seller_actions.dart';
import 'package:etmam/features/profile/presentation/seller_ui.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_common.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_listings_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// SP02 · كل إعلانات البائع: غلاف صغير فيه البائع، شيبس النوع، الترتيب، وشبكة بتتحمّل صفحات.
class SellerListingsPage extends StatelessWidget {
  const SellerListingsPage({super.key});

  static const double _coverHeight = 170;

  Future<void> _pickSort(BuildContext context) async {
    final cubit = context.read<SellerListingsCubit>();
    final l10n = context.l10n;
    final picked = await showEtmamBottomSheet<SellerListingsSort>(
      context,
      title: l10n.sortBy,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final sort in SellerListingsSort.values)
            Builder(
              builder: (context) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  sort.label(l10n),
                  style: AppTextStyles.bodyMd.copyWith(
                    fontWeight: sort == cubit.state.sort ? FontWeight.w700 : FontWeight.w400,
                    color: sort == cubit.state.sort ? AppColors.primaryInk : AppColors.ink,
                  ),
                ),
                trailing: sort == cubit.state.sort
                    ? const AppIcon(AppIcons.check, size: 18, color: AppColors.primary)
                    : null,
                onTap: () => Navigator.of(context).pop(sort),
              ),
            ),
        ],
      ),
    );
    if (picked != null) unawaited(cubit.changeSort(picked));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final profile = context.select<SellerProfileCubit, SellerProfile?>((cubit) => cubit.state.profile);
    final bottom = MediaQuery.paddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.surfaceSoft,
        body: BlocBuilder<SellerListingsCubit, SellerListingsState>(
          builder: (context, state) {
            final cubit = context.read<SellerListingsCubit>();
            return NotificationListener<ScrollNotification>(
              // قرّب عالآخر؟ حمّل الصفحة الجاية
              onNotification: (notification) {
                if (notification.metrics.extentAfter < 500) unawaited(cubit.loadMore());
                return false;
              },
              child: RefreshIndicator(
                color: AppColors.primary,
                edgeOffset: MediaQuery.paddingOf(context).top,
                onRefresh: cubit.load,
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                  slivers: [
                    SliverToBoxAdapter(
                      child: SellerCoverBackground(
                        height: _coverHeight,
                        child: _Header(profile: profile),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (profile != null && !state.isSoldTab) ...[
                              SellerKindChips(
                                counts: profile.listingCounts,
                                selected: state.kind,
                                onSelect: cubit.selectKind,
                              ),
                              const SizedBox(height: 14),
                            ],
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    state.total == null ? '' : l10n.listingsCount(state.total!),
                                    style: SellerText.muted.copyWith(fontSize: 12.5),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => _pickSort(context),
                                  child: Text(
                                    l10n.sortLabel(state.sort.label(l10n)),
                                    style: AppTextStyles.caption.copyWith(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                          ],
                        ),
                      ),
                    ),
                    ..._grid(context, state),
                    SliverToBoxAdapter(
                      child: AnimatedSize(
                        duration: const Duration(milliseconds: 200),
                        child: state.loadingMore
                            ? Padding(
                                padding: const EdgeInsets.only(top: 14),
                                child: Text(
                                  l10n.loadingMore,
                                  textAlign: TextAlign.center,
                                  style: SellerText.muted.copyWith(fontSize: 12),
                                ),
                              )
                            : const SizedBox(width: double.infinity),
                      ),
                    ),
                    SliverToBoxAdapter(child: SizedBox(height: 24 + bottom)),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  List<Widget> _grid(BuildContext context, SellerListingsState state) {
    final l10n = context.l10n;
    const delegate = SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: SellerListingsGrid.gap,
      mainAxisSpacing: SellerListingsGrid.gap,
      childAspectRatio: 167 / ListingCard.height,
    );
    Widget padded(Widget sliver) => SliverPadding(padding: const EdgeInsets.symmetric(horizontal: 16), sliver: sliver);

    return switch (state.status) {
      LoadStatus.loading => [
        padded(
          SliverGrid(
            gridDelegate: delegate,
            delegate: SliverChildBuilderDelegate((_, _) => const EtmamSkeleton(radius: 18), childCount: 6),
          ),
        ),
      ],
      LoadStatus.failure => [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
            child: Column(
              children: [
                Text(state.errorMessage ?? l10n.genericError, textAlign: TextAlign.center, style: SellerText.muted),
                TextButton(onPressed: context.read<SellerListingsCubit>().load, child: Text(l10n.retry)),
              ],
            ),
          ),
        ),
      ],
      LoadStatus.ready when state.items.isEmpty => [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Text(l10n.sellerNoListings, textAlign: TextAlign.center, style: SellerText.muted),
          ),
        ),
      ],
      LoadStatus.ready => [
        padded(
          SliverGrid(
            gridDelegate: delegate,
            delegate: SliverChildBuilderDelegate(
              (context, index) => SellerListingTile(listing: state.items[index], index: index),
              childCount: state.items.length,
            ),
          ),
        ),
      ],
    };
  }
}

/// رجوع، «إعلانات البائع»، مشاركة، وتحتهم كبسولة البائع (صورة 34، الاسم وعدد إعلاناته).
class _Header extends StatelessWidget {
  const _Header({required this.profile});

  final SellerProfile? profile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final seller = profile;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, MediaQuery.paddingOf(context).top + 8, 16, 0),
      child: Column(
        children: [
          Row(
            children: [
              CoverCircleButton(
                icon: AppIcons.arrowBack,
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                onTap: () => Navigator.of(context).maybePop(),
              ),
              Expanded(
                child: Text(
                  l10n.sellerListingsTitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title.copyWith(fontSize: 17, color: AppColors.white),
                ),
              ),
              if (seller != null)
                CoverCircleButton(
                  icon: AppIcons.share,
                  tooltip: l10n.share,
                  onTap: () => SellerActions.share(context, seller),
                )
              else
                const SizedBox(width: 40),
            ],
          ),
          const SizedBox(height: 14),
          if (seller != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SellerAvatar(url: seller.avatarUrl, size: 34),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        seller.name,
                        style: AppTextStyles.labelMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.white),
                      ),
                      Text(
                        l10n.activeListingsCount(seller.stats.activeListings),
                        style: AppTextStyles.tinyMedium.copyWith(color: AppColors.white, height: 1.2),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
