import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/country_picker_sheet.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/presentation/account_type_ui.dart';
import 'package:etmam/features/home/domain/entities/promo.dart';
import 'package:etmam/features/home/presentation/cubit/home_cubit.dart';
import 'package:etmam/features/home/presentation/cubit/home_state.dart';
import 'package:etmam/features/home/presentation/pages/story_viewer_page.dart';
import 'package:etmam/features/home/presentation/widgets/auction_card.dart';
import 'package:etmam/features/home/presentation/widgets/ending_soon_banner.dart';
import 'package:etmam/features/home/presentation/widgets/home_categories.dart';
import 'package:etmam/features/home/presentation/widgets/home_header.dart';
import 'package:etmam/features/home/presentation/widgets/home_section_header.dart';
import 'package:etmam/features/home/presentation/widgets/home_skeletons.dart';
import 'package:etmam/features/home/presentation/widgets/listing_card.dart';
import 'package:etmam/features/home/presentation/widgets/listing_filters.dart';
import 'package:etmam/features/home/presentation/widgets/listing_kind_ui.dart';
import 'package:etmam/features/home/presentation/widgets/price_filter_sheet.dart';
import 'package:etmam/features/home/presentation/widgets/promo_carousel.dart';
import 'package:etmam/features/home/presentation/widgets/stories_strip.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// 14 · الرئيسية (فيجما 68:219) — وحدة لكل أنواع الحسابات.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scroll = ScrollController();

  /// زر «أضف إعلانك» العائم بيطلع بعد ما ينزل المستخدم تحت الأقسام.
  final ValueNotifier<bool> _showFab = ValueNotifier(false);

  static const double _fabAfterOffset = 640;

  HomeCubit get _cubit => context.read<HomeCubit>();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() => _showFab.value = _scroll.offset > _fabAfterOffset);
  }

  @override
  void dispose() {
    _scroll.dispose();
    _showFab.dispose();
    super.dispose();
  }

  // ---------- التنقّل ----------

  Future<void> _pickCountry() async {
    final picked = await showCountryPicker(context, selected: _cubit.state.country, title: context.l10n.chooseCountry);
    if (picked != null) await _cubit.changeCountry(picked);
  }

  Future<void> _addStory() async {
    if (getIt<SessionManager>().isGuest) {
      unawaited(context.push(AppRoutes.login));
      return;
    }
    final image = await getIt<MediaPicker>().pickImage();
    if (image == null || !mounted) return;
    final published = await context.push<bool>(AppRoutes.addStory, extra: image.path);
    if ((published ?? false) && mounted) {
      context.showSnack(context.l10n.storyPublished);
      unawaited(_cubit.refresh());
    }
  }

  Future<void> _openStory(int index) async {
    final stories = _cubit.state.feed?.stories ?? const [];
    final seen = await context.push<Set<String>>(
      AppRoutes.stories,
      extra: StoryViewerArgs(groups: stories, initialIndex: index),
    );
    if (seen != null) _cubit.markStoriesSeen(seen);
  }

  void _openPromo(Promo promo) => unawaited(switch (promo.kind) {
    PromoKind.auction => context.push(AppRoutes.auctions),
    PromoKind.financing => context.push(AppRoutes.financing),
    PromoKind.listing => context.push(AppRoutes.addListing),
    PromoKind.realEstate => context.push(AppRoutes.rentals),
    // بانر «سيارات السعودية» بيفتح قسم السيارات بدولة البانر
    PromoKind.cars => context.push(
      AppRoutes.projects,
      extra: (
        filter: ProjectsFilter(categories: const {ProjectCategory.cars}, country: promo.country),
        search: '',
      ),
    ),
  });

  void _openCategory(HomeCategory category) {
    // السيارات والإلكترونيات والحيوانات: «البيع والتقبيل» مفلترة على القسم
    final goods = category.goods;
    if (goods != null) {
      unawaited(context.push(AppRoutes.projects, extra: (filter: ProjectsFilter(categories: {goods}), search: '')));
      return;
    }
    unawaited(
      context.push(switch (category) {
        HomeCategory.liveAuctions => AppRoutes.auctions,
        HomeCategory.salesProjects || HomeCategory.cars || HomeCategory.electronics || HomeCategory.animals =>
          AppRoutes.projects,
        HomeCategory.privateProjects => AppRoutes.privateProjects,
        HomeCategory.rentals => AppRoutes.rentals,
        HomeCategory.financing => AppRoutes.financing,
        HomeCategory.sold => AppRoutes.soldProjects,
        HomeCategory.agencies => AppRoutes.agencies,
        HomeCategory.saudiIndustries => AppRoutes.saudiIndustries,
      }),
    );
  }

  Future<void> _editPrice() async {
    final state = _cubit.state;
    final result = await showPriceFilterSheet(context, country: state.country, current: state.priceCap);
    if (result != null) await _cubit.setPriceCap(result.cap);
  }

  // ---------- البناء ----------

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: BlocListener<HomeCubit, HomeState>(
        // فشل التحديث والبيانات القديمة ظاهرة: بنكتفي برسالة
        listenWhen: (previous, current) =>
            current.errorMessage != null && current.errorMessage != previous.errorMessage && current.feed != null,
        listener: (context, state) => context.showSnack(state.errorMessage!, isError: true),
        child: Scaffold(
          backgroundColor: AppColors.scaffold,
          body: RefreshIndicator(
            onRefresh: _cubit.refresh,
            color: AppColors.primary,
            edgeOffset: MediaQuery.paddingOf(context).top,
            child: CustomScrollView(
              controller: _scroll,
              physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
              slivers: [
                SliverToBoxAdapter(child: _Header(onCountryTap: _pickCountry)),
                SliverToBoxAdapter(
                  child: _FeedSection(onAddStory: _addStory, onOpenStory: _openStory, onPromoTap: _openPromo),
                ),
                SliverToBoxAdapter(child: HomeSectionHeader(title: context.l10n.categories)),
                const SliverToBoxAdapter(child: SizedBox(height: 6)),
                SliverToBoxAdapter(child: HomeCategories(onTap: _openCategory)),
                const SliverToBoxAdapter(child: _AuctionsSection()),
                SliverToBoxAdapter(
                  child: HomeSectionHeader(
                    title: context.l10n.allProjects,
                    seeAllColor: AppColors.secondaryDeep,
                    onSeeAll: () => context.push(AppRoutes.listingsFor(kind: _cubit.state.kind?.apiValue)),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 8)),
                SliverToBoxAdapter(
                  child: BlocBuilder<HomeCubit, HomeState>(
                    buildWhen: (previous, current) =>
                        previous.kind != current.kind || previous.priceCap != current.priceCap,
                    builder: (context, state) => ListingFilters(
                      selected: state.kind,
                      priceCap: state.priceCap,
                      onKindSelected: _cubit.selectKind,
                      onPriceTap: _editPrice,
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 14)),
                const _ListingsGrid(),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 96),
                    child: _SeeAllProjectsButton(
                      onTap: () => context.push(AppRoutes.listingsFor(kind: _cubit.state.kind?.apiValue)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
          floatingActionButton: ValueListenableBuilder<bool>(
            valueListenable: _showFab,
            builder: (context, visible, child) => AnimatedSlide(
              offset: visible ? Offset.zero : const Offset(0, 1.6),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              child: AnimatedOpacity(
                opacity: visible ? 1 : 0,
                duration: const Duration(milliseconds: 220),
                child: IgnorePointer(ignoring: !visible, child: child),
              ),
            ),
            child: _AddListingFab(onTap: () => context.push(AppRoutes.addListing)),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onCountryTap});

  final VoidCallback onCountryTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) => previous.country != current.country || previous.feed != current.feed,
      builder: (context, state) => HomeHeader(
        country: state.country,
        userName: state.feed?.userName,
        avatarUrl: state.feed?.myStoryAvatarUrl,
        hasUnreadNotifications: state.feed?.hasUnreadNotifications ?? false,
        onCountryTap: onCountryTap,
        onNotificationsTap: () => context.push(AppRoutes.notifications),
        onSearchTap: () => context.push(AppRoutes.search),
        accountBadge: _accountBadge(context, state.feed?.accountType),
      ),
    );
  }
}

/// شارة نوع الحساب: التجاري (وكالة، موزّع، منتجات، مصنع) من الجلسة، وإلا النوع اللي راجع مع الرئيسية.
({String label, String icon}) _accountBadge(BuildContext context, String? accountType) {
  final l10n = context.l10n;
  final session = getIt<SessionManager>();
  final kind = session.businessAccount;
  if (kind != null) {
    return (
      label: l10n.homeBusinessBadge(kind.apiValue, session.businessName ?? ''),
      icon: kind == BusinessKind.factory ? AppIcons.factory : AppIcons.truck,
    );
  }
  if (session.isGuest || accountType == null) return (label: l10n.homeGuestBadge, icon: AppIcons.user);
  final type = AccountType.fromApi(accountType);
  return (label: l10n.homeAccountBadge(type.title(l10n)), icon: type.icon);
}

/// القصص والبانرات (أو السكلتون، أو رسالة الخطأ).
class _FeedSection extends StatelessWidget {
  const _FeedSection({required this.onAddStory, required this.onOpenStory, required this.onPromoTap});

  final VoidCallback onAddStory;
  final ValueChanged<int> onOpenStory;
  final ValueChanged<Promo> onPromoTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) => previous.feed != current.feed || previous.feedStatus != current.feedStatus,
      builder: (context, state) {
        final feed = state.feed;
        final Widget child;
        if (feed != null) {
          child = Column(
            key: const ValueKey('feed'),
            children: [
              const SizedBox(height: 6),
              StoriesStrip(
                groups: feed.stories,
                myAvatarUrl: feed.myStoryAvatarUrl,
                onAddStory: onAddStory,
                onOpenStory: onOpenStory,
              ),
              if (feed.promos.isNotEmpty) ...[
                const SizedBox(height: 2),
                PromoCarousel(
                  promos: feed.promos,
                  onTap: onPromoTap,
                  onAddListing: () => context.push(AppRoutes.addListing),
                ),
              ],
              const SizedBox(height: 18),
            ],
          );
        } else if (state.feedStatus == LoadStatus.failure) {
          child = _ErrorBox(
            key: const ValueKey('error'),
            message: state.errorMessage ?? context.l10n.genericError,
            onRetry: context.read<HomeCubit>().load,
          );
        } else {
          child = const Padding(
            key: ValueKey('loading'),
            padding: EdgeInsets.only(top: 6),
            child: HomeFeedSkeleton(),
          );
        }
        return AnimatedSwitcher(duration: const Duration(milliseconds: 350), child: child);
      },
    );
  }
}

