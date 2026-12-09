import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/presentation/chat_actions.dart';
import 'package:etmam/features/chat/presentation/chat_ui.dart';
import 'package:etmam/features/chat/presentation/cubit/conversation_cubit.dart';
import 'package:etmam/features/chat/presentation/widgets/chat_common.dart';
import 'package:etmam/features/chat/presentation/widgets/chat_intro.dart';
import 'package:etmam/features/chat/presentation/widgets/conversation_bars.dart';
import 'package:etmam/features/chat/presentation/widgets/message_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// CH02 / CH03 / CH05 / CHD01 / CHD02 · المحادثة.
/// الرسائل من تحت لفوق (الأحدث تحت)، وبالبحث بتتلوّن النتيجة الحالية وبننزل/نطلع عليها.
class ConversationPage extends StatefulWidget {
  const ConversationPage({super.key});

  @override
  State<ConversationPage> createState() => _ConversationPageState();
}

class _ConversationPageState extends State<ConversationPage> {
  /// مفاتيح نتائج البحث بس (عشان نوصل للرسالة بالسكرول).
  final Map<String, GlobalKey> _keys = {};

  GlobalKey _keyFor(String id) => _keys.putIfAbsent(id, GlobalKey.new);

  void _jumpTo(String? messageId) {
    if (messageId == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final target = _keys[messageId]?.currentContext;
      if (target == null || !target.mounted) return;
      Scrollable.ensureVisible(
        target,
        alignment: 0.5,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ConversationCubit>();
    return BlocConsumer<ConversationCubit, ConversationState>(
      listenWhen: (previous, current) => previous.search?.current != current.search?.current,
      listener: (context, state) => _jumpTo(state.search?.current),
      builder: (context, state) {
        final conversation = state.conversation;
        final search = state.search;
        return PopScope(
          // الرجوع وهو بيبحث بيسكّر البحث بس
          canPop: search == null,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) cubit.closeSearch();
          },
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.dark,
            child: Scaffold(
              backgroundColor: AppColors.scaffold,
              body: ChatDotsBackground(
                child: Column(
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      child: search != null
                          ? ConversationSearchBar(onChanged: cubit.search, onCancel: cubit.closeSearch)
                          : ConversationTopBar(
                              user: conversation?.user,
                              typing: conversation?.typing ?? false,
                              onProfile: () => ChatActions.openProfile(context, conversation!.user),
                              onCall: conversation == null
                                  ? null
                                  : () => unawaited(ChatActions.call(context, conversation.user)),
                              onMore: conversation == null ? null : () => unawaited(ChatActions.more(context)),
                            ),
                    ),
                    Expanded(child: _body(context, state)),
                    if (search != null)
                      SearchResultsBar(
                        search: search,
                        onOlder: () => cubit.moveSearch(older: true),
                        onNewer: () => cubit.moveSearch(older: false),
                      )
                    else
                      ChatComposer(
                        // CH02 / CHD01: الردود السريعة جوا مربع الكتابة لحد ما يبعت أول رسالة
                        header: state.status == LoadStatus.ready && state.isFresh && conversation != null
                            ? QuickRepliesRow(
                                replies: conversation.user.isSupport
                                    ? QuickReplies.support(context.l10n)
                                    : conversation.listing != null
                                    ? QuickReplies.aboutListing(context.l10n)
                                    : QuickReplies.general(context.l10n),
                                onTap: (reply) => unawaited(ChatActions.send(context, reply)),
                              )
                            : null,
                        enabled: state.status == LoadStatus.ready,
                        onSend: (text) => context.read<ConversationCubit>().sendText(text),
                        onAttach: () => unawaited(ChatActions.sendPhoto(context)),
                        onCamera: () => unawaited(ChatActions.sendPhoto(context, fromCamera: true)),
                        onVoice: () => ChatActions.voice(context),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _body(BuildContext context, ConversationState state) {
    final l10n = context.l10n;
    final conversation = state.conversation;
    if (state.status == LoadStatus.loading && state.messages.isEmpty) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
    }
    if (state.status == LoadStatus.failure || conversation == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? l10n.genericError, textAlign: TextAlign.center, style: ChatText.muted),
            TextButton(onPressed: () => unawaited(context.read<ConversationCubit>().load()), child: Text(l10n.retry)),
          ],
        ),
      );
    }
    final search = state.search;
    final matches = search?.matches.toSet() ?? const <String>{};
    final startsWithListing = state.messages.firstOrNull?.kind == MessageKind.listingCard;
    final children = <Widget>[
      if (state.isFresh && !startsWithListing) ChatIntro(user: conversation.user),
      if (startsWithListing) ChatSystemChip(label: l10n.chatStartedAboutListing),
    ];
    DateTime? lastDay;
    for (final message in state.messages) {
      if (!startsWithListing && (lastDay == null || !ChatLabels.sameDay(lastDay, message.sentAt))) {
        children.add(ChatSystemChip(label: ChatLabels.dayChip(l10n, message.sentAt)));
      }
      lastDay = message.sentAt;
      final bubble = MessageBubble(
        key: matches.contains(message.id) ? _keyFor(message.id) : ValueKey(message.id),
        message: message,
        highlight: search?.query ?? '',
        focused: search?.current == message.id,
        onOpenListing: (listing) => ChatActions.openListing(context, listing),
        onRetry: () => unawaited(context.read<ConversationCubit>().retry(message)),
        onVoice: () => ChatActions.voice(context),
      );
      children.add(
        _AppearIn(key: ValueKey('in-${message.id}'), animate: message.status == MessageStatus.sending, child: bubble),
      );
    }
    if (conversation.typing && search == null) children.add(const TypingBubble());

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.translucent,
      // الرسائل قليلة نسبياً، فـ Column بسكرول معكوس بيخلّي «روح للنتيجة» يشتغل على أي رسالة
      child: SingleChildScrollView(
        reverse: true,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (index, child) in children.indexed) ...[
              // فيجما: 12 بين الرسائل بالمحادثة عن إعلان (CHD01/02)، و10 بالعادية (CH03)
              if (index > 0) SizedBox(height: startsWithListing ? 12 : 10),
              child,
            ],
          ],
        ),
      ),
    );
  }
}

/// الرسالة اللي لسا بتنبعت بتطلع من تحت بنعومة (وبعد ما تنبعت ما بتتحرّك مرة ثانية).
class _AppearIn extends StatelessWidget {
  const _AppearIn({required this.child, required this.animate, super.key});

  final Widget child;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    if (!animate) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(offset: Offset(0, (1 - value) * 12), child: child),
      ),
      child: child,
    );
  }
}
