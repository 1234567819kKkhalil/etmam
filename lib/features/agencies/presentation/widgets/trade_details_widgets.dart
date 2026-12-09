import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/country_flag_badge.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_widgets.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// هيكل صفحات التفاصيل (VD-D01 / VD-DD01 / VD-PD01 / SI02):
/// المعرض، والكروت طالعة فوق آخره، وشريط التواصل تحت.
class TradeDetailsScaffold extends StatelessWidget {
  const TradeDetailsScaffold({
    required this.images,
    required this.status,
    required this.onRetry,
    required this.cards,
    super.key,
    this.errorMessage,
    this.bottomBar,
    this.galleryHeight = 320,
    this.overlap = 28,
    this.saved = false,
    this.onSave,
    this.showDots = true,
  });

  final List<String> images;
  final LoadStatus status;
  final String? errorMessage;
  final Future<void> Function() onRetry;

  /// null = لسا ما وصلت.
  final List<Widget>? cards;
  final Widget? bottomBar;

  /// 320 بالوكالات، 300 بالمصانع.
  final double galleryHeight;

  /// كم بتطلع الكروت فوق الصورة.
  final double overlap;
  final bool saved;

  /// null = بدون قلب (المصانع).
  final VoidCallback? onSave;
  final bool showDots;

  @override
  Widget build(BuildContext context) {
    final cards = this.cards;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.surfaceSoft,
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: TradeGallery(
                images: images,
                height: galleryHeight,
                saved: saved,
                onSave: onSave,
                showDots: showDots,
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 40),
              sliver: SliverToBoxAdapter(
                child: Transform.translate(
                  offset: Offset(0, -overlap),
                  child: switch ((cards, status)) {
                    (final List<Widget> list, _) => _CardList(cards: list),
                    (null, LoadStatus.failure) => Padding(
                      padding: EdgeInsets.only(top: overlap),
                      child: TradeMessage(
                        icon: AppIcons.info,
                        title: errorMessage ?? context.l10n.genericError,
                        action: context.l10n.retry,
                        onAction: onRetry,
                      ),
                    ),
                    (null, _) => const _CardsSkeleton(),
                  },
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: bottomBar,
      ),
    );
  }
}

class _CardList extends StatelessWidget {
  const _CardList({required this.cards});

  final List<Widget> cards;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, card) in cards.indexed) ...[
          if (index > 0) const SizedBox(height: 14),
          EtmamFadeUpIn(
            delay: Duration(milliseconds: 60 * (index < 4 ? index : 4)),
            offset: 18,
            child: card,
          ),
        ],
      ],
    );
  }
}

class _CardsSkeleton extends StatelessWidget {
  const _CardsSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EtmamSkeleton(height: 120, radius: 22),
        SizedBox(height: 14),
        EtmamSkeleton(height: 110, radius: 20),
        SizedBox(height: 14),
        EtmamSkeleton(height: 140, radius: 22),
        SizedBox(height: 14),
        EtmamSkeleton(height: 320, radius: 22),
      ],
    );
  }
}

/// معرض الصور: نقاط ورقم الصورة («1 / 4»)، رجوع وقلب الحفظ.
class TradeGallery extends StatefulWidget {
  const TradeGallery({
    required this.images,
    required this.height,
    super.key,
    this.saved = false,
    this.onSave,
    this.showDots = true,
  });

  final List<String> images;
  final double height;
  final bool saved;
  final VoidCallback? onSave;

  /// المصانع: بدون نقاط، والعدّاد مع أيقونة الكاميرا.
  final bool showDots;

  @override
  State<TradeGallery> createState() => _TradeGalleryState();
}

class _TradeGalleryState extends State<TradeGallery> {
  final _pages = PageController();
  int _index = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.images;
    final count = images.isEmpty ? 1 : images.length;
    final top = MediaQuery.paddingOf(context).top;
    final onSave = widget.onSave;

