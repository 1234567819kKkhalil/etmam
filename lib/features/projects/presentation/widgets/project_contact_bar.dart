import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/presentation/project_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// الزر الأول بالشريط (الافتراضي «تواصل بالشات»، وبالسوم «قدّم سومك»).
typedef ContactBarAction = ({String label, String icon, Color color, VoidCallback onTap});

/// شريط التواصل تحت: «تواصل بالشات» البنفسجي، «واتساب» الأخضر، ودائرة الاتصال.
class ProjectContactBar extends StatelessWidget {
  const ProjectContactBar({
    required this.onChat,
    required this.onWhatsApp,
    required this.onCall,
    super.key,
    this.primary,
    this.showCall = true,
  });

  final VoidCallback onChat;
  final VoidCallback onWhatsApp;
  final VoidCallback onCall;

  /// بدل زر الشات.
  final ContactBarAction? primary;

  /// المشروع الخاص ما فيه اتصال (شات وواتساب بس).
  final bool showCall;

  /// الشريط العادي لمعلن (شات، واتساب برسالة جاهزة، اتصال).
  static Widget forSeller(
    ProjectSeller seller, {
    required String title,
    required int number,
    ContactBarAction? primary,
    bool showCall = true,
    ChatListingRef? listing,
  }) => Builder(
    builder: (context) => ProjectContactBar(
      primary: primary,
      showCall: showCall,
      onChat: () => ProjectActions.chat(context, seller, listing: listing),
      onWhatsApp: () => ProjectActions.whatsApp(context, seller, title: title, number: number),
      onCall: () => ProjectActions.call(context, seller),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(color: AppColors.primaryInk.withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, -6)),
        ],
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 16),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: _PillButton(
                  label: primary?.label ?? l10n.chatAction,
                  icon: primary?.icon ?? AppIcons.chat,
                  color: primary?.color ?? AppColors.primary,
                  onTap: primary?.onTap ?? onChat,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _PillButton(
                  label: l10n.whatsappAction,
                  icon: AppIcons.whatsapp,
                  color: AppColors.whatsapp,
                  onTap: onWhatsApp,
                ),
              ),
              if (showCall) ...[
                const SizedBox(width: 10),
                Semantics(
                  button: true,
                  label: l10n.callAction,
                  child: Material(
                    color: AppColors.white,
                    shape: const CircleBorder(side: BorderSide(color: AppColors.borderLilac, width: 1.2)),
                    child: InkWell(
                      onTap: () {
                        unawaited(HapticFeedback.lightImpact());
                        onCall();
                      },
                      customBorder: const CircleBorder(),
                      child: const SizedBox.square(
                        dimension: 52,
                        child: Center(child: AppIcon(AppIcons.phone, size: 20, color: AppColors.primary)),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton({required this.label, required this.icon, required this.color, required this.onTap});

  final String label;
  final String icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      shape: const StadiumBorder(),
      child: InkWell(
        onTap: () {
          unawaited(HapticFeedback.lightImpact());
          onTap();
        },
        customBorder: const StadiumBorder(),
        child: SizedBox(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppIcon(icon, size: 20, color: AppColors.white),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyMd.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// «الإبلاغ عن الإعلان»: بيرجع السبب المختار، أو null إذا سكّرها.
Future<String?> showReportSheet(BuildContext context) {
  final l10n = context.l10n;
  final reasons = [
    l10n.reportWrongInfo,
    l10n.reportDuplicate,
    l10n.reportSold,
    l10n.reportScam,
    l10n.reportOtherReason,
  ];
  return showEtmamBottomSheet<String>(
    context,
    title: l10n.reportTitle,
    child: _ReportReasons(reasons: reasons),
  );
}

class _ReportReasons extends StatefulWidget {
  const _ReportReasons({required this.reasons});

  final List<String> reasons;

  @override
  State<_ReportReasons> createState() => _ReportReasonsState();
}

class _ReportReasonsState extends State<_ReportReasons> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RadioGroup<String>(
          groupValue: _selected,
          onChanged: (value) => setState(() => _selected = value),
          child: Column(
            children: [
              for (final reason in widget.reasons)
                RadioListTile<String>(
                  value: reason,
                  contentPadding: EdgeInsets.zero,
                  activeColor: AppColors.primary,
                  title: Text(reason, style: AppTextStyles.bodyMd),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 52,
          child: FilledButton(
            onPressed: _selected == null ? null : () => Navigator.of(context).pop(_selected),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              disabledBackgroundColor: AppColors.surfaceSunken,
              shape: const StadiumBorder(),
              textStyle: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700),
            ),
            child: Text(context.l10n.sendReport),
          ),
        ),
      ],
    );
  }
}
