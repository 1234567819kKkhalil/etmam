import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:etmam/features/financing/presentation/cubit/financing_cubit.dart';
import 'package:etmam/features/financing/presentation/cubit/financing_state.dart';
import 'package:etmam/features/financing/presentation/widgets/financier_card.dart';
import 'package:etmam/features/financing/presentation/widgets/financier_filter_sheet.dart';
import 'package:etmam/features/financing/presentation/widgets/financing_header.dart';
import 'package:etmam/features/financing/presentation/widgets/financing_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// F01/F02 · التمويل والحلول المالية.
/// التبويبين بصفحتين (بتقدر تسحب بينهم)، وكل وحدة بتحفظ مكان السكرول تبعها.
class FinancingPage extends StatefulWidget {
  const FinancingPage({super.key});

  @override
  State<FinancingPage> createState() => _FinancingPageState();
}

class _FinancingPageState extends State<FinancingPage> {
  final _pages = PageController();
  final _search = TextEditingController();
  Timer? _debounce;

  FinancingCubit get _cubit => context.read<FinancingCubit>();

  @override
  void dispose() {
    _debounce?.cancel();
    _pages.dispose();
    _search.dispose();
    super.dispose();
  }

  void _selectSegment(FinancierSegment segment) {
    _cubit.selectSegment(segment);
    _pages.animateToPage(segment.index, duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic);
  }

  /// البحث بيستنّى 350ms بعد آخر حرف (ما بنبعت طلب مع كل حرف).
  void _onSearch(String term) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () => _cubit.search(term));
  }

  Future<void> _openFilter() async {
    final state = _cubit.state;
    final result = await showFinancierFilterSheet(
      context,
      country: state.country,
      city: state.city,
      defaultCountry: getIt<SessionManager>().country,
    );
    if (result != null) await _cubit.applyFilter(country: result.country, city: result.city);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.scaffold,
        body: BlocBuilder<FinancingCubit, FinancingState>(
          builder: (context, state) {
            final filterActive = state.city != null || state.country != getIt<SessionManager>().country;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FinancingHeader(segment: state.segment, onSegmentChanged: _selectSegment),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                  child: FinancingSearchBar(
                    controller: _search,
                    hint: state.segment == FinancierSegment.individuals
                        ? l10n.searchFinanciersHint
                        : l10n.searchCompaniesHint,
                    onChanged: _onSearch,
                    onFilterTap: _openFilter,
                    filterActive: filterActive,
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _pages,
                    onPageChanged: (index) => _cubit.selectSegment(FinancierSegment.values[index]),
                    children: [
                      for (final segment in FinancierSegment.values)
                        _SegmentList(
                          key: PageStorageKey(segment),
                          segment: segment,
                          list: state.listOf(segment),
                          onRetry: _cubit.load,
                          onLoadMore: _cubit.loadMore,
                          onClearFilter: () {
                            _search.clear();
                            unawaited(_cubit.reset(getIt<SessionManager>().country));
                          },
                        ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SegmentList extends StatelessWidget {
  const _SegmentList({
    required this.segment,
    required this.list,
    required this.onRetry,
    required this.onLoadMore,
    required this.onClearFilter,
    super.key,
  });

  final FinancierSegment segment;
  final FinancierList list;
  final Future<void> Function() onRetry;
  final VoidCallback onLoadMore;
  final VoidCallback onClearFilter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final loading = list.status == LoadStatus.loading && list.items.isEmpty;

    return NotificationListener<ScrollNotification>(
      // قرّب عالآخر؟ حمّل الصفحة الجاية
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 400) onLoadMore();
        return false;
      },
      child: RefreshIndicator(
        onRefresh: onRetry,
        color: AppColors.primary,
        child: ListView(
          padding: EdgeInsets.fromLTRB(24, 16, 24, 24 + MediaQuery.paddingOf(context).bottom),
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Text(
                loading
                    ? ' '
                    : segment == FinancierSegment.individuals
                    ? l10n.financiersCount(list.count)
                    : l10n.financingCompaniesCount(list.count),
                key: ValueKey('${list.count}-$loading'),
                style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary, height: 1.2),
              ),
            ),
            const SizedBox(height: 10),
            if (loading)
              for (var i = 0; i < 3; i++) ...[const EtmamSkeleton(height: 192, radius: 20), const SizedBox(height: 12)]
            else if (list.status == LoadStatus.failure && list.items.isEmpty)
              _Message(
                icon: AppIcons.info,
                title: list.errorMessage ?? l10n.genericError,
                action: l10n.retry,
                onAction: onRetry,
              )
            else if (list.items.isEmpty)
              _Message(
                icon: AppIcons.search,
                title: l10n.noFinanciersTitle,
                body: l10n.noFinanciersBody,
                action: l10n.resetFilter,
                onAction: onClearFilter,
              )
            else ...[
              for (final (index, financier) in list.items.indexed) ...[
                _FadeUpIn(
                  key: ValueKey(financier.id),
                  delay: Duration(milliseconds: 50 * (index % 10)),
                  child: FinancierCard(
                    financier: financier,
                    onOpen: () => context.push(AppRoutes.financierProfile(financier.id), extra: financier),
                  ),
                ),
                const SizedBox(height: 12),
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
      padding: const EdgeInsets.only(top: 40),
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

/// الكروت بتطلع وحدة ورا التانية.
class _FadeUpIn extends StatelessWidget {
  const _FadeUpIn({required this.child, required this.delay, super.key});

  final Widget child;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    const duration = Duration(milliseconds: 360);
    final total = duration + delay;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: total,
      curve: Interval(delay.inMilliseconds / total.inMilliseconds, 1, curve: Curves.easeOutCubic),
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(offset: Offset(0, 14 * (1 - value)), child: child),
      ),
      child: child,
    );
  }
}