    return SizedBox(
      height: widget.height + top - 44,
      child: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            controller: _pages,
            itemCount: count,
            onPageChanged: (index) => setState(() => _index = index),
            itemBuilder: (context, index) => EtmamImage(images.isEmpty ? null : images[index]),
          ),
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0, 0.3, 0.7, 1],
                  colors: [
                    AppColors.ink.withValues(alpha: 0.35),
                    AppColors.ink.withValues(alpha: 0),
                    AppColors.ink.withValues(alpha: 0),
                    AppColors.ink.withValues(alpha: 0.3),
                  ],
                ),
              ),
            ),
          ),
          PositionedDirectional(
            top: top + 8,
            start: 16,
            end: 16,
            child: Row(
              children: [
                const TradeCircleButton(alpha: 0.22),
                const Spacer(),
                if (onSave != null)
                  TradeCircleButton(
                    icon: widget.saved ? AppIcons.likeFilled : AppIcons.heart,
                    tooltip: context.l10n.favorite,
                    alpha: 0.22,
                    onTap: () {
                      unawaited(HapticFeedback.lightImpact());
                      onSave();
                    },
                  ),
              ],
            ),
          ),
          if (widget.showDots && count > 1)
            Positioned(
              left: 0,
              right: 0,
              bottom: 44,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < count; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: i == _index ? 18 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: i == _index ? 1 : 0.55),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                ],
              ),
            ),
          PositionedDirectional(
            end: 16,
            bottom: 40,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.ink.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!widget.showDots) ...[
                    const AppIcon(AppIcons.camera, size: 13, color: AppColors.white),
                    const SizedBox(width: 5),
                  ],
                  Text(
                    '${_index + 1} / $count',
                    textDirection: TextDirection.ltr,
                    style: TradeStyle.bold(11, color: AppColors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// الكرت الأبيض بالتفاصيل (r22، ظل خفيف) مع عنوان بشريطة بنفسجية.
class TradeDetailsCard extends StatelessWidget {
  const TradeDetailsCard({
    required this.child,
    super.key,
    this.title,
    this.titleNote,
    this.gap = 10,
    this.headPadding = 0,
    this.padding = const EdgeInsets.all(16),
  });

  final String? title;

  /// جنب العنوان بخط رمادي صغير («من المعلن»).
  final String? titleNote;
  final Widget child;
  final double gap;
  final double headPadding;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    final note = titleNote;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: TradeStyle.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) ...[
            Padding(
              padding: EdgeInsets.only(bottom: headPadding),
              child: TradeCardTitle(title, note: note),
            ),
            SizedBox(height: gap),
          ],
          child,
        ],
      ),
    );
  }
}

/// الشريطة البنفسجية (3×16) والعنوان.
class TradeCardTitle extends StatelessWidget {
  const TradeCardTitle(this.title, {super.key, this.note});

  final String title;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final note = this.note;
    return Row(
      children: [
        Container(
          width: 3,
          height: 16,
          decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(2)),
        ),
        const SizedBox(width: 8),
        Flexible(child: Text(title, style: TradeStyle.bold(14.5))),
        if (note != null) ...[const SizedBox(width: 6), Text(note, style: TradeStyle.medium(11))],
      ],
    );
  }
}

/// شارة صغيرة بكرت العنوان (r10، 11 بولد).
class TradeBadge extends StatelessWidget {
  const TradeBadge({required this.label, required this.color, super.key, this.background, this.icon, this.flag});

  /// «حصرية» البرتقالي.
  const TradeBadge.orange({required this.label, super.key, this.icon = AppIcons.starFilled, this.flag})
    : color = AppColors.secondary,
      background = null;

  /// «غير حصرية» / «موزّع جملة» / «جملة».
  const TradeBadge.primary({required this.label, super.key, this.icon = AppIcons.starFilled, this.flag})
    : color = AppColors.primary,
      background = null;

  /// القسم: بنفسجي فاتح.
  const TradeBadge.lavender({required this.label, super.key, this.icon, this.flag})
    : color = AppColors.primary,
      background = AppColors.lavender;

  final String label;
  final Color color;

  /// null = [color] بشفافية 12%.
  final Color? background;
  final String? icon;
  final Country? flag;

  @override
  Widget build(BuildContext context) {
    final icon = this.icon;
    final flag = this.flag;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: flag == null ? 10 : 9, vertical: 4),
      decoration: BoxDecoration(
        color: background ?? color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (flag != null) ...[
            CountryFlagBadge(country: flag, size: 13),
            const SizedBox(width: 4),
          ] else if (icon != null) ...[
            AppIcon(icon, size: 12, color: color),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TradeStyle.bold(11, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

/// كرت العنوان: الشارات، الاسم، والسطر تحته؛ و[footer] (السعر بالمنتجات).
class TradeTitleCard extends StatelessWidget {
  const TradeTitleCard({required this.badges, required this.title, super.key, this.subtitle, this.footer});

  final List<Widget> badges;
  final String title;
  final Widget? subtitle;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return TradeDetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(spacing: 6, runSpacing: 6, children: badges),
          const SizedBox(height: 8),
          Text(title, style: TradeStyle.bold(18).copyWith(height: 1.35)),
          if (subtitle case final subtitle?) ...[const SizedBox(height: 8), subtitle],
          if (footer case final footer?) ...[const SizedBox(height: 8), footer],
        ],
      ),
    );
  }
}

