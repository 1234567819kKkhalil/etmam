import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/presentation/chat_ui.dart';
import 'package:etmam/features/chat/presentation/widgets/chat_common.dart';
import 'package:flutter/material.dart';

/// CH03 / CHD01 · فقاعة الرسالة حسب نوعها.
/// الصادرة بالتدرّج البنفسجي بالبداية، والواردة بيضا بالنهاية، والزاوية تحت جهة المرسل 6.
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    required this.message,
    required this.onOpenListing,
    super.key,
    this.highlight = '',
    this.focused = false,
    this.onRetry,
    this.onVoice,
  });

  final ChatMessage message;
  final ValueChanged<ChatListingRef> onOpenListing;

  /// كلمة البحث (بتتلوّن جوا النص، CH05).
  final String highlight;

  /// النتيجة الحالية بالبحث (إطار برتقالي).
  final bool focused;
  final VoidCallback? onRetry;
  final VoidCallback? onVoice;

  static const double maxWidth = 250;

  @override
  Widget build(BuildContext context) {
    final mine = message.isMine;
    final failed = message.status == MessageStatus.failed;
    final bubble = switch (message.kind) {
      MessageKind.listingCard when message.listing != null => _ListingCardBubble(
        message: message,
        onOpen: () => onOpenListing(message.listing!),
      ),
      MessageKind.voice => _VoiceBubble(message: message, onPlay: onVoice),
      MessageKind.image => _ImageBubble(message: message),
      _ => _TextBubble(message: message, highlight: highlight, onOpenListing: onOpenListing),
    };
    return Align(
      alignment: mine ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
      child: Column(
        crossAxisAlignment: mine ? CrossAxisAlignment.start : CrossAxisAlignment.end,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            decoration: BoxDecoration(
              borderRadius: _radius(mine),
              border: Border.all(color: focused ? AppColors.secondary : AppColors.white.withValues(alpha: 0), width: 2),
            ),
            child: failed ? Opacity(opacity: 0.6, child: bubble) : bubble,
          ),
          if (failed)
            Semantics(
              button: true,
              child: GestureDetector(
                onTap: onRetry,
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    context.l10n.messageFailed,
                    style: AppTextStyles.tinyMedium.copyWith(color: AppColors.expired),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// زوايا 20 والزاوية تحت جهة المرسل 6.
  static BorderRadiusDirectional _radius(bool mine) => BorderRadiusDirectional.only(
    topStart: const Radius.circular(20),
    topEnd: const Radius.circular(20),
    bottomStart: Radius.circular(mine ? 6 : 20),
    bottomEnd: Radius.circular(mine ? 20 : 6),
  );

  /// فيجما: الصادرة تدرّج أفقي (#7833C7 ← #4B0F8C)، والواردة بيضا بظل خفيف (0 3 10، 6%).
  static const LinearGradient _mineGradient = LinearGradient(
    colors: [AppColors.primaryGradientStart, AppColors.primary],
  );

  static BoxDecoration decoration({required bool mine}) => BoxDecoration(
    gradient: mine ? _mineGradient : null,
    color: mine ? null : AppColors.white,
    borderRadius: _radius(mine),
    boxShadow: mine ? null : const [BoxShadow(color: AppColors.softShadow, blurRadius: 10, offset: Offset(0, 3))],
  );
}

/// الوقت (10.5) ومع الصادرة علامة الإرسال/القراءة 15.
class _TimeRow extends StatelessWidget {
  const _TimeRow({required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final mine = message.isMine;
    final color = mine ? AppColors.onBrandMuted : AppColors.textMuted;
    final icon = switch (message.status) {
      MessageStatus.sending => AppIcons.clock,
      MessageStatus.read => AppIcons.checkDouble,
      MessageStatus.failed => AppIcons.info,
      MessageStatus.sent => AppIcons.check,
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(ArabicDate.time(message.sentAt), style: ChatText.meta.copyWith(color: color)),
        if (mine) ...[
          const SizedBox(width: 4),
          AppIcon(icon, size: message.status == MessageStatus.sending ? 12 : 15, color: color),
        ],
      ],
    );
  }
}

/// نص عادي (14/22، عرض لحد 250)، ومع إعلان مشارك (كرت لافندر 14) فوقه.
class _TextBubble extends StatelessWidget {
  const _TextBubble({required this.message, required this.highlight, required this.onOpenListing});

  final ChatMessage message;
  final String highlight;
  final ValueChanged<ChatListingRef> onOpenListing;

  @override
  Widget build(BuildContext context) {
    final mine = message.isMine;
    final listing = message.listing;
    final style = ChatText.body.copyWith(color: mine ? AppColors.white : AppColors.ink);
    return Container(
      constraints: const BoxConstraints(maxWidth: MessageBubble.maxWidth + 28),
      // ترحيب الإعلان (CHD01) حشوته 12، والعادي 10
      padding: EdgeInsets.fromLTRB(
        14,
        listing != null ? 8 : (message.autoWelcome ? 12 : 10),
        14,
        message.autoWelcome ? 12 : 8,
      ),
      decoration: MessageBubble.decoration(mine: mine),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (listing != null) ...[
            _SharedListing(listing: listing, onTap: () => onOpenListing(listing)),
            if (message.text.isNotEmpty) const SizedBox(height: 8),
          ],
          if (message.text.isNotEmpty) Text.rich(_highlighted(message.text, highlight, style, mine), style: style),
          const SizedBox(height: 4),
          if (message.autoWelcome)
            Text(context.l10n.autoWelcomeAt(ArabicDate.time(message.sentAt)), style: ChatText.meta)
          else
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: _TimeRow(message: message),
            ),
        ],
      ),
    );
  }

  /// بيلوّن كلمة البحث جوا النص.
  static TextSpan _highlighted(String text, String term, TextStyle style, bool mine) {
    final query = term.trim();
    if (query.isEmpty || !text.contains(query)) return TextSpan(text: text);
    final spans = <TextSpan>[];
    var start = 0;
    while (true) {
      final index = text.indexOf(query, start);
      if (index < 0) break;
      if (index > start) spans.add(TextSpan(text: text.substring(start, index)));
      spans.add(
        TextSpan(
          text: query,
          style: style.copyWith(
            fontWeight: FontWeight.w700,
            backgroundColor: mine ? AppColors.secondary.withValues(alpha: 0.45) : AppColors.secondarySoft,
          ),
        ),
      );
      start = index + query.length;
    }
    if (start < text.length) spans.add(TextSpan(text: text.substring(start)));
    return TextSpan(children: spans);
  }
}