/// البانر البرتقالي و«سوم ينتهي قريباً».
class _AuctionsSection extends StatelessWidget {
  const _AuctionsSection();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) => previous.feed != current.feed || previous.feedStatus != current.feedStatus,
      builder: (context, state) {
        final feed = state.feed;
        if (feed == null) {
          return state.feedStatus == LoadStatus.loading
              ? const Padding(padding: EdgeInsets.only(top: 16), child: AuctionsSkeleton())
              : const SizedBox(height: 16);
        }
        final endingSoonAt = feed.endingSoonAt;
        return Column(
          children: [
            const SizedBox(height: 16),
            if (feed.endingSoonCount > 0 && endingSoonAt != null) ...[
              EndingSoonBanner(
                count: feed.endingSoonCount,
                endsAt: endingSoonAt,
                onTap: () => context.push(AppRoutes.auctions),
              ),
              const SizedBox(height: 20),
            ],
            if (feed.auctions.isNotEmpty) ...[
              HomeSectionHeader(
                title: context.l10n.endingSoonSection,
                onSeeAll: () => context.push(AppRoutes.auctions),
              ),
              const SizedBox(height: 10),
              EndingSoonList(
                auctions: feed.auctions,
                onOpen: (auction) => context.push(AppRoutes.auctionDetails(auction.id)),
                onBid: (auction) => context.push(AppRoutes.auctionDetails(auction.id)),
              ),
            ],
            const SizedBox(height: 12),
          ],
        );
      },
    );
  }
}

