import 'dart:async';

import 'package:etmam/core/config/env.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/services/external_launcher.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_action_sheet.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

/// وين بنشارك رابط البروفايل (SP05).
enum ShareTarget { whatsApp, snapchat, x, telegram, messages, instagram, email, more }

/// SP05 · مشاركة بروفايل البائع: معاينة، تطبيقات، نسخ الرابط، وكود QR.
class ShareSellerSheet extends StatelessWidget {
  const ShareSellerSheet({required this.profile, super.key});

  final SellerProfile profile;

  /// «etmam.app/seller/abufaisal» بدون https للعرض.
  static String link(SellerProfile profile) => '${Env.webBaseUrl}/seller/${profile.slug}';

  static String displayLink(SellerProfile profile) => link(profile).replaceFirst(RegExp('^https?://'), '');

  Future<void> _share(BuildContext context, ShareTarget target) async {
    final l10n = context.l10n;
    final url = link(profile);
    final message = l10n.shareSellerMessage(profile.name, url);
    final launcher = getIt<ExternalLauncher>();
    final opened = switch (target) {
      ShareTarget.whatsApp => await launcher.shareWhatsApp(message),
      ShareTarget.telegram => await launcher.shareTelegram(url: url, text: l10n.shareSellerMessage(profile.name, '')),
      ShareTarget.x => await launcher.shareX(message),
      ShareTarget.messages => await launcher.shareSms(message),
      ShareTarget.email => await launcher.shareEmail(subject: profile.name, body: message),
      // سناب وانستقرام ما إلهم رابط مشاركة مباشر، فبنفتح قائمة المشاركة تبعت الجهاز
      ShareTarget.snapchat || ShareTarget.instagram || ShareTarget.more => await _systemShare(message),
    };
    if (opened || !context.mounted) return;
    // التطبيق مش موجود: بننسخ الرابط بداله
    await Clipboard.setData(ClipboardData(text: url));
    if (context.mounted) context.showSnack(l10n.shareAppUnavailable);
  }

  Future<bool> _systemShare(String message) async {
    final result = await SharePlus.instance.share(ShareParams(text: message, subject: profile.name));
    return result.status != ShareResultStatus.unavailable;
  }

  Future<void> _copy(BuildContext context) async {
    unawaited(HapticFeedback.selectionClick());
    await Clipboard.setData(ClipboardData(text: link(profile)));
    if (context.mounted) context.showSnack(context.l10n.profileLinkCopied);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final apps = [
      (ShareTarget.whatsApp, l10n.shareWhatsApp, AppColors.whatsapp, AppIcons.whatsapp),
      (ShareTarget.snapchat, l10n.shareSnapchat, AppColors.shareSnapchat, AppIcons.camera),
      (ShareTarget.x, l10n.shareX, AppColors.shareX, AppIcons.x),
      (ShareTarget.telegram, l10n.shareTelegram, AppColors.shareTelegram, AppIcons.send),
      (ShareTarget.messages, l10n.shareMessages, AppColors.shareMessages, AppIcons.message),
      (ShareTarget.instagram, l10n.shareInstagram, AppColors.shareInstagram, AppIcons.instagram),
      (ShareTarget.email, l10n.shareEmail, AppColors.primary, AppIcons.mail),
      (ShareTarget.more, l10n.shareMore, AppColors.surfaceSunken, AppIcons.more),
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EtmamSheetHeader(title: l10n.shareSellerTitle, fontSize: 18),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(18)),
          child: Row(
            children: [
              SellerAvatar(
                url: profile.avatarUrl,
                size: 54,
                border: Border.all(color: AppColors.white, width: 2),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(profile.name, style: AppTextStyles.title.copyWith(color: AppColors.ink)),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const AppIcon(AppIcons.starFilled, size: 12, color: AppColors.star),
                        const SizedBox(width: 4),
                        Text(
                          '${l10n.activeListingsCount(profile.stats.activeListings)} · '
                          '${profile.rating.average.toStringAsFixed(1)}',
                          style: SellerText.muted,
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      displayLink(profile),
                      textDirection: TextDirection.ltr,
                      style: SellerText.mutedSmall.copyWith(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 16,
          childAspectRatio: 87 / 82,
          children: [
            for (final (target, label, color, icon) in apps)
              _ShareApp(
                label: label,
                color: color,
                icon: icon,
                iconColor: target == ShareTarget.more ? AppColors.primary : AppColors.white,
                onTap: () => _share(context, target),
              ),
          ],
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsetsDirectional.only(start: 16, end: 8, top: 8, bottom: 8),
          decoration: BoxDecoration(
            color: AppColors.surfaceSoft,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.borderInput),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  displayLink(profile),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.right,
                  style: AppTextStyles.labelMd.copyWith(color: AppColors.textMuted),
                ),
              ),
              const SizedBox(width: 12),
              Material(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(999),
                child: InkWell(
                  onTap: () => _copy(context),
                  borderRadius: BorderRadius.circular(999),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Text(
                      l10n.copyLink,
                      style: AppTextStyles.labelMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.borderInput),
              ),
              child: QrImageView(
                data: link(profile),
                size: 54,
                padding: EdgeInsets.zero,
                eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: AppColors.toast),
                dataModuleStyle: const QrDataModuleStyle(
                  dataModuleShape: QrDataModuleShape.square,
                  color: AppColors.toast,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.profileQrTitle,
                    style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                  ),
                  const SizedBox(height: 2),
                  Text(l10n.profileQrHint, style: SellerText.mutedSmall),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// دائرة تطبيق 56 بأيقونة 26 واسمه تحتها.
class _ShareApp extends StatelessWidget {
  const _ShareApp({
    required this.label,
    required this.color,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  final String label;
  final Color color;
  final String icon;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: AppIcon(icon, size: 26, color: iconColor),
            ),
            const SizedBox(height: 8),
            Text(label, maxLines: 1, style: AppTextStyles.captionMedium.copyWith(color: AppColors.ink)),
          ],
        ),
      ),
    );
  }
}
