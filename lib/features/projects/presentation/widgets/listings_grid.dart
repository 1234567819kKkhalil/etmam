import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/presentation/widgets/listing_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// جسم أي قائمة إعلانات (البيع، السوم، الإيجار): «كل الأقسام · الأحدث» و«ترتيب ▾»،
/// شبكة كروت بعمودين بتطلع ورا بعض، تحميل، فاضي، خطأ، وصفحات لما يقرّب عالآخر.
class ListingsGrid extends StatelessWidget {
  const ListingsGrid({
    required this.itemCount,
    required this.itemBuilder,
    required this.firstLoad,
    required this.failed,
    required this.loadingMore,
    required this.summary,
    required this.emptyTitle,
    required this.onRetry,
    required this.onLoadMore,
    required this.onSortTap,
    required this.onClear,
    super.key,
    this.errorMessage,
  });

  final int itemCount;
  final Widget Function(BuildContext context, int index) itemBuilder;
  final bool firstLoad;

  /// فشل أول تحميل (ما في ولا كرت).
  final bool failed;
  final String? errorMessage;
  final bool loadingMore;

  /// «كل الأنواع · الأحدث».
  final String summary;
  final String emptyTitle;
  final Future<void> Function() onRetry;
  final VoidCallback onLoadMore;
  final VoidCallback onSortTap;
  final VoidCallback onClear;

  static const double _gap = 8;
  static const double _runGap = 10;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bottom = MediaQuery.paddingOf(context).bottom;

    return NotificationListener<ScrollNotification>(
      // قرّب عالآخر؟ حمّل الصفحة الجاية
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 500) onLoadMore();
        return false;
      },
      child: RefreshIndicator(
        onRefresh: onRetry,
        color: AppColors.primary,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 10, 24, 16),
              sliver: SliverToBoxAdapter(
                child: _Toolbar(summary: summary, onSortTap: onSortTap),
              ),
            ),
            if (firstLoad)
              _grid(count: 6, builder: (_, _) => const EtmamSkeleton(height: ListingCard.height, radius: 18))
            else if (failed)
              SliverToBoxAdapter(
                child: _Message(
                  icon: AppIcons.info,
                  title: errorMessage ?? l10n.genericError,
                  action: l10n.retry,
                  onAction: onRetry,
                ),
              )
            else if (itemCount == 0)
              SliverToBoxAdapter(
                child: _Message(
                  icon: AppIcons.search,
                  title: emptyTitle,
                  body: l10n.noProjectsBody,
                  action: l10n.clearAll,
                  onAction: onClear,
                ),
              )
            else
              _grid(count: itemCount, builder: itemBuilder),
            SliverToBoxAdapter(
              child: AnimatedSize(
                duration: const Duration(milliseconds: 200),
                child: loadingMore
                    ? const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator(color: AppColors.primary, strokeWidth: 2.4)),
                      )
                    : const SizedBox(width: double.infinity),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 24 + bottom)),
          ],
        ),
      ),
    );
  }

  Widget _grid({required int count, required Widget Function(BuildContext context, int index) builder}) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: _gap,
          mainAxisSpacing: _runGap,
          mainAxisExtent: ListingCard.height,
        ),
        delegate: SliverChildBuilderDelegate(builder, childCount: count),
      ),
    );
  }
}

/// كرت بالشبكة: بيطلع من تحت ورا اللي قبله، وصورته بتطير للتفاصيل.
class ListingGridTile extends StatelessWidget {
  const ListingGridTile({
    required this.listing,
    required this.index,
    required this.route,
    required this.badge,
    super.key,
    this.cornerBadge,
    this.priceCaption,
    this.photoOverlay,
  });

  final Listing listing;
  final int index;

  /// صفحة التفاصيل (الكرت بينبعت معها كـ extra).
  final String route;
  final ListingCardBadge badge;
  final ListingCardBadge? cornerBadge;
  final String? priceCaption;
  final Widget? photoOverlay;

  /// Hero بين صورة الكرت ومعرض التفاصيل.
  static String heroTag(String id) => 'project-photo-$id';

  @override
  Widget build(BuildContext context) {
    return EtmamFadeUpIn(
      key: ValueKey(listing.id),
      delay: Duration(milliseconds: 45 * (index % 10)),
      child: ListingCard(
        listing: listing,
        heroTag: heroTag(listing.id),
        badge: badge,
        cornerBadge: cornerBadge,
        priceCaption: priceCaption,
        photoOverlay: photoOverlay,
        onTap: () => context.push(route, extra: listing),
      ),
    );
  }
}

/// «كل الأنواع · الأحدث» يمين، و«ترتيب ▾» يسار.
class _Toolbar extends StatelessWidget {
  const _Toolbar({required this.summary, required this.onSortTap});

  final String summary;
  final VoidCallback onSortTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            layoutBuilder: (current, previous) =>
                Stack(alignment: AlignmentDirectional.centerStart, children: [...previous, ?current]),
            child: Text(
              summary,
              key: ValueKey(summary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.caption.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryInk,
                height: 1.2,
              ),
            ),
          ),
        ),
        InkWell(
          onTap: onSortTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            child: Text(
              '${context.l10n.sortBy} ▾',
              style: AppTextStyles.tinyMedium.copyWith(fontSize: 11.5, color: AppColors.ink, height: 1.2),
            ),
          ),
        ),
      ],
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.title, required this.action, required this.onAction, this.body});

  final String icon;
  final String title;
  final String? body;
  final String action;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 0),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.lavender, shape: BoxShape.circle),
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
