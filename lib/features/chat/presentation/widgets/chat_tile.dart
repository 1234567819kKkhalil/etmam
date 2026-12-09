import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/presentation/chat_ui.dart';
import 'package:etmam/features/chat/presentation/widgets/chat_common.dart';
import 'package:flutter/material.dart';

/// CH01 · كرت المحادثة: أبيض بزوايا 22 (14×12)، صورة 56، الاسم والمعاينة وشيب الإعلان، والوقت والعدّاد.
class ChatTile extends StatelessWidget {
  const ChatTile({required this.conversation, required this.onTap, super.key, this.onLongPress});

  final Conversation conversation;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final c = conversation;
    final unread = c.unread > 0;
    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: AppColors.primary.withValues(alpha: unread ? 0.12 : 0.06)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              ChatAvatar(url: c.user.avatarUrl, size: 56, ring: unread, online: c.user.online),
              const SizedBox(width: 12),
              Expanded(child: _Body(conversation: c)),
              const SizedBox(width: 12),
              _Meta(conversation: c),
            ],
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.conversation});

  final Conversation conversation;

  @override
  Widget build(BuildContext context) {
    final c = conversation;
    final listing = c.listing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(c.user.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: ChatText.name),
            ),
            if (c.user.verified) ...[
              const SizedBox(width: 4),
              const AppIcon(AppIcons.verified, size: 14, color: AppColors.verifiedBadge),
            ],
            if (c.pinned) ...[
              const SizedBox(width: 6),
              const AppIcon(AppIcons.pin, size: 13, color: AppColors.textMuted),
            ],
          ],
        ),
        const SizedBox(height: 4),
        _Preview(conversation: c),
        if (listing != null) ...[
          const SizedBox(height: 8),
          _ListingChip(listing: listing),
        ],
      ],
    );
  }
}

/// «يكتب الآن ...» أو رسالة صوتية أو نص آخر رسالة (عريض إذا مش مقروءة).
class _Preview extends StatelessWidget {
  const _Preview({required this.conversation});

  final Conversation conversation;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = conversation;
    final unread = c.unread > 0;
    final style = unread
        ? AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink)
        : ChatText.muted;
    if (c.typing) {
      return Row(
        children: [
          Text(
            l10n.typingNow,
            style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.verifiedBadge),
          ),
          const SizedBox(width: 6),
          const TypingDots(),
        ],
      );
    }
    final message = c.lastMessage;
    if (message == null) return const SizedBox.shrink();
    if (message.kind == MessageKind.voice) {
      return Row(
        children: [
          AppIcon(AppIcons.mic, size: 15, color: unread ? AppColors.primary : AppColors.textMuted),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              '${l10n.voiceMessage} · ${ChatLabels.duration(message.voiceSeconds ?? 0)}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
          ),
        ],
      );
    }
    return Text(ChatLabels.preview(l10n, message), maxLines: 1, overflow: TextOverflow.ellipsis, style: style);
  }
}

/// شيب الإعلان: #F6F4FA بزوايا 8، صورة 18 ونص 11 رمادي.
class _ListingChip extends StatelessWidget {
  const _ListingChip({required this.listing});

  final ChatListingRef listing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 8, 4),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: SizedBox.square(dimension: 18, child: EtmamImage(listing.imageUrl)),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              '${listing.title} · #${listing.number}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.tiny.copyWith(color: AppColors.textMuted),
            ),
          ),
        ],
      ),
    );
  }
}

/// الوقت (11 بولد)، وتحته يا عدّاد متدرّج 22، يا علامة القراءة، يا جرس مكتوم.
class _Meta extends StatelessWidget {
  const _Meta({required this.conversation});

  final Conversation conversation;

  @override
  Widget build(BuildContext context) {
    final c = conversation;
    final message = c.lastMessage;
    final unread = c.unread > 0;
    final muted = c.isMuted(DateTime.now());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (message != null)
          Text(
            ChatLabels.listTime(context.l10n, message.sentAt),
            style: AppTextStyles.tiny.copyWith(
              fontWeight: FontWeight.w700,
              color: unread ? AppColors.primary : AppColors.textMuted,
            ),
          ),
        const SizedBox(height: 8),
        if (unread)
          Container(
            constraints: const BoxConstraints(minWidth: 22),
            height: 22,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: muted ? null : AppColors.bubbleGradient,
              color: muted ? AppColors.borderMuted : null,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Text(
              c.unread > 99 ? '99+' : '${c.unread}',
              style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w700, color: AppColors.white, height: 1),
            ),
          )
        else if (muted)
          const AppIcon(AppIcons.bellOff, size: 16, color: AppColors.textMuted)
        else if (message != null && message.isMine)
          AppIcon(
            message.status == MessageStatus.read ? AppIcons.checkDouble : AppIcons.check,
            size: 16,
            color: message.status == MessageStatus.read ? AppColors.primary : AppColors.textMuted,
          )
        else
          const SizedBox(height: 16),
      ],
    );
  }
}

/// سكلتون القائمة أول ما تفتح.
class ChatTileSkeleton extends StatelessWidget {
  const ChatTileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.06)),
      ),
      child: const Row(
        children: [
          EtmamSkeleton(width: 56, height: 56, shape: BoxShape.circle),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EtmamSkeleton(width: 120, height: 14, radius: 7),
                SizedBox(height: 8),
                EtmamSkeleton(width: 190, height: 12, radius: 6),
              ],
            ),
          ),
          SizedBox(width: 12),
          EtmamSkeleton(width: 32, height: 10, radius: 5),
        ],
      ),
    );
  }
}