/// شبكة «كل المشاريع» (عمودين 167×250).
class _ListingsGrid extends StatelessWidget {
  const _ListingsGrid();

  static const SliverGridDelegate _grid = SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    mainAxisExtent: ListingCard.height,
    crossAxisSpacing: 8,
    mainAxisSpacing: 10,
  );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.listings != current.listings || previous.listingsStatus != current.listingsStatus,
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();
        const padding = EdgeInsets.symmetric(horizontal: 24);

        if (state.listingsStatus == LoadStatus.loading && state.listings.isEmpty) {
          return SliverPadding(
            padding: padding,
            sliver: SliverGrid(
              gridDelegate: _grid,
              delegate: SliverChildBuilderDelegate((_, _) => const ListingCardSkeleton(), childCount: 4),
            ),
          );
        }
        if (state.listingsStatus == LoadStatus.failure && state.listings.isEmpty) {
          return SliverToBoxAdapter(
            child: _ErrorBox(message: state.errorMessage ?? context.l10n.genericError, onRetry: cubit.refresh),
          );
        }
        if (state.listings.isEmpty) {
          return SliverToBoxAdapter(
            child: _EmptyListings(onClear: cubit.clearFilters),
          );
        }
        return SliverPadding(
          padding: padding,
          sliver: SliverOpacity(
            // وقت تحميل فلتر جديد بنخفّف الكروت القديمة بدل ما نشيلها
            opacity: state.listingsStatus == LoadStatus.loading ? 0.45 : 1,
            sliver: SliverGrid(
              gridDelegate: _grid,
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final listing = state.listings[index];
                  return _FadeUpIn(
                    key: ValueKey(listing.id),
                    delay: Duration(milliseconds: 60 * index),
                    child: ListingCard(
                      listing: listing,
                      onTap: () => context.push(listing.kind.detailsRoute(listing.id)),
                    ),
                  );
                },
                childCount: state.listings.length,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SeeAllProjectsButton extends StatelessWidget {
  const _SeeAllProjectsButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          shape: const StadiumBorder(),
          side: const BorderSide(color: Color(0xFFD0CED6), width: 1.5),
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.primaryInk,
          textStyle: AppTextStyles.caption.copyWith(fontSize: 12.5, fontWeight: FontWeight.w700),
        ),
        child: Text(context.l10n.seeAllProjects),
      ),
    );
  }
}

