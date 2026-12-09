import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/presentation/chat_ui.dart';
import 'package:etmam/features/chat/presentation/widgets/chat_common.dart';
import 'package:flutter/material.dart';

/// CH01 · الهيدر البنفسجي (292 مع الستاتس بار، زوايا 36 من تحت):
/// العنوان وعدد الرسائل الجديدة، زر محادثة جديدة، البحث، و«متصلين الآن».
class ChatsHeader extends StatelessWidget {
  const ChatsHeader({
    required this.unread,
    required this.online,
    required this.onSearch,
    required this.onNewChat,
    required this.onOpenUser,
    super.key,
  });

  final int unread;
  final List<ChatUser> online;
  final ValueChanged<String> onSearch;
  final VoidCallback onNewChat;
  final ValueChanged<ChatUser> onOpenUser;

  static const LinearGradient _gradient = LinearGradient(
    begin: Alignment(-0.37, -1),
    end: Alignment(0.37, 1),
    colors: [AppColors.primaryGradientStart, AppColors.primary],
    stops: [0.14, 0.86],
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final top = MediaQuery.paddingOf(context).top;
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(36)),
      child: DecoratedBox(
        decoration: const BoxDecoration(gradient: _gradient),
        child: Stack(
          children: [
            _circle(left: 250, top: -70, size: 200, alpha: 0.10),
            _circle(left: -60, top: 150 + top, size: 140, alpha: 0.07),
            Padding(
              // فيجما: المحتوى بيبدأ 16 تحت الستاتس بار
              padding: EdgeInsets.only(top: top + 16, bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.messages,
                                style: AppTextStyles.h1.copyWith(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w800,
                                  height: 1.2,
                                  color: AppColors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                l10n.newMessagesCount(unread),
                                style: AppTextStyles.bodySm.copyWith(color: AppColors.white.withValues(alpha: 0.75)),
                              ),
                            ],
                          ),
                        ),
                        ChatCircleButton(
                          icon: AppIcons.plus,
                          tooltip: l10n.startChatHint,
                          onTap: onNewChat,
                          size: 44,
                          iconSize: 22,
                          color: AppColors.white.withValues(alpha: 0.16),
                          iconColor: AppColors.white,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: _SearchField(hint: l10n.chatSearchHint, onChanged: onSearch),
                  ),
                  if (online.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        l10n.onlineNow,
                        style: AppTextStyles.labelMd.copyWith(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white.withValues(alpha: 0.85),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 76,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: online.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 14),
                        itemBuilder: (context, index) => _OnlineUser(
                          user: online[index],
                          onTap: () => onOpenUser(online[index]),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circle({required double left, required double top, required double size, required double alpha}) {
    return Positioned(
      left: left,
      top: top,
      child: IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.white.withValues(alpha: alpha)),
        ),
      ),
    );
  }
}

/// البحث الشفاف: أبيض 16% وحدود 25% وزوايا 18.
class _SearchField extends StatelessWidget {
  const _SearchField({required this.hint, required this.onChanged});

  final String hint;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(color: AppColors.white.withValues(alpha: 0.25)),
    );
    return TextField(
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      cursorColor: AppColors.white,
      style: AppTextStyles.bodyMd.copyWith(color: AppColors.white),
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: AppColors.white.withValues(alpha: 0.16),
        hintText: hint,
        hintStyle: AppTextStyles.bodyMd.copyWith(color: AppColors.white.withValues(alpha: 0.7)),
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        prefixIcon: Padding(
          padding: const EdgeInsetsDirectional.only(start: 16, end: 10),
          child: AppIcon(AppIcons.search, size: 20, color: AppColors.white.withValues(alpha: 0.85)),
        ),
        prefixIconConstraints: const BoxConstraints(),
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(borderSide: BorderSide(color: AppColors.white.withValues(alpha: 0.5))),
      ),
    );
  }
}

/// صورة 54 مع النقطة الخضرا والاسم الأول تحتها (11).
class _OnlineUser extends StatelessWidget {
  const _OnlineUser({required this.user, required this.onTap});

  final ChatUser user;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: user.name,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          width: 58,
          child: Column(
            children: [
              ChatAvatar(url: user.avatarUrl, size: 54, online: true),
              const SizedBox(height: 6),
              Text(
                user.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: AppTextStyles.tinyMedium.copyWith(color: AppColors.white, height: 1.2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// تابات القائمة: أبيض بزوايا 16 وحشوة 4، والمختار بالتدرّج. «غير مقروءة» معها عدّاد برتقالي 18.
class ChatsTabs extends StatelessWidget {
  const ChatsTabs({required this.selected, required this.unread, required this.onSelect, super.key});

  final ChatsFilter selected;
  final int unread;
  final ValueChanged<ChatsFilter> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 18, offset: Offset(0, 6))],
      ),
      child: Row(
        children: [
          for (final filter in ChatsFilter.values)
            Expanded(
              child: _Tab(
                label: filter.label(l10n),
                badge: filter == ChatsFilter.unread ? unread : 0,
                selected: filter == selected,
                onTap: () => onSelect(filter),
              ),
            ),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({required this.label, required this.badge, required this.selected, required this.onTap});

  final String label;
  final int badge;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          height: 40,
          decoration: BoxDecoration(
            gradient: selected ? AppColors.primaryGradient : null,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelMd.copyWith(
                    fontWeight: FontWeight.w700,
                    color: selected ? AppColors.white : AppColors.chipText,
                  ),
                ),
              ),
              if (badge > 0) ...[
                const SizedBox(width: 6),
                Container(
                  constraints: const BoxConstraints(minWidth: 18),
                  height: 18,
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(9)),
                  child: Text(
                    badge > 99 ? '99+' : '$badge',
                    style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w700, color: AppColors.white, height: 1),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
