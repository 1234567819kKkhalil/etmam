import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/presentation/widgets/chat_common.dart';
import 'package:flutter/material.dart';

/// CH02 · بداية محادثة جديدة: صورة 96 بحلقة، الاسم، شيب «معلن موثّق · 4.8 ★ · 7 صفقات»، وملاحظة الأمان.
class ChatIntro extends StatelessWidget {
  const ChatIntro({required this.user, super.key});

  final ChatUser user;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rating = user.rating;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 8),
      child: Column(
        children: [
          ChatAvatar(url: user.avatarUrl, size: 96, ring: true, online: user.online, dotSize: 18),
          const SizedBox(height: 12),
          Text(
            l10n.chatEmptyTitle(user.name),
            textAlign: TextAlign.center,
            style: AppTextStyles.h3.copyWith(color: AppColors.ink),
          ),
          if (user.verified && rating != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(999)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppIcon(AppIcons.verified, size: 14, color: AppColors.verifiedBadge),
                  const SizedBox(width: 6),
                  Text(
                    l10n.chatTrust(rating.toStringAsFixed(1), '${user.completedDeals}'),
                    style: AppTextStyles.captionMedium.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 10),
          Text(
            l10n.chatEmptyBody,
            textAlign: TextAlign.center,
            style: ChatText.muted.copyWith(height: 20 / 13),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.peach,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.peachBorder),
            ),
            child: Text(
              l10n.chatSafety,
              textAlign: TextAlign.center,
              style: AppTextStyles.captionMedium.copyWith(color: AppColors.ratingInk),
            ),
          ),
        ],
      ),
    );
  }
}

/// الردود السريعة (CH02 / CHD01): شيبس لافندر (12×7) ونص 12 بولد بنفسجي، بتلتف على سطرين بمسافة 8.
/// بتنحط جوا مربع الكتابة فوق سطر الإدخال.
class QuickRepliesRow extends StatelessWidget {
  const QuickRepliesRow({required this.replies, required this.onTap, super.key});

  final List<String> replies;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final reply in replies)
          Material(
            color: AppColors.lavender,
            borderRadius: BorderRadius.circular(999),
            child: InkWell(
              onTap: () => onTap(reply),
              borderRadius: BorderRadius.circular(999),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                child: Text(
                  reply,
                  style: AppTextStyles.captionMedium.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                    height: 1.2,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
