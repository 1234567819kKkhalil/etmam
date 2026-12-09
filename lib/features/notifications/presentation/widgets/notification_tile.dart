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

/// NT01 · كرت الإشعار (14×12، زوايا 18):
/// الجديد أبيض بظل خفيف وعنوان بولد ونقطة برتقالية تحت الوقت، والمقروء #FBFAFE بدون ظل وعنوان Medium.
class NotificationTile extends StatelessWidget {
  const NotificationTile({required this.notification, required this.onTap, super.key, this.onAction});

  final AppNotification notification;
  final VoidCallback onTap;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final n = notification;
    final unread = !n.read;
    final action = unread ? n.type.action(l10n) : null;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        color: unread ? AppColors.white : AppColors.surfaceRead,
        borderRadius: BorderRadius.circular(18),
        boxShadow: unread ? const [BoxShadow(color: AppColors.softShadow, blurRadius: 14, offset: Offset(0, 4))] : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Leading(notification: n),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                        const SizedBox(height: 4),
                        _ActionChip(action: action, onTap: onAction ?? onTap),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  children: [
                    Text(
                      NotificationLabels.time(l10n, n.createdAt),
                      style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted, height: 1.2),
                    ),
                    if (unread) ...[
                      const SizedBox(height: 8),
                      Container(
                        width: 9,
                        height: 9,
                        decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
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
        decoration: BoxDecoration(color: look.tint, borderRadius: BorderRadius.circular(14)),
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
