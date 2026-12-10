import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/notifications/domain/entities/app_notification.dart';
import 'package:etmam/features/notifications/presentation/notifications_ui.dart';
import 'package:flutter/material.dart';

/// NT01 · كرت الإشعار المميّز: شريط ملوّن بلون نوع الإشعار على طرف الكرت الجديد،
/// شيب القسم («السوم»، «الرسائل») مع الوقت فوق، العنوان والنص، وزر الإجراء.
/// الجديد أبيض بحدود ملوّنة خفيفة وظل ونقطة برتقالية، والمقروء #FBFAFE بدون ظل وعنوان Medium.
class NotificationTile extends StatelessWidget {
  const NotificationTile({required this.notification, required this.onTap, super.key, this.onAction});

  final AppNotification notification;
  final VoidCallback onTap;
  final VoidCallback? onAction;

  static const double _radius = 20;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final n = notification;
    final unread = !n.read;
    final action = unread ? n.type.action(l10n) : null;
    final accent = n.type.accent;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        color: unread ? AppColors.white : AppColors.surfaceRead,
        borderRadius: BorderRadius.circular(_radius),
        border: Border.all(color: unread ? accent.withValues(alpha: 0.22) : AppColors.borderFaint),
        boxShadow: unread
            ? [BoxShadow(color: accent.withValues(alpha: 0.12), blurRadius: 18, offset: const Offset(0, 6))]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_radius),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // شريط اللون على طرف الكرت (للجديد بس)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: unread ? 4 : 0,
                    color: accent,
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 14, 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _Leading(notification: n),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    _CategoryChip(label: n.category.label(l10n), color: accent),
                                    const Spacer(),
                                    Text(
                                      NotificationLabels.time(l10n, n.createdAt),
                                      style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted, height: 1.2),
                                    ),
                                    if (unread) ...[
                                      const SizedBox(width: 6),
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration: const BoxDecoration(
                                          color: AppColors.secondary,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  n.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.bodyMd.copyWith(
                                    fontWeight: unread ? FontWeight.w700 : FontWeight.w500,
                                    color: AppColors.ink,
                                  ),
                                ),
                                if (n.body.isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    n.body,
                                    style: AppTextStyles.bodySm.copyWith(
                                      fontSize: 12.5,
                                      height: 19 / 12.5,
                                      color: AppColors.textMuted,
                                    ),
                                  ),
                                ],
                                if (action != null) ...[
                                  const SizedBox(height: 8),
                                  _ActionChip(action: action, onTap: onAction ?? onTap),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// شيب القسم الصغير بلون نوع الإشعار (خلفية 10%).
class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(999)),
      child: Text(
        label,
        style: AppTextStyles.tinyMedium.copyWith(fontSize: 10.5, fontWeight: FontWeight.w700, color: color, height: 1.2),
      ),
    );
  }
}

/// مربع الأيقونة 46 (زوايا 14)، أو صورة صاحب الإشعار 46 مع شارة 22 بحدود بيضا.
class _Leading extends StatelessWidget {
  const _Leading({required this.notification});

  final AppNotification notification;

  @override
  Widget build(BuildContext context) {
    final look = notification.type.look;
    if (!look.avatar) {
      return Container(
        width: 46,
        height: 46,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: look.tint,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: look.ink.withValues(alpha: 0.18), width: 1.5),
        ),
        child: AppIcon(look.icon, size: 22, color: look.ink),
      );
    }
    return SizedBox.square(
      dimension: 46,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: ClipOval(
              child: ColoredBox(
                color: AppColors.lavender,
                child: EtmamImage(notification.actorAvatarUrl, placeholderIcon: AppIcons.user),
              ),
            ),
          ),
          PositionedDirectional(
            end: -2,
            top: 26,
            child: Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: look.tint,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white, width: 2),
              ),
              child: AppIcon(look.icon, size: 12, color: look.ink),
            ),
          ),
        ],
      ),
    );
  }
}

/// الزر الصغير (12×6، كبسولة) ونص 12 بولد.
class _ActionChip extends StatelessWidget {
  const _ActionChip({required this.action, required this.onTap});

  final NotificationAction action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: action.background,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Text(
            action.label,
            style: AppTextStyles.captionMedium.copyWith(fontWeight: FontWeight.w700, color: action.ink, height: 1.2),
          ),
        ),
      ),
    );
  }
}

class NotificationTileSkeleton extends StatelessWidget {
  const NotificationTileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EtmamSkeleton(width: 46, height: 46),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EtmamSkeleton(width: 150, height: 14, radius: 7),
                SizedBox(height: 8),
                EtmamSkeleton(height: 12, radius: 6),
                SizedBox(height: 6),
                EtmamSkeleton(width: 120, height: 12, radius: 6),
              ],
            ),
          ),
          SizedBox(width: 12),
          EtmamSkeleton(width: 24, height: 10, radius: 5),
        ],
      ),
    );
  }
}