/// إعلان انبعت بالمحادثة: لافندر بزوايا 14، صورة 58، العنوان والسعر و«عرض الإعلان ←».
class _SharedListing extends StatelessWidget {
  const _SharedListing({required this.listing, required this.onTap});

  final ChatListingRef listing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.lavender,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox.square(dimension: 58, child: EtmamImage(listing.imageUrl)),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      listing.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      ChatLabels.listingPriceLine(listing),
                      maxLines: 1,
                      style: AppTextStyles.captionMedium.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.l10n.viewListingArrow,
                      style: AppTextStyles.tinyMedium.copyWith(fontSize: 11.5, color: AppColors.primaryVivid),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// CHD01 · أول رسالة عن إعلان: كرت بنفسجي 260 (حشوة 8 ومسافة 8)، صورة 244×130 عليها «مطاعم · #5732»،
/// العنوان 14، المكان 11.5، السعر 18 ExtraBold وجنبه اسم العملة، «عرض الإعلان»، والرسالة 13.5.
class _ListingCardBubble extends StatelessWidget {
  const _ListingCardBubble({required this.message, required this.onOpen});

  final ChatMessage message;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final listing = message.listing!;
    final price = listing.price;
    final muted = AppTextStyles.tinyMedium.copyWith(fontSize: 11.5, color: AppColors.onBrandMuted, height: 1.2);
    return Container(
      width: 260,
      padding: const EdgeInsets.all(8),
      decoration: MessageBubble.decoration(mine: true),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(
              height: 130,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  EtmamImage(listing.imageUrl),
                  PositionedDirectional(
                    top: 8,
                    start: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(999)),
                      child: Text(
                        [if (listing.categoryLabel.isNotEmpty) listing.categoryLabel, '#${listing.number}'].join(' · '),
                        style: AppTextStyles.tiny.copyWith(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  listing.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.title.copyWith(fontSize: 14, color: AppColors.white, height: 1.2),
                ),
                if (listing.location.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(listing.location, maxLines: 1, overflow: TextOverflow.ellipsis, style: muted),
                ],
                if (price != null) ...[
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Text(
                        CurrencyFormatter.digits(price, listing.country),
                        style: AppTextStyles.h3.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.white,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(listing.country.currencyNameAr, style: muted),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 8),
          Material(
            color: AppColors.white.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              onTap: onOpen,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 9),
                child: Center(
                  child: Text(
                    context.l10n.viewListingAction,
                    style: AppTextStyles.labelMd.copyWith(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                      height: 1.2,
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (message.text.isNotEmpty) ...[
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text(
                message.text,
                style: AppTextStyles.bodySm.copyWith(fontSize: 13.5, color: AppColors.white, height: 1.2),
              ),
            ),
          ],
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 6),
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: _TimeRow(message: message),
            ),
          ),
        ],
      ),
    );
  }
}