/// «أضف إعلانك» البرتقالي العائم.
class _AddListingFab extends StatelessWidget {
  const _AddListingFab({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(color: const Color(0xFFFF5926).withValues(alpha: 0.38), blurRadius: 24, offset: const Offset(0, 10)),
        ],
      ),
      child: Material(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(28),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(28),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppIcon(AppIcons.plus, size: 18, color: AppColors.white),
                const SizedBox(width: 8),
                Text(
                  context.l10n.addYourListing,
                  style: AppTextStyles.bodyLg.copyWith(color: AppColors.white, fontWeight: FontWeight.w700, height: 1.2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyListings extends StatelessWidget {
  const _EmptyListings({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.primarySoft, shape: BoxShape.circle),
            child: const AppIcon(AppIcons.search, size: 28, color: AppColors.primary),
          ),
          const SizedBox(height: 12),
          Text(l10n.noListingsTitle, style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(l10n.noListingsBody, textAlign: TextAlign.center, style: AppTextStyles.caption),
          TextButton(onPressed: onClear, child: Text(l10n.clearFilters)),
        ],
      ),
    );
  }
}

class _ErrorBox extends StatelessWidget {
  const _ErrorBox({required this.message, required this.onRetry, super.key});

  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: AppColors.errorSoft, borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            const AppIcon(AppIcons.info, size: 20, color: AppColors.error),
            const SizedBox(width: 10),
            Expanded(child: Text(message, style: AppTextStyles.caption.copyWith(color: AppColors.error))),
            TextButton(onPressed: onRetry, child: Text(context.l10n.retry)),
          ],
        ),
      ),
    );
  }
}

/// الكروت بتطلع وحدة ورا التانية (fade + طلعة خفيفة).
class _FadeUpIn extends StatelessWidget {
  const _FadeUpIn({required this.child, required this.delay, super.key});

  final Widget child;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    const duration = Duration(milliseconds: 380);
    final total = duration + delay;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: total,
      curve: Interval(delay.inMilliseconds / total.inMilliseconds, 1, curve: Curves.easeOutCubic),
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(offset: Offset(0, 16 * (1 - value)), child: child),
      ),
      child: child,
    );
  }
}
