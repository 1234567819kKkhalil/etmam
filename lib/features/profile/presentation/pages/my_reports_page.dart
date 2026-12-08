import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';
import 'package:etmam/features/profile/presentation/cubit/support_cubits.dart';
import 'package:etmam/features/profile/presentation/settings_ui.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// ST18 · بلاغاتي: الأرقام، الفلاتر، وكرت لكل بلاغ.
class MyReportsPage extends StatelessWidget {
  const MyReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<ReportsCubit, ReportsState>(
      builder: (context, state) {
        final cubit = context.read<ReportsCubit>();
        final visible = state.visible;
        return SettingsScaffold(
          title: l10n.myReports,
          children: [
            _StatsCard(state: state),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final filter in ReportsFilter.values)
                  _FilterChip(
                    label: filter.label(l10n),
                    selected: state.filter == filter,
                    onTap: () => cubit.selectFilter(filter),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            if (state.status != LoadStatus.ready)
              SettingsLoadView(status: state.status, message: state.errorMessage, onRetry: cubit.load)
            else if (visible.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Column(
                  children: [
                    const AppIcon(AppIcons.flag, size: 34, color: AppColors.textMuted),
                    const SizedBox(height: 10),
                    Text(l10n.noReports, style: AppTextStyles.title.copyWith(fontSize: 16, color: AppColors.ink)),
                    const SizedBox(height: 6),
                    Text(
                      l10n.noReportsBody,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
                    ),
                  ],
                ),
              )
            else
              for (final (index, report) in visible.indexed) ...[
                if (index > 0) const SizedBox(height: 12),
                EtmamFadeUpIn(
                  key: ValueKey('${state.filter.name}-${report.id}'),
                  delay: Duration(milliseconds: 40 * index.clamp(0, 6)),
                  child: _ReportCard(report: report),
                ),
              ],
          ],
        );
      },
    );
  }
}

class _StatsCard extends StatelessWidget {
  const _StatsCard({required this.state});

  final ReportsState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SettingsCard(
      children: [
        Row(
          children: [
            for (final (filter, label, color) in [
              (ReportsFilter.all, l10n.reportsAll, AppColors.primary),
              (ReportsFilter.review, l10n.reportStatusReview, AppColors.secondary),
              (ReportsFilter.resolved, l10n.reportStatusResolved, AppColors.verifiedBadge),
              (ReportsFilter.rejected, l10n.reportStatusRejected, AppColors.expired),
            ])
              Expanded(
                child: Column(
                  children: [
                    Text(
                      '${state.count(filter)}',
                      style: AppTextStyles.h2.copyWith(fontSize: 20, fontWeight: FontWeight.w800, color: color),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      label,
                      maxLines: 1,
                      style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          decoration: BoxDecoration(
            gradient: selected ? AppColors.bubbleGradient : null,
            color: selected ? null : AppColors.white,
            borderRadius: BorderRadius.circular(999),
            border: selected ? null : Border.all(color: AppColors.divider),
          ),
          child: Text(
            label,
            style: AppTextStyles.caption.copyWith(
              fontWeight: FontWeight.w700,
              color: selected ? AppColors.white : AppColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

/// كرت بلاغ: الشيب والتاريخ، الأيقونة والعنوان والسبب، وتحت النتيجة و«التفاصيل».
class _ReportCard extends StatelessWidget {
  const _ReportCard({required this.report});

  final MyReport report;

  Future<void> _open(BuildContext context) async {
    final cubit = context.read<ReportsCubit>();
    await context.push<void>(AppRoutes.reportDetails(report.id));
    if (!cubit.isClosed) unawaited(cubit.load(silent: true));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final chip = report.status.chip(l10n);
    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: report.hasNewReply
            ? BorderSide(color: AppColors.primary.withValues(alpha: 0.4), width: 1.4)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: () => unawaited(_open(context)),
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${report.code} · ${ArabicDate.long(report.createdAt)}',
                      style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted),
                    ),
                  ),
                  ReportStatusChip(chip: chip),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(color: AppColors.lavender, shape: BoxShape.circle),
                    child: AppIcon(report.icon, size: 18, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          report.title(l10n),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          report.reasonLine(l10n),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(height: 1, color: AppColors.divider),
              ),
              Row(
                children: [
                  if (report.hasNewReply) ...[
                    Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 6),
                  ],
                  Expanded(
                    child: Text(
                      report.outcome,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption.copyWith(
                        fontWeight: report.hasNewReply ? FontWeight.w700 : FontWeight.w500,
                        color: report.hasNewReply ? AppColors.primary : AppColors.textMuted,
                      ),
                    ),
                  ),
                  Text(
                    l10n.reportDetailsAction,
                    style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                  ),
                  const SizedBox(width: 4),
                  const SettingsChevron(color: AppColors.primary),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// شيب الحالة («قيد المراجعة ⏱»، «تم الحل ✓»، «مرفوض ✕»).
class ReportStatusChip extends StatelessWidget {
  const ReportStatusChip({required this.chip, super.key});

  final SettingsChip chip;

  @override
  Widget build(BuildContext context) {
    final icon = chip.icon;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: chip.background, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[AppIcon(icon, size: 12, color: chip.ink), const SizedBox(width: 4)],
          Text(chip.label, style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w700, color: chip.ink)),
        ],
      ),
    );
  }
}
