import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_action_sheet.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/presentation/chat_ui.dart';
import 'package:etmam/features/chat/presentation/widgets/chat_common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum ChatMenuAction { profile, search, media, mute, pin, archive, delete, block, report }

/// CH04 · قائمة الخيارات: أبيض بزوايا 20 (عرض 250) تحت زر «المزيد».
Future<ChatMenuAction?> showChatOptionsMenu(BuildContext context, {required Conversation conversation}) {
  return showGeneralDialog<ChatMenuAction>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: AppColors.shade.withValues(alpha: 0.25),
    pageBuilder: (context, _, _) => _OptionsMenu(conversation: conversation),
    transitionBuilder: (context, animation, _, child) {
      final curve = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curve,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.92, end: 1).animate(curve),
          alignment: Alignment.topLeft,
          child: child,
        ),
      );
    },
  );
}

class _OptionsMenu extends StatelessWidget {
  const _OptionsMenu({required this.conversation});

  final Conversation conversation;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = conversation.isMuted(DateTime.now());
    void pick(ChatMenuAction action) {
      unawaited(HapticFeedback.selectionClick());
      Navigator.of(context).pop(action);
    }

    return Align(
      alignment: AlignmentDirectional.topEnd,
      child: Padding(
        // تحت التوب بار: 50 + 40 + 8
        padding: EdgeInsetsDirectional.only(top: MediaQuery.paddingOf(context).top + 54, end: 16),
        child: Material(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            width: 250,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryDark.withValues(alpha: 0.16),
                  blurRadius: 32,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _Item(icon: AppIcons.user, label: l10n.menuViewProfile, onTap: () => pick(ChatMenuAction.profile)),
                _Item(icon: AppIcons.search, label: l10n.menuSearch, onTap: () => pick(ChatMenuAction.search)),
                _Item(icon: AppIcons.image, label: l10n.menuMedia, onTap: () => pick(ChatMenuAction.media)),
                _Item(
                  icon: AppIcons.bellOff,
                  label: l10n.menuMute,
                  trailing: IgnorePointer(
                    child: SizedBox(
                      height: 24,
                      child: FittedBox(
                        child: Switch(
                          value: muted,
                          onChanged: (_) {},
                          activeTrackColor: AppColors.primary,
                          inactiveTrackColor: AppColors.borderInput,
                          inactiveThumbColor: AppColors.white,
                          trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
                        ),
                      ),
                    ),
                  ),
                  onTap: () => pick(ChatMenuAction.mute),
                ),
                _Item(
                  icon: AppIcons.pin,
                  label: conversation.pinned ? l10n.menuUnpin : l10n.menuPin,
                  onTap: () => pick(ChatMenuAction.pin),
                ),
                if (!conversation.archived)
                  _Item(icon: AppIcons.archive, label: l10n.menuArchive, onTap: () => pick(ChatMenuAction.archive)),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: Divider(height: 1, thickness: 1, color: AppColors.divider),
                ),
                _Item(
                  icon: AppIcons.trash,
                  label: l10n.menuDelete,
                  danger: true,
                  onTap: () => pick(ChatMenuAction.delete),
                ),
                _Item(icon: AppIcons.ban, label: l10n.menuBlock, danger: true, onTap: () => pick(ChatMenuAction.block)),
                _Item(
                  icon: AppIcons.flag,
                  label: l10n.menuReport,
                  danger: true,
                  onTap: () => pick(ChatMenuAction.report),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// سطر بالقائمة (12×11): مربع أيقونة 32 بزوايا 10 (لافندر، أو #FDF1EC للأحمر) ونص 14 Medium.
class _Item extends StatelessWidget {
  const _Item({required this.icon, required this.label, required this.onTap, this.danger = false, this.trailing});

  final String icon;
  final String label;
  final VoidCallback onTap;
  final bool danger;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final color = danger ? AppColors.expired : AppColors.primary;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: danger ? AppColors.expiredSoft : AppColors.lavender,
                borderRadius: BorderRadius.circular(10),
              ),
              child: AppIcon(icon, size: 17, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.bodyMd.copyWith(
                  fontWeight: FontWeight.w500,
                  color: danger ? AppColors.expired : AppColors.ink,
                ),
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}

/// CH07 · شيت «كتم إشعارات ...»: أربع مدد، والمختارة لافندر بحدود بنفسجية 1.5.
/// بيرجع المدة المختارة (أو null إذا سكّر).
class MuteSheet extends StatefulWidget {
  const MuteSheet({required this.name, super.key});

  final String name;

  @override
  State<MuteSheet> createState() => _MuteSheetState();
}

class _MuteSheetState extends State<MuteSheet> {
  MuteDuration _selected = MuteDuration.eightHours;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EtmamSheetHeader(title: l10n.muteTitle(widget.name)),
        const SizedBox(height: 6),
        Text(l10n.muteSubtitle, style: ChatText.muted),
        const SizedBox(height: 18),
        for (final (index, duration) in MuteDuration.values.indexed) ...[
          if (index > 0) const SizedBox(height: 8),
          _MuteOption(
            label: duration.label(l10n),
            selected: duration == _selected,
            onTap: () {
              unawaited(HapticFeedback.selectionClick());
              setState(() => _selected = duration);
            },
          ),
        ],
        const SizedBox(height: 22),
        EtmamSheetPillButton(label: l10n.muteAction, onPressed: () => Navigator.of(context).pop(_selected)),
      ],
    );
  }
}

class _MuteOption extends StatelessWidget {
  const _MuteOption({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: selected ? AppColors.lavender : AppColors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected ? AppColors.primary : AppColors.borderInput, width: selected ? 1.5 : 1),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: AppTextStyles.bodyMd.copyWith(
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? AppColors.primary : AppColors.ink,
                  ),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? AppColors.primary : AppColors.borderStrong,
                    width: selected ? 6 : 1.5,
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

/// CH10 / CH11 · ديالوج التأكيد: دائرة 72 #FDF1EC، عنوان 20 بولد، وصف 13.5،
/// زر أحمر #DB5D33 وتحته «إلغاء» رمادي. بيرجع true إذا أكّد.
Future<bool> showChatConfirmDialog(
  BuildContext context, {
  required String icon,
  required String title,
  required String body,
  required String confirmLabel,
}) async {
  final confirmed = await showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: AppColors.shade.withValues(alpha: 0.55),
    transitionDuration: const Duration(milliseconds: 240),
    pageBuilder: (context, _, _) => _ConfirmDialog(icon: icon, title: title, body: body, confirmLabel: confirmLabel),
    transitionBuilder: (context, animation, _, child) {
      final curve = CurvedAnimation(parent: animation, curve: Curves.easeOutBack, reverseCurve: Curves.easeIn);
      return FadeTransition(
        opacity: animation,
        child: ScaleTransition(scale: Tween<double>(begin: 0.9, end: 1).animate(curve), child: child),
      );
    },
  );
  return confirmed ?? false;
}

class _ConfirmDialog extends StatelessWidget {
  const _ConfirmDialog({required this.icon, required this.title, required this.body, required this.confirmLabel});

  final String icon;
  final String title;
  final String body;
  final String confirmLabel;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Material(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(28),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 28, 22, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 72,
                    height: 72,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(color: AppColors.expiredSoft, shape: BoxShape.circle),
                    child: AppIcon(icon, size: 30, color: AppColors.expired),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.h2.copyWith(color: AppColors.ink),
                ),
                const SizedBox(height: 8),
                Text(
                  body,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySm.copyWith(fontSize: 13.5, height: 21 / 13.5, color: AppColors.textMuted),
                ),
                const SizedBox(height: 22),
                Material(
                  color: AppColors.expired,
                  borderRadius: BorderRadius.circular(26),
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(true),
                    borderRadius: BorderRadius.circular(26),
                    child: SizedBox(
                      height: 52,
                      child: Center(
                        child: Text(
                          confirmLabel,
                          style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.white),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Material(
                  color: AppColors.surfaceSoft,
                  borderRadius: BorderRadius.circular(26),
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(false),
                    borderRadius: BorderRadius.circular(26),
                    child: SizedBox(
                      height: 52,
                      child: Center(
                        child: Text(
                          context.l10n.cancel,
                          style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.chipText),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