/// سطر رمادي تحت الاسم («مؤسسة رواسي للتجارة»).
class TradeSubtitle extends StatelessWidget {
  const TradeSubtitle(this.text, {super.key, this.verified = false});

  final String text;
  final bool verified;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (verified) ...[const TradeVerifiedDot(size: 16), const SizedBox(width: 6)],
        Expanded(child: Text(text, style: TradeStyle.medium(verified ? 12.5 : 13))),
      ],
    );
  }
}

/// «سعر الجملة» و«أقل طلب» (VD-PD01).
class TradePriceBlock extends StatelessWidget {
  const TradePriceBlock({required this.price, required this.unit, required this.minOrder, super.key});

  final String price;
  final String unit;
  final String minOrder;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: AppColors.priceSurface, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.tradeWholesalePrice, style: TradeStyle.medium(11)),
                const SizedBox(height: 4),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: price),
                      TextSpan(text: ' / $unit', style: TradeStyle.medium(11.5)),
                    ],
                  ),
                  style: TradeStyle.bold(17, color: AppColors.secondary),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(l10n.tradeMinOrder, style: TradeStyle.medium(11)),
              const SizedBox(height: 4),
              Text(minOrder, style: TradeStyle.bold(13.5, color: AppColors.primary)),
            ],
          ),
        ],
      ),
    );
  }
}

/// كرت «المعلن»: الصورة، الاسم والتوثيق، «بروفايل البائع» وزر الشات.
class TradeSellerCard extends StatelessWidget {
  const TradeSellerCard({required this.seller, required this.onChat, required this.onProfile, super.key});

