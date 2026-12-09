import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/profile/domain/entities/followed_seller.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_common.dart';
import 'package:flutter/material.dart';

/// FO02 · شيت «إلغاء متابعة ...؟»: الصورة 76، العنوان 19، الوصف 13.5، «وقّف الإشعارات بس»،
/// زر «إلغاء المتابعة» البرتقالي الغامق و«خليني متابع».
/// بيرجع true إذا اختار إلغاء المتابعة.
class UnfollowSheet extends StatefulWidget {
  const UnfollowSheet({required this.seller, required this.onNotificationsChanged, super.key});

  final FollowedSeller seller;

  /// المفتاح بيشتغل فوراً (بدون ما يسكّر الشيت).
  final ValueChanged<bool> onNotificationsChanged;

  @override
  State<UnfollowSheet> createState() => _UnfollowSheetState();
}

class _UnfollowSheetState extends State<UnfollowSheet> {
  late bool _notificationsOn = widget.seller.notificationsOn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 12),
        Center(child: SellerAvatar(url: widget.seller.avatarUrl, size: 76)),
        const SizedBox(height: 12),
        Text(
          l10n.unfollowTitle(widget.seller.name),
          textAlign: TextAlign.center,
          style: AppTextStyles.title.copyWith(fontSize: 19, color: AppColors.ink, height: 1.2),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.unfollowBody,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodySm.copyWith(fontSize: 13.5, height: 22 / 13.5, color: AppColors.textMuted),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
          child: Row(
            children: [
              const AppIcon(AppIcons.bell, size: 18, color: AppColors.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.muteInsteadOfUnfollow,
                  style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w500, color: AppColors.ink),
                ),
              ),
              SizedBox(
                width: 42,
                height: 24,
                child: FittedBox(
                  child: Switch(
                    // مشغّل = الإشعارات شغّالة؛ لما يطفيه بتوقف الإشعارات وبيضل متابع
                    value: _notificationsOn,
                    onChanged: (value) {
                      setState(() => _notificationsOn = value);
                      widget.onNotificationsChanged(value);
                    },
                    activeTrackColor: AppColors.primary,
                    inactiveTrackColor: AppColors.borderInput,
                    trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Material(
          color: AppColors.expired,
          borderRadius: BorderRadius.circular(29),
          child: InkWell(
            onTap: () => Navigator.of(context).pop(true),
            borderRadius: BorderRadius.circular(29),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 8, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.unfollow,
                      style: AppTextStyles.title.copyWith(fontSize: 15.5, color: AppColors.white, height: 1.2),
                    ),
                  ),
                  Container(
                    width: 42,
                    height: 42,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                    child: const AppIcon(AppIcons.arrowNext, size: 18, color: AppColors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Material(
          color: AppColors.surfaceSoft,
          borderRadius: BorderRadius.circular(999),
          child: InkWell(
            onTap: () => Navigator.of(context).pop(false),
            borderRadius: BorderRadius.circular(999),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Text(
                l10n.keepFollowing,
                textAlign: TextAlign.center,
                style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.ink, height: 1.2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