/// رسالة صوتية: دائرة تشغيل 34، أعمدة موجة بعرض 3، والمدة (11.5 بولد).
class _VoiceBubble extends StatelessWidget {
  const _VoiceBubble({required this.message, this.onPlay});

  final ChatMessage message;
  final VoidCallback? onPlay;

  /// ارتفاعات الموجة (ثابتة لكل رسالة حسب رقمها عشان ما تتغيّر مع كل build).
  List<double> get _bars {
    final seed = message.id.codeUnits.fold(7, (sum, unit) => (sum * 31 + unit) & 0xFFFF);
    return [for (var i = 0; i < 24; i++) (6 + ((seed >> (i % 12)) + i * 7) % 16).toDouble()];
  }

  @override
  Widget build(BuildContext context) {
    final mine = message.isMine;
    final bars = _bars;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 14, 8),
      decoration: MessageBubble.decoration(mine: mine),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Semantics(
                button: true,
                label: context.l10n.voiceMessage,
                child: GestureDetector(
                  onTap: onPlay,
                  child: Container(
                    width: 34,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: mine ? AppColors.white : AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: AppIcon(AppIcons.play, size: 14, color: mine ? AppColors.primary : AppColors.white),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              for (var i = 0; i < bars.length; i++) ...[
                if (i > 0) const SizedBox(width: 2),
                Container(
                  width: 3,
                  height: bars[i],
                  decoration: BoxDecoration(
                    color: mine ? AppColors.white.withValues(alpha: 0.85) : AppColors.voiceWave,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
              const SizedBox(width: 10),
              Text(
                ChatLabels.duration(message.voiceSeconds ?? 0),
                style: AppTextStyles.captionMedium.copyWith(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: mine ? AppColors.white : AppColors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          _TimeRow(message: message),
        ],
      ),
    );
  }
}

/// صورة مرسلة (220×160 بزوايا الفقاعة) والوقت فوقها.
class _ImageBubble extends StatelessWidget {
  const _ImageBubble({required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final mine = message.isMine;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: MessageBubble.decoration(mine: mine),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: 220,
          height: 160,
          child: Stack(
            fit: StackFit.expand,
            children: [
              EtmamImage(message.imageUrl, placeholderIcon: AppIcons.image),
              PositionedDirectional(
                end: 8,
                bottom: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.shade.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: _TimeRow(message: message),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// فقاعة «يكتب الآن» البيضا (61×31).
class TypingBubble extends StatelessWidget {
  const TypingBubble({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Container(
        width: 61,
        height: 31,
        alignment: Alignment.center,
        decoration: MessageBubble.decoration(mine: false),
        child: const TypingDots(color: AppColors.textMuted, size: 6),
      ),
    );
  }
}

/// شيب اليوم بين الرسائل: أبيض 90% (12×5) ونص 11.5 بولد رمادي.
class ChatSystemChip extends StatelessWidget {
  const ChatSystemChip({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(999),
          boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))],
        ),
        child: Text(
          label,
          style: AppTextStyles.tinyMedium.copyWith(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}
