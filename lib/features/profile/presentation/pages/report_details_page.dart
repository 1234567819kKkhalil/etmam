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
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';
import 'package:etmam/features/profile/presentation/cubit/support_cubits.dart';
import 'package:etmam/features/profile/presentation/pages/my_reports_page.dart';
import 'package:etmam/features/profile/presentation/settings_ui.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// ST19 · تفاصيل البلاغ: الملخص، المراحل، ردّ الإدارة، و«كان الرد مفيد؟».
class ReportDetailsPage extends StatelessWidget {
  const ReportDetailsPage({super.key});

  static Future<void> _rate(BuildContext context, {required bool helpful}) async {
    final cubit = context.read<ReportDetailsCubit>();
    unawaited(HapticFeedback.selectionClick());
    final ok = await cubit.rate(helpful: helpful);
    if (!context.mounted) return;
    if (!ok) {
      context.showSnack(cubit.state.errorMessage ?? context.l10n.genericError, isError: true);
      return;
    }
    showEtmamToast(context, title: context.l10n.thanksFeedback, icon: AppIcons.thumbsUp);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<ReportDetailsCubit, LoadState<MyReportDetails>>(
      builder: (context, state) {
        final details = state.data;
        final cubit = context.read<ReportDetailsCubit>();
        if (details == null) {
          return SettingsScaffold(
            title: l10n.reportDetailsTitle,
            children: [
              SettingsLoadView(
                status: state.status == LoadStatus.ready ? LoadStatus.loading : state.status,
                message: state.errorMessage,
                onRetry: cubit.load,
                height: 420,
              ),
            ],
          );
        }
        final reply = details.reply;
        return SettingsScaffold(
          title: l10n.reportDetailsTitle,
          bottomBar: _AskSupportButton(onTap: () => unawaited(context.push(AppRoutes.contactUs))),
          children: [
            EtmamFadeUpIn(child: _SummaryCard(details: details)),
            const SizedBox(height: 14),
            EtmamFadeUpIn(
              delay: const Duration(milliseconds: 50),
              child: _StagesCard(details: details),
            ),
            if (reply != null) ...[
              const SizedBox(height: 14),
              EtmamFadeUpIn(
                delay: const Duration(milliseconds: 100),
                child: _ReplyCard(reply: reply),
              ),
              const SizedBox(height: 14),
              SettingsCard(
                title: l10n.wasHelpful,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _HelpfulButton(
                          label: l10n.helpfulYes,
                          selected: details.helpful ?? false,
                          onTap: () => unawaited(_rate(context, helpful: true)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _HelpfulButton(
                          label: l10n.helpfulNo,
                          selected: details.helpful == false,
                          onTap: () => unawaited(_rate(context, helpful: false)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.details});

  final MyReportDetails details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final report = details.report;
    final number = report.listingNumber;
    final subtitle = [
      if (number != null) l10n.listingLine(number),
      if (details.location.isNotEmpty) details.location,
    ].join(' · ');

    Widget info(String label, String value) => Row(
      children: [
        Text(label, style: AppTextStyles.caption.copyWith(color: AppColors.textMuted)),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
          ),
        ),
      ],
    );

    return SettingsCard(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.reportCodeLabel(report.code),
                style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink),
              ),
            ),
            ReportStatusChip(chip: report.status.chip(l10n)),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(16)),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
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
                      report.targetName,
                      style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                    ),
                    if (subtitle.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(subtitle, style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted)),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        info(l10n.reportType, report.typeLabel(l10n)),
        const SizedBox(height: 10),
        info(l10n.reasonLabel, report.reason),
        const SizedBox(height: 10),
        info(l10n.sentAtLabel, ArabicDate.withTime(report.createdAt)),
        if (details.description.isNotEmpty) ...[
          const SizedBox(height: 14),
          Text(
            l10n.whatYouWrote,
            style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
          ),
          const SizedBox(height: 6),
          Text(details.description, style: AppTextStyles.caption.copyWith(color: AppColors.textMuted, height: 1.7)),
        ],
        if (details.attachments > 0) ...[
          const SizedBox(height: 12),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(color: AppColors.lilac, borderRadius: BorderRadius.circular(999)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppIcon(AppIcons.file, size: 13, color: AppColors.primary),
                  const SizedBox(width: 6),
                  Text(
                    l10n.attachmentsCount(details.attachments),
                    style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// المراحل: دوائر ✓ موصولة بخط، والأخيرة بنفسجي.
class _StagesCard extends StatelessWidget {
  const _StagesCard({required this.details});

  final MyReportDetails details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final stages = details.stages;
    return SettingsCard(
      title: l10n.reportStagesTitle,
      children: [
        for (final (index, stage) in stages.indexed)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: 24,
                  child: Column(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                        child: const AppIcon(AppIcons.check, size: 12, color: AppColors.white),
                      ),
                      if (index < stages.length - 1)
                        Expanded(child: Container(width: 2, color: AppColors.primary.withValues(alpha: 0.3))),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: index < stages.length - 1 ? 16 : 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          stage.title,
                          style: AppTextStyles.bodyMd.copyWith(
                            fontWeight: FontWeight.w700,
                            color: index == stages.length - 1 ? AppColors.primary : AppColors.ink,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${ArabicDate.dayMonth(stage.at)} · ${ArabicDate.time(stage.at)}',
                          style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _ReplyCard extends StatelessWidget {
  const _ReplyCard({required this.reply});

  final ReportReply reply;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.35), width: 1.4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: const BoxDecoration(gradient: AppColors.bubbleGradient, shape: BoxShape.circle),
                child: const AppIcon(AppIcons.shield, size: 20, color: AppColors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.adminReplyTitle, style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.ink)),
                    const SizedBox(height: 2),
                    Text(
                      ArabicDate.withTime(reply.at),
                      style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(16)),
            child: Text(reply.text, style: AppTextStyles.bodySm.copyWith(color: AppColors.ink, height: 1.7)),
          ),
          if (reply.action.isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(color: AppColors.lilac, borderRadius: BorderRadius.circular(14)),
              child: Row(
                children: [
                  const AppIcon(AppIcons.check, size: 14, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.actionTaken(reply.action),
                      style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _HelpfulButton extends StatelessWidget {
  const _HelpfulButton({required this.label, required this.selected, required this.onTap});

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
          padding: const EdgeInsets.symmetric(vertical: 13),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.lilac : AppColors.surfaceSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected ? AppColors.primary : AppColors.white.withValues(alpha: 0)),
          ),
          child: Text(
            label,
            style: AppTextStyles.bodySm.copyWith(
              fontWeight: FontWeight.w700,
              color: selected ? AppColors.primary : AppColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

/// «عندك سؤال؟ تواصل مع الدعم» بحدود بنفسجية.
class _AskSupportButton extends StatelessWidget {
  const _AskSupportButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppColors.primary, width: 1.4),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppIcon(AppIcons.message, size: 18, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                context.l10n.askSupport,
                style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
