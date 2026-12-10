import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/features/home/presentation/cubit/all_listings_cubit.dart';
import 'package:etmam/features/home/presentation/cubit/all_listings_state.dart';
import 'package:etmam/features/home/presentation/widgets/home_skeletons.dart';
import 'package:etmam/features/home/presentation/widgets/listing_card.dart';
import 'package:etmam/features/home/presentation/widgets/listing_filters.dart';
import 'package:etmam/features/home/presentation/widgets/listing_kind_ui.dart';
import 'package:etmam/features/home/presentation/widgets/price_filter_sheet.dart';
import 'package:etmam/features/projects/presentation/widgets/filter_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// «عرض كل المشاريع» من الرئيسية: كل الإعلانات بشبكة عمودين، بنفس شيبس النوع وسقف السعر،
/// والصفحات بتنزل لحالها مع السكرول.
class AllListingsPage extends StatelessWidget {
  const AllListingsPage({super.key});

  static const SliverGridDelegate _grid = SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    mainAxisExtent: ListingCard.height,
    crossAxisSpacing: 8,
    mainAxisSpacing: 10,
  );

  /// قبل آخر القائمة بـ 400 بنطلب الصفحة الجاية.
  static const double _loadMoreExtent = 400;

  Future<void> _editPrice(BuildContext context) async {
    final cubit = context.read<AllListingsCubit>();
    final result = await showPriceFilterSheet(context, country: cubit.state.country, current: cubit.state.priceCap);
    if (result != null) await cubit.setPriceCap(result.cap);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AllListingsCubit>();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.scaffold,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilterHeader(title: l10n.allProjects, subtitle: l10n.allListingsSubtitle),
            Expanded(
              child: BlocBuilder<AllListingsCubit, AllListingsState>(
                builder: (context, state) {
                  return NotificationListener<ScrollNotification>(
                    onNotification: (notification) {
                      if (notification.metrics.extentAfter < _loadMoreExtent) unawaited(cubit.loadMore());
                      return false;
                    },
                    child: RefreshIndicator(
                      onRefresh: cubit.load,
                      color: AppColors.primary,
                      child: CustomScrollView(
                        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                        slivers: [
                          const SliverToBoxAdapter(child: SizedBox(height: 16)),
                          SliverToBoxAdapter(
                            child: ListingFilters(
                              selected: state.kind,
                              priceCap: state.priceCap,
                              onKindSelected: cubit.selectKind,
                              onPriceTap: () => _editPrice(context),
                            ),
                          ),
                          const SliverToBoxAdapter(child: SizedBox(height: 14)),
                          _body(context, state),
                          SliverToBoxAdapter(
                            child: SizedBox(
                              height: 80 + MediaQuery.paddingOf(context).bottom,
                              child: state.loadingMore
                                  ? const Center(
                                      child: SizedBox.square(
                                        dimension: 24,
                                        child: CircularProgressIndicator(strokeWidth: 2.4, color: AppColors.primary),
                                      ),
                                    )
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(BuildContext context, AllListingsState state) {
    final l10n = context.l10n;
    final cubit = context.read<AllListingsCubit>();
    const padding = EdgeInsets.symmetric(horizontal: 24);

    if (state.isFirstLoad) {
      return SliverPadding(
        padding: padding,
        sliver: SliverGrid(
          gridDelegate: _grid,
          delegate: SliverChildBuilderDelegate((_, _) => const ListingCardSkeleton(), childCount: 6),
        ),
      );
    }
    if (state.status == LoadStatus.failure && state.items.isEmpty) {
      return SliverToBoxAdapter(
        child: _Message(
          icon: AppIcons.info,
          title: state.errorMessage ?? l10n.genericError,
          action: l10n.retry,
          onAction: cubit.load,
        ),
      );
    }
    if (state.items.isEmpty) {
      return SliverToBoxAdapter(
        child: _Message(
          icon: AppIcons.search,
          title: l10n.noListingsTitle,
          body: l10n.noListingsBody,
          action: l10n.clearFilters,
          onAction: cubit.clearFilters,
        ),
      );
    }
    return SliverPadding(
      padding: padding,
      sliver: SliverGrid(
        gridDelegate: _grid,
        delegate: SliverChildBuilderDelegate((context, index) {
          final listing = state.items[index];
          return EtmamFadeUpIn(
            key: ValueKey(listing.id),
            delay: Duration(milliseconds: 40 * (index % 10)),
            child: ListingCard(listing: listing, onTap: () => context.push(listing.kind.detailsRoute(listing.id))),
          );
        }, childCount: state.items.length),
      ),
    );
  }
}

/// القائمة فاضية أو فشل التحميل: أيقونة بدائرة، عنوان، وزر.
class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.title, required this.action, required this.onAction, this.body});

  final String icon;
  final String title;
  final String? body;
  final String action;
  final Future<void> Function() onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.primarySoft, shape: BoxShape.circle),
            child: AppIcon(icon, size: 28, color: AppColors.primary),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700),
          ),
          if (body != null) ...[
            const SizedBox(height: 4),
            Text(body!, textAlign: TextAlign.center, style: AppTextStyles.caption),
          ],
          TextButton(onPressed: onAction, child: Text(action)),
        ],
      ),
    );
  }
}
