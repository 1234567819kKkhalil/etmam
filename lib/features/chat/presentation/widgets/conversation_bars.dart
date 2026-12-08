import 'dart:async';
import 'dart:ui';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/presentation/chat_ui.dart';
import 'package:etmam/features/chat/presentation/cubit/conversation_cubit.dart';
import 'package:etmam/features/chat/presentation/widgets/chat_common.dart';
import 'package:flutter/material.dart';

/// الشريط الأبيض الضبابي فوق المحادثة (أبيض 94% وظل خفيف).
class _FrostedBar extends StatelessWidget {
  const _FrostedBar({required this.child, this.radius = 0});

  final Widget child;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final shape = BorderRadius.vertical(bottom: Radius.circular(radius));
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: shape,
        boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 16, offset: Offset(0, 4))],
      ),
      child: ClipRRect(
        borderRadius: shape,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: ColoredBox(color: AppColors.white.withValues(alpha: 0.94), child: child),
        ),
      ),
    );
  }
}

/// CH03 · رجوع، الصورة 44، الاسم مع شارة التوثيق 16، آخر ظهور، الاتصال والمزيد.
class ConversationTopBar extends StatelessWidget {
  const ConversationTopBar({
    required this.user,
    required this.typing,
    required this.onProfile,
    required this.onCall,
    required this.onMore,
    super.key,
  });

  final ChatUser? user;
  final bool typing;
  final VoidCallback onProfile;
  final VoidCallback? onCall;
  final VoidCallback? onMore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final user = this.user;
    final presence = user == null ? null : ChatLabels.presence(l10n, user);
    return _FrostedBar(
      child: Padding(
        // فيجما: 50 من فوق (الستاتس بار 44 + 6)
        padding: EdgeInsets.fromLTRB(16, MediaQuery.paddingOf(context).top + 6, 16, 12),
        child: Row(
          children: [
            ChatCircleButton(
              icon: AppIcons.arrowBack,
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onTap: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Semantics(
                button: true,
                child: GestureDetector(
                  onTap: user == null ? null : onProfile,
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    children: [
                      ChatAvatar(
                        url: user?.avatarUrl,
                        size: 44,
                        online: user?.online ?? false,
                        dotSize: 11.5,
                        dotColor: AppColors.verifiedBadge,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    user?.name ?? '',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.title.copyWith(color: AppColors.ink),
                                  ),
                                ),
                                if (user?.verified ?? false) ...[
                                  const SizedBox(width: 4),
                                  Container(
                                    width: 16,
                                    height: 16,
                                    alignment: Alignment.center,
                                    decoration: const BoxDecoration(
                                      color: AppColors.verifiedBadge,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const AppIcon(AppIcons.check, size: 10, color: AppColors.white),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 2),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 200),
                              child: typing
                                  ? Row(
                                      key: const ValueKey('typing'),
                                      children: [
                                        Text(
                                          l10n.typingNow,
                                          style: AppTextStyles.caption.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.verifiedBadge,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        const TypingDots(size: 3.5),
                                      ],
                                    )
                                  : Text(
                                      presence ?? '',
                                      key: ValueKey(presence),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.caption.copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: (user?.online ?? false) ? AppColors.verifiedBadge : AppColors.textMuted,
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ChatCircleButton(icon: AppIcons.phone, tooltip: l10n.callUser, onTap: onCall, iconSize: 18),
            const SizedBox(width: 8),
            ChatCircleButton(icon: AppIcons.more, tooltip: l10n.more, onTap: onMore),
          ],
        ),
      ),
    );
  }
}

/// CH05 · شريط البحث: حقل #F6F4FA بحدود بنفسجية 1.5 وزوايا 14، و«إلغاء».
class ConversationSearchBar extends StatelessWidget {
  const ConversationSearchBar({required this.onChanged, required this.onCancel, super.key});

  final ValueChanged<String> onChanged;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
    );
    return _FrostedBar(
      radius: 24,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, MediaQuery.paddingOf(context).top + 10, 16, 14),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                autofocus: true,
                onChanged: onChanged,
                textInputAction: TextInputAction.search,
                cursorColor: AppColors.primary,
                style: AppTextStyles.bodyMd.copyWith(color: AppColors.ink),
                decoration: InputDecoration(
                  isDense: true,
                  filled: true,
                  fillColor: AppColors.surfaceSoft,
                  hintText: l10n.menuSearch,
                  hintStyle: AppTextStyles.bodyMd.copyWith(color: AppColors.textMuted),
                  contentPadding: const EdgeInsets.symmetric(vertical: 13),
                  prefixIcon: const Padding(
                    padding: EdgeInsetsDirectional.only(start: 14, end: 8),
                    child: AppIcon(AppIcons.search, size: 18, color: AppColors.primary),
                  ),
                  prefixIconConstraints: const BoxConstraints(),
                  border: border,
                  enabledBorder: border,
                  focusedBorder: border,
                ),
              ),
            ),
            const SizedBox(width: 12),
            TextButton(
              onPressed: onCancel,
              style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 4), minimumSize: Size.zero),
              child: Text(
                l10n.cancel,
                style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// CH05 · تحت: «نتيجة 1 من 2» ودايرتين لافندر 40 للتنقّل بين النتائج.
class SearchResultsBar extends StatelessWidget {
  const SearchResultsBar({required this.search, required this.onOlder, required this.onNewer, super.key});

  final ChatSearch search;
  final VoidCallback onOlder;
  final VoidCallback onNewer;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final total = search.matches.length;
    final label = search.query.trim().isEmpty
        ? ''
        : total == 0
        ? l10n.noSearchResults
        : l10n.searchResultOf(search.index + 1, total);
    return Container(
      padding: EdgeInsets.fromLTRB(20, 12, 20, MediaQuery.paddingOf(context).bottom + 14),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [BoxShadow(color: AppColors.cardShadow, blurRadius: 18, offset: Offset(0, -4))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
            ),
          ),
          ChatCircleButton(
            icon: AppIcons.chevronUp,
            tooltip: l10n.earlier,
            color: AppColors.lavender,
            iconColor: AppColors.primary,
            onTap: search.index < total - 1 ? onOlder : null,
          ),
          const SizedBox(width: 8),
          ChatCircleButton(
            icon: AppIcons.chevronDown,
            tooltip: l10n.today,
            color: AppColors.lavender,
            iconColor: AppColors.primary,
            onTap: search.index > 0 ? onNewer : null,
          ),
        ],
      ),
    );
  }
}

