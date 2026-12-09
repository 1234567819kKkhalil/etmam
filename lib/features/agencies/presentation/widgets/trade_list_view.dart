import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/agencies/presentation/cubit/agencies_state.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_widgets.dart';
import 'package:flutter/material.dart';

/// قائمة كروت تبويب (أو المصانع): هيكل تحميل، خطأ، فاضية، والصفحات لما توصل للآخر.
class TradeListView<T> extends StatelessWidget {
  const TradeListView({
    required this.list,
    required this.header,
    required this.itemBuilder,
    required this.idOf,
    required this.onRetry,
    required this.onLoadMore,
    required this.onClearFilter,
    required this.emptyTitle,
    super.key,
    this.skeletonHeight = 330,
  });

  final TradeList<T> list;

  /// فوق الكروت (عدد النتائج، وملاحظة التوريد بالمصانع).
  final List<Widget> header;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final String Function(T item) idOf;
  final Future<void> Function() onRetry;
  final VoidCallback onLoadMore;
  final VoidCallback onClearFilter;
  final String emptyTitle;
  final double skeletonHeight;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return NotificationListener<ScrollNotification>(
      // قرّب عالآخر؟ حمّل الصفحة الجاية
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 500) onLoadMore();
        return false;
      },
      child: RefreshIndicator(
        onRefresh: onRetry,
        color: AppColors.primary,
        child: ListView(
          padding: EdgeInsets.fromLTRB(16, 14, 16, 24 + MediaQuery.paddingOf(context).bottom),
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          children: [
            ...header,
            const SizedBox(height: 14),
            if (list.isInitialLoading)
              for (var i = 0; i < 2; i++) ...[
                EtmamSkeleton(height: skeletonHeight, radius: 22),
                const SizedBox(height: 14),
              ]
            else if (list.status == LoadStatus.failure && list.items.isEmpty)
              TradeMessage(
                icon: AppIcons.info,
                title: list.errorMessage ?? l10n.genericError,
                action: l10n.retry,
                onAction: onRetry,
              )
            else if (list.items.isEmpty)
              TradeMessage(
                icon: AppIcons.search,
                title: emptyTitle,
                body: l10n.tradeEmptyBody,
                action: l10n.resetFilter,
                onAction: onClearFilter,
              )
            else ...[
              for (final (index, item) in list.items.indexed) ...[
                EtmamFadeUpIn(
                  key: ValueKey(idOf(item)),
                  delay: Duration(milliseconds: 50 * (index % 10)),
                  child: itemBuilder(context, item),
                ),
                const SizedBox(height: 14),
              ],
              if (list.loadingMore)
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Center(child: CircularProgressIndicator(color: AppColors.primary, strokeWidth: 2.4)),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
