import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/services/external_launcher.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/core/widgets/etmam_action_sheet.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/presentation/chat_ui.dart';
import 'package:etmam/features/chat/presentation/cubit/conversation_cubit.dart';
import 'package:etmam/features/chat/presentation/widgets/chat_menus.dart';
import 'package:etmam/features/profile/presentation/seller_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// اللي بينبعت لصفحة «الصور والروابط» (CH06).
class ChatMediaArgs {
  const ChatMediaArgs({required this.conversationId, required this.userName});

  final String conversationId;
  final String userName;
}

/// كل أزرار المحادثة: الاتصال، الإرفاق، الردود السريعة، وقائمة الخيارات (CH04) مع
/// الكتم (CH07–CH08)، التثبيت (CH09)، الحذف (CH10)، الحظر (CH11)، الإبلاغ (CH12) والتوستات (CH13–CH16).
abstract final class ChatActions {
  static Future<void> send(BuildContext context, String text) async {
    unawaited(HapticFeedback.lightImpact());
    await context.read<ConversationCubit>().sendText(text);
  }

  static Future<void> call(BuildContext context, ChatUser user) async {
    final phone = user.phone;
    final opened = phone != null && await getIt<ExternalLauncher>().call(phone);
    if (!opened && context.mounted) context.showSnack(context.l10n.callUnavailable, isError: true);
  }

  /// [fromCamera]: زر الكاميرا جوا الحقل، وإلا «+» (من المعرض).
  static Future<void> sendPhoto(BuildContext context, {bool fromCamera = false}) async {
    final cubit = context.read<ConversationCubit>();
    try {
      final file = await getIt<MediaPicker>().pickImage(fromCamera: fromCamera);
      if (file == null) return;
      await cubit.sendImage(file.path);
    } on PlatformException {
      if (context.mounted) context.showSnack(context.l10n.chatPhotoFailed, isError: true);
    }
  }

  static void voice(BuildContext context) =>
      showEtmamToast(context, title: context.l10n.voiceComingSoon, icon: AppIcons.mic);

  static void openListing(BuildContext context, ChatListingRef listing) => unawaited(context.push(listing.route));

  static void openProfile(BuildContext context, ChatUser user) =>
      unawaited(context.push(AppRoutes.sellerProfile(user.id)));

  /// CH04 · قائمة «المزيد».
  static Future<void> more(BuildContext context) async {
    final cubit = context.read<ConversationCubit>();
    final conversation = cubit.state.conversation;
    if (conversation == null) return;
    final action = await showChatOptionsMenu(context, conversation: conversation);
    if (action == null || !context.mounted) return;
    final user = conversation.user;
    switch (action) {
      case ChatMenuAction.profile:
        openProfile(context, user);
      case ChatMenuAction.search:
        cubit.openSearch();
      case ChatMenuAction.media:
        unawaited(
          context.push(
            AppRoutes.chatMedia(user.id),
            extra: ChatMediaArgs(conversationId: conversation.id, userName: user.name),
          ),
        );
      case ChatMenuAction.mute:
        await _toggleMute(context, cubit);
      case ChatMenuAction.pin:
        await _togglePin(context, cubit);
      case ChatMenuAction.archive:
        await _archive(context, cubit);
      case ChatMenuAction.delete:
        await _delete(context, cubit);
      case ChatMenuAction.block:
        await _block(context, cubit);
      case ChatMenuAction.report:
        await SellerActions.reportUser(context, userId: user.id, name: user.name, title: context.l10n.menuReport);
    }
  }

  /// CH07 ← CH08: مكتومة؟ بنرجّع الإشعارات، وإلا شيت المدة.
  static Future<void> _toggleMute(BuildContext context, ConversationCubit cubit) async {
    final conversation = cubit.state.conversation!;
    final l10n = context.l10n;
    if (conversation.isMuted(DateTime.now())) {
      if (await cubit.mute(null) && context.mounted) {
        showEtmamToast(context, title: l10n.chatUnmuted, icon: AppIcons.bell);
      }
      return;
    }
    final duration = await showEtmamActionSheet<MuteDuration>(
      context,
      builder: (_) => MuteSheet(name: conversation.user.name),
    );
    if (duration == null || !context.mounted) return;
    final ok = await cubit.mute(duration);
    if (!context.mounted) return;
    if (!ok) return _failed(context, cubit);
    showEtmamToast(
      context,
      title: l10n.chatMuted,
      subtitle: '${l10n.chatMutedBody} · ${duration.label(l10n)}',
      icon: AppIcons.bellOff,
      actionLabel: l10n.undo,
      onAction: () => unawaited(cubit.mute(null)),
    );
  }

  /// CH09.
  static Future<void> _togglePin(BuildContext context, ConversationCubit cubit) async {
    final ok = await cubit.togglePin();
    if (!context.mounted) return;
    if (!ok) return _failed(context, cubit);
    final l10n = context.l10n;
    final pinned = cubit.state.conversation?.pinned ?? false;
    showEtmamToast(
      context,
      title: pinned ? l10n.chatPinned : l10n.chatUnpinned,
      subtitle: pinned ? l10n.chatPinnedBody : null,
      icon: AppIcons.pin,
      actionLabel: l10n.undo,
      onAction: () => unawaited(cubit.togglePin()),
    );
  }

  /// CH13.
  static Future<void> _archive(BuildContext context, ConversationCubit cubit) async {
    final ok = await cubit.archive();
    if (!context.mounted) return;
    if (!ok) return _failed(context, cubit);
    final l10n = context.l10n;
    showEtmamToast(
      context,
      title: l10n.chatArchived,
      subtitle: l10n.chatArchivedBody,
      icon: AppIcons.archive,
      actionLabel: l10n.undo,
      onAction: () => unawaited(cubit.archive(archived: false)),
    );
  }

  /// CH10 ← CH14: بعد الحذف بنرجع للقائمة والتوست بيضل ظاهر فوقها.
  static Future<void> _delete(BuildContext context, ConversationCubit cubit) async {
    final l10n = context.l10n;
    final name = cubit.state.conversation!.user.name;
    final confirmed = await showChatConfirmDialog(
      context,
      icon: AppIcons.trash,
      title: l10n.deleteChatTitle,
      body: l10n.deleteChatBody(name),
      confirmLabel: l10n.menuDelete,
    );
    if (!confirmed || !context.mounted) return;
    final ok = await cubit.delete();
    if (!context.mounted) return;
    if (!ok) return _failed(context, cubit);
    unawaited(HapticFeedback.mediumImpact());
    showEtmamToast(context, title: l10n.chatDeleted, icon: AppIcons.trash);
    context.pop();
  }

  /// CH11 ← CH15.
  static Future<void> _block(BuildContext context, ConversationCubit cubit) async {
    final l10n = context.l10n;
    final name = cubit.state.conversation!.user.name;
    final confirmed = await showChatConfirmDialog(
      context,
      icon: AppIcons.ban,
      title: l10n.blockUserTitle(name),
      body: l10n.blockUserBody,
      confirmLabel: l10n.menuBlock,
    );
    if (!confirmed || !context.mounted) return;
    final ok = await cubit.block();
    if (!context.mounted) return;
    if (!ok) return _failed(context, cubit);
    unawaited(HapticFeedback.mediumImpact());
    showEtmamToast(context, title: l10n.userBlocked(name), subtitle: l10n.userBlockedBody, icon: AppIcons.ban);
    context.pop();
  }

  static void _failed(BuildContext context, ConversationCubit cubit) {
    if (!context.mounted) return;
    context.showSnack(cubit.state.errorMessage ?? context.l10n.genericError, isError: true);
  }
}
