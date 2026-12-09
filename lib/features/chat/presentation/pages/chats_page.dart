import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/presentation/cubit/chats_cubit.dart';
import 'package:etmam/features/chat/presentation/widgets/chat_common.dart';
import 'package:etmam/features/chat/presentation/widgets/chat_tile.dart';
import 'package:etmam/features/chat/presentation/widgets/chats_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// CH01 · تاب «الرسائل»: الهيدر، التابات، وقائمة المحادثات (المثبّتة فوق).
class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  static Future<void> _open(BuildContext context, ChatUser user, {ChatListingRef? listing}) async {
    final cubit = context.read<ChatsCubit>();
    await context.push(AppRoutes.chatWith(user.id), extra: listing);
    // رجع من المحادثة: بنحدّث المعاينة والعدّادات بالخلفية
    if (!cubit.isClosed) unawaited(cubit.load(silent: true));
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChatsCubit>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.scaffold,
        body: BlocBuilder<ChatsCubit, ChatsState>(
          builder: (context, state) {
            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () => cubit.load(silent: true),
              child: CustomScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: ChatsHeader(
                      unread: state.unreadTotal,
                      online: state.online,
                      onSearch: cubit.search,
                      onNewChat: () => context.showSnack(context.l10n.startChatHint),
                      onOpenUser: (user) => unawaited(_open(context, user)),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                    sliver: SliverToBoxAdapter(
                      child: ChatsTabs(
                        selected: state.filter,
                        unread: state.unreadTotal,
                        onSelect: (filter) {
                          unawaited(HapticFeedback.selectionClick());
                          unawaited(cubit.setFilter(filter));
                        },
                      ),
                    ),
                  ),
                  ..._list(context, state),
                  // مسافة فوق البوتم نفيجيشن
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  List<Widget> _list(BuildContext context, ChatsState state) {
    final l10n = context.l10n;
    const padding = EdgeInsets.symmetric(horizontal: 20);
    if (state.status == LoadStatus.loading && state.conversations.isEmpty) {
      return [
        SliverPadding(
          padding: padding,
          sliver: SliverList.separated(
            itemCount: 4,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (_, _) => const ChatTileSkeleton(),
          ),
        ),
      ];
    }
    if (state.status == LoadStatus.failure) {
      return [
        SliverToBoxAdapter(
          child: _Message(
            icon: AppIcons.info,
            title: state.errorMessage ?? l10n.genericError,
            action: l10n.retry,
            onAction: () => unawaited(context.read<ChatsCubit>().load()),
          ),
        ),
      ];
    }
    if (state.conversations.isEmpty) {
      final (title, body) = switch (state.filter) {
        _ when state.query.trim().isNotEmpty => (l10n.noChatResults, null),
        ChatsFilter.all => (l10n.noChats, l10n.noChatsBody),
        ChatsFilter.unread => (l10n.noUnreadChats, null),
        ChatsFilter.archived => (l10n.noArchivedChats, null),
      };
      return [
        SliverToBoxAdapter(
          child: _Message(icon: AppIcons.chat, title: title, body: body),
        ),
      ];
    }
    return [
      SliverPadding(
        padding: padding,
        sliver: SliverList.separated(
          itemCount: state.conversations.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final conversation = state.conversations[index];
            return EtmamFadeUpIn(
              key: ValueKey(conversation.id),
              delay: Duration(milliseconds: 40 * index.clamp(0, 6)),
              child: ChatTile(
                conversation: conversation,
                onTap: () => unawaited(_open(context, conversation.user, listing: conversation.listing)),
              ),
            );
          },
        ),
      ),
    ];
  }
}

/// الحالة الفاضية أو الخطأ: دائرة لافندر بأيقونة، عنوان، وسطر أو زر.
class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.title, this.body, this.action, this.onAction});

  final String icon;
  final String title;
  final String? body;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 40, 32, 0),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.lavender, shape: BoxShape.circle),
            child: AppIcon(icon, size: 30, color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.title.copyWith(color: AppColors.ink),
          ),
          if (body != null) ...[
            const SizedBox(height: 6),
            Text(body!, textAlign: TextAlign.center, style: ChatText.muted),
          ],
          if (action != null) ...[const SizedBox(height: 8), TextButton(onPressed: onAction, child: Text(action!))],
        ],
      ),
    );
  }
}