/// مربع الكتابة: أبيض 96% بزوايا 24 من فوق. بالترتيب: إرفاق 48، الحقل (مع الكاميرا)، وإرسال/مايك 48 متدرّج.
class ChatComposer extends StatefulWidget {
  const ChatComposer({
    required this.onSend,
    required this.onAttach,
    required this.onCamera,
    required this.onVoice,
    super.key,
    this.enabled = true,
    this.header,
  });

  /// بيرجع true إذا انبعتت (عشان نفضّي الحقل).
  final Future<bool> Function(String text) onSend;
  final VoidCallback onAttach;
  final VoidCallback onCamera;
  final VoidCallback onVoice;
  final bool enabled;

  /// فوق سطر الإدخال جوا نفس المربع (الردود السريعة، CHD01)، والمسافة بينهم 10.
  final Widget? header;

  @override
  State<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends State<ChatComposer> {
  final TextEditingController _controller = TextEditingController();

  bool get _hasText => _controller.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _controller.text;
    if (text.trim().isEmpty) return;
    // بنفضّي الحقل فوراً (الرسالة بتطلع «بيتبعت»)، وإذا فشلت بتضل بالمحادثة مع «اضغط لتعيد الإرسال»
    _controller.clear();
    await widget.onSend(text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: EdgeInsets.fromLTRB(12, 12, 12, MediaQuery.paddingOf(context).bottom + 14),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.96),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: const [BoxShadow(color: AppColors.composerShadow, blurRadius: 20, offset: Offset(0, -6))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.header case final header?) ...[header, const SizedBox(height: 10)],
          _inputRow(l10n),
        ],
      ),
    );
  }

  Widget _inputRow(AppLocalizations l10n) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ChatCircleButton(
          icon: AppIcons.plus,
          tooltip: l10n.attachPhoto,
          size: 48,
          iconSize: 22,
          onTap: widget.enabled ? widget.onAttach : null,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(24)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    enabled: widget.enabled,
                    minLines: 1,
                    maxLines: 5,
                    textInputAction: TextInputAction.newline,
                    keyboardType: TextInputType.multiline,
                    cursorColor: AppColors.primary,
                    style: AppTextStyles.bodyMd.copyWith(color: AppColors.ink, height: 20 / 14),
                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      hintText: l10n.messageHint,
                      hintStyle: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w500, color: AppColors.textMuted),
                      contentPadding: const EdgeInsetsDirectional.fromSTEB(14, 14, 8, 14),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: widget.enabled ? widget.onCamera : null,
                  tooltip: l10n.photoMessage,
                  icon: const AppIcon(AppIcons.camera, size: 20, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        _SendButton(
          sending: _hasText,
          tooltip: _hasText ? l10n.sendMessage : l10n.voiceMessage,
          onTap: !widget.enabled
              ? null
              : _hasText
              ? () => unawaited(_send())
              : widget.onVoice,
        ),
      ],
    );
  }
}

class _SendButton extends StatelessWidget {
  const _SendButton({required this.sending, required this.tooltip, required this.onTap});

  final bool sending;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: AppColors.bubbleGradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 4)),
            ],
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: child),
            child: AppIcon(
              sending ? AppIcons.send : AppIcons.mic,
              key: ValueKey(sending),
              size: 22,
              color: AppColors.white,
            ),
          ),
        ),
      ),
    );
  }
}