  final ProjectSeller seller;
  final VoidCallback onChat;
  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final since = seller.memberSince?.toString();
    final status =
        seller.tagline ??
        switch ((seller.verified, since)) {
          (true, final String year) => l10n.verifiedMemberSince(year),
          (false, final String year) => l10n.memberSince(year),
          _ => null,
        };
    final avatar = seller.avatarUrl;
    final name = seller.name.trim();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderCard),
        boxShadow: [
          BoxShadow(color: AppColors.primaryInk.withValues(alpha: 0.05), blurRadius: 14, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TradeCardTitle(l10n.sellerSection),
          const SizedBox(height: 12),
          Row(
            children: [
              ClipOval(
                child: SizedBox.square(
                  dimension: 44,
                  child: avatar == null
                      ? ColoredBox(
                          color: AppColors.lavender,
                          child: Center(
                            child: Text(
                              name.isEmpty ? '؟' : name.characters.first,
                              style: TradeStyle.bold(17, color: AppColors.primary),
                            ),
                          ),
                        )
                      : EtmamImage(avatar, placeholderIcon: AppIcons.user),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: TradeStyle.bold(14)),
                        ),
                        if (seller.verified) ...[
                          const SizedBox(width: 5),
                          Container(
                            width: 18,
                            height: 18,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(color: AppColors.primaryVivid, shape: BoxShape.circle),
                            child: const AppIcon(AppIcons.check, size: 11, color: AppColors.white),
                          ),
                        ],
                      ],
                    ),
                    if (status != null) ...[
                      const SizedBox(height: 4),
                      Text(status, maxLines: 1, overflow: TextOverflow.ellipsis, style: TradeStyle.medium(12)),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // على الشاشات الضيقة الزر بيتقاسم المساحة مع الاسم بدل ما يطلع برّا
              Flexible(
                child: Material(
                  color: Colors.transparent,
                  shape: const StadiumBorder(side: BorderSide(color: AppColors.borderLilac)),
                  child: InkWell(
                    onTap: onProfile,
                    customBorder: const StadiumBorder(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      child: Text(
                        l10n.sellerProfile,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TradeStyle.bold(11, color: AppColors.primary),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Semantics(
                button: true,
                label: l10n.chatWithSeller,
                child: Material(
                  color: AppColors.primary,
                  shape: const CircleBorder(),
                  child: InkWell(
                    onTap: onChat,
                    customBorder: const CircleBorder(),
                    child: const SizedBox.square(
                      dimension: 32,
                      child: Center(child: AppIcon(AppIcons.chat, size: 16, color: AppColors.white)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// «وصف مختصر» / «وصف المصنع».
class TradeDescriptionCard extends StatelessWidget {
  const TradeDescriptionCard({required this.title, required this.text, super.key, this.note});

  final String title;
  final String? note;
  final String text;

  @override
  Widget build(BuildContext context) {
    return TradeDetailsCard(
      title: title,
      titleNote: note,
      gap: note == null ? 8 : 10,
      headPadding: note == null ? 6 : 0,
      child: Text(
        text,
        style: TradeStyle.medium(13, color: AppColors.ink).copyWith(fontWeight: FontWeight.w400, height: 22 / 13),
      ),
    );
  }
}

/// سطر بكرت البيانات: [icon] نص أيقونة؛ أو [leading] (العلم).
class TradeInfoItem {
  const TradeInfoItem({
    required this.label,
    required this.value,
    this.icon,
    this.leading,
    this.highlight = false,
    this.tag,
  });

  final String label;
  final String value;
  final String? icon;
  final Widget? leading;

  /// القيمة بالبرتقالي (رأس المال، السعر، التوريد).
  final bool highlight;

  /// القيمة بشكل شارة (نوع الوكالة / التوزيع): لونها.
  final Color? tag;
}

/// «بيانات الوكالة» / «بيانات الموزّع» / «بيانات المنتج» / «معلومات المصنع».
class TradeInfoCard extends StatelessWidget {
  const TradeInfoCard({required this.title, required this.items, super.key, this.compact = false});

  final String title;
  final List<TradeInfoItem> items;

  /// المصانع: الأسطر أقصر (py10).
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return TradeDetailsCard(
      title: title,
      gap: 0,
      headPadding: 6,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (index, item) in items.indexed) ...[
            if (index > 0) const Divider(height: 1, thickness: 1, color: AppColors.borderInput),
            _InfoRow(item: item, vertical: compact ? 10 : 12),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.item, required this.vertical});

  final TradeInfoItem item;
  final double vertical;

  @override
  Widget build(BuildContext context) {
    final tag = item.tag;
    final icon = item.icon;
    final accent = item.highlight ? AppColors.secondary : AppColors.primary;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: vertical),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: item.highlight ? AppColors.coinSoft : AppColors.lavender,
              borderRadius: BorderRadius.circular(12),
            ),
            child: item.leading ?? (icon == null ? null : AppIcon(icon, size: 18, color: accent)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.label, style: TradeStyle.medium(11.5)),
                const SizedBox(height: 4),
                if (tag != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: tag.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(item.value, style: TradeStyle.bold(12.5, color: tag)),
                  )
                else
                  Text(
                    item.value,
                    style: TradeStyle.bold(
                      13.5,
                      color: item.highlight ? AppColors.secondary : AppColors.ink,
                    ).copyWith(height: 1.35),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// الشريط تحت: زر التواصل بالتدرّج وواتساب الأخضر.
class TradeContactBar extends StatelessWidget {
  const TradeContactBar({required this.label, required this.onChat, required this.onWhatsApp, super.key});

  final String label;
  final VoidCallback onChat;
  final VoidCallback onWhatsApp;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    return Container(
      padding: EdgeInsets.fromLTRB(16, 12, 16, bottom > 0 ? bottom + 8 : 28),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(color: AppColors.primaryInk.withValues(alpha: 0.08), blurRadius: 10, offset: const Offset(0, -6)),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TradeGradientButton(label: label, onTap: onChat),
          ),
          const SizedBox(width: 10),
          Semantics(
            button: true,
            label: context.l10n.whatsappAction,
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: AppColors.whatsappShadow, blurRadius: 14, offset: Offset(0, 6))],
              ),
              child: Material(
                color: AppColors.whatsapp,
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: onWhatsApp,
                  customBorder: const CircleBorder(),
                  child: const SizedBox.square(
                    dimension: 58,
                    child: Center(child: AppIcon(AppIcons.whatsapp, size: 28, color: AppColors.white)),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
