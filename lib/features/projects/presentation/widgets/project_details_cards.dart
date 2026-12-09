import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/country_flag_badge.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/presentation/widgets/details_card.dart';
import 'package:etmam/features/projects/presentation/widgets/project_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// «المعلن»: الصورة، الاسم والتوثيق، «بروفايل البائع» وزر الشات.
class SellerCard extends StatelessWidget {
  const SellerCard({required this.seller, required this.onChat, required this.onProfile, super.key});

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

    return DetailsCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          _Avatar(seller: seller),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        seller.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodyMd.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                          height: 1.2,
                        ),
                      ),
                    ),
                    if (seller.verified) ...[
                      const SizedBox(width: 5),
                      SvgPicture.asset(AppIcons.verified, width: 16, height: 16),
                    ],
                  ],
                ),
                if (status != null) ...[
                  const SizedBox(height: 4),
                  Text(status, maxLines: 1, overflow: TextOverflow.ellipsis, style: DetailsText.muted),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: Colors.transparent,
            shape: const StadiumBorder(side: BorderSide(color: AppColors.borderLilac)),
            child: InkWell(
              onTap: onProfile,
              customBorder: const StadiumBorder(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: Text(
                  l10n.sellerProfile,
                  style: AppTextStyles.tiny.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                    height: 1.2,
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
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.seller});

  final ProjectSeller seller;

  @override
  Widget build(BuildContext context) {
    final avatar = seller.avatarUrl;
    final initial = seller.name.trim().isEmpty ? '؟' : seller.name.trim().characters.first;
    return ClipOval(
      child: SizedBox.square(
        dimension: 44,
        child: avatar == null
            ? ColoredBox(
                color: AppColors.lavender,
                child: Center(
                  child: Text(initial, style: AppTextStyles.title.copyWith(color: AppColors.primary, height: 1.2)),
                ),
              )
            : EtmamImage(avatar, placeholderIcon: AppIcons.user),
      ),
    );
  }
}

/// كرت العنوان: التاريخ، الدولة والقسم، العنوانين، الموقع، المشاهدات ورقم الإعلان، والسعر.
class ProjectHeaderCard extends StatelessWidget {
  const ProjectHeaderCard({required this.project, super.key, this.price, this.priceLabel, this.pricePill});

  final ProjectDetails project;

  /// بدل سعر الإعلان (السوم الحالي بالسوم).
  final num? price;

  /// بدل «السعر المطلوب» («السوم الحالي»).
  final String? priceLabel;

  /// بدل «قابل للتفاوض» («● سوم مباشر»).
  final Widget? pricePill;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListingHeaderCard(
      categoryLabel: project.category.shortLabel(l10n),
      country: project.country,
      postedAt: project.postedAt,
      title: project.title,
      subtitle: project.subtitle,
      address: project.address,
      views: project.views,
      number: project.number,
      price: price ?? project.price,
      priceLabel: priceLabel ?? l10n.askingPrice,
      pill: pricePill ?? (project.negotiable ? StatusPill(label: l10n.negotiable) : null),
    );
  }
}

/// «قابل للتفاوض» / «متاحة فوراً»: بنفسجي فاتح بعلامة صح.
class StatusPill extends StatelessWidget {
  const StatusPill({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return _Pill(
      color: AppColors.lilac,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppIcon(AppIcons.check, size: 13, color: AppColors.primaryVivid),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTextStyles.caption.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primaryVivid,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

/// كرت العنوان المشترك (البيع، السوم، الإيجار): التاريخ، الدولة والقسم، العنوانين، الموقع،
/// المشاهدات ورقم الإعلان، والسعر مع شيب على اليسار.
class ListingHeaderCard extends StatelessWidget {
  const ListingHeaderCard({
    required this.categoryLabel,
    required this.country,
    required this.postedAt,
    required this.title,
    required this.subtitle,
    required this.address,
    required this.views,
    required this.number,
    required this.price,
    required this.priceLabel,
    super.key,
    this.currencyLabel,
    this.pill,
    this.compact = false,
  });

  final String categoryLabel;
  final Country country;
  final DateTime postedAt;
  final String title;
  final String subtitle;
  final String address;
  final int views;
  final int number;
  final num? price;

  /// «السعر المطلوب» / «السوم الحالي» / «سعر الإيجار».
  final String priceLabel;

  /// بدل اسم العملة («ريال / شهر»).
  final String? currencyLabel;
  final Widget? pill;

  /// المشروع الخاص: بدون التاريخ والعنوان الفرعي والمشاهدات ورقم الإعلان.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final price = this.price;

    return DetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              _Pill(
                color: AppColors.lavender,
                child: Text(categoryLabel, style: _pillText.copyWith(color: AppColors.primary)),
              ),
              const SizedBox(width: 6),
              _Pill(
                color: AppColors.white,
                border: AppColors.borderSubtle,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CountryFlagBadge(country: country, size: 18),
                    const SizedBox(width: 6),
                    Text(country.nameAr, style: _pillText),
                  ],
                ),
              ),
              const Spacer(),
              if (!compact) ...[
                const AppIcon(AppIcons.clock, size: 14, color: AppColors.textMuted),
                const SizedBox(width: 4),
                Text(ArabicDate.withTime(postedAt), style: DetailsText.muted),
              ],
            ],
          ),
          const SizedBox(height: 14),
          Text(title, style: AppTextStyles.h2.copyWith(color: AppColors.ink, height: 1.2)),
          if (!compact) ...[
            const SizedBox(height: 6),
            Text(subtitle, style: DetailsText.mutedMd.copyWith(height: 18 / 13)),
          ],
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 2),
                child: AppIcon(AppIcons.mapPin, size: 16, color: AppColors.primary),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  address,
                  style: AppTextStyles.labelMd.copyWith(color: AppColors.ink, height: 20 / 13),
                ),
              ),
            ],
          ),
          if (!compact) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                _InfoChip(
                  children: [
                    const AppIcon(AppIcons.eye, size: 14, color: AppColors.textMuted),
                    const SizedBox(width: 4),
                    Text(ProjectNumbers.format(views), style: _chipBold),
                    const SizedBox(width: 4),
                    Text(l10n.viewsLabel, style: DetailsText.muted),
                  ],
                ),
                const SizedBox(width: 8),
                _InfoChip(
                  children: [
                    Text(l10n.adNumber, style: DetailsText.muted),
                    const SizedBox(width: 4),
                    Text('#$number', textDirection: TextDirection.ltr, style: _chipBold),
                  ],
                ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          const Divider(height: 1, thickness: 1, color: AppColors.borderCard),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(priceLabel, style: DetailsText.muted),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              price == null ? l10n.priceOnRequest : CurrencyFormatter.digits(price, country),
                              style: AppTextStyles.h2.copyWith(color: AppColors.primary, height: 1.2),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        if (price != null)
                          _Pill(
                            color: AppColors.lavender,
                            radius: 8,
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CountryFlagBadge(country: country, size: 16),
                                const SizedBox(width: 5),
                                Text(
                                  currencyLabel ?? country.currencyNameAr,
                                  style: AppTextStyles.tiny.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primary,
                                    height: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              ?pill,
            ],
          ),
        ],
      ),
    );
  }

  static TextStyle get _pillText =>
      AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.2);

  static TextStyle get _chipBold =>
      AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.2);
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.color,
    required this.child,
    this.border,
    this.radius = 999,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
  });

  final Color color;
  final Color? border;
  final double radius;
  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: border == null ? null : Border.all(color: border!),
      ),
      child: child,
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(10)),
      child: Row(mainAxisSize: MainAxisSize.min, children: children),
    );
  }
}

/// «أرقام المطعم» / «بيانات الرخصة»... (العناوين والقيم من السيرفر).
class StatsCard extends StatelessWidget {
  const StatsCard({required this.title, required this.stats, super.key});

  final String title;
  final List<ProjectStat> stats;

  @override
  Widget build(BuildContext context) {
    return DetailsCard(
      title: title,
      child: StatGrid(tiles: [for (final stat in stats) (stat.label, stat.value)]),
    );
  }
}

/// «حالة المشروع»: مرحلة المشروع (3 خيارات) ونسبة الحصة المعروضة.
class StatusCard extends StatelessWidget {
  const StatusCard({required this.stage, required this.sharePercent, super.key});

  final ProjectStage stage;
  final int sharePercent;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DetailsCard(
      title: l10n.projectStatus,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.projectStage, style: DetailsText.mutedMd),
          const SizedBox(height: 8),
          Container(
            height: 44,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
            child: Row(
              children: [
                for (final (index, option) in ProjectStage.values.indexed) ...[
                  if (index > 0) const SizedBox(width: 4),
                  Expanded(
                    child: _StageOption(label: option.label(l10n), selected: option == stage),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 1, color: AppColors.borderCard),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: Text(l10n.offeredShare, style: DetailsText.mutedMd)),
              Text(
                sharePercent >= 100 ? l10n.shareFull(sharePercent) : l10n.sharePartial(sharePercent),
                style: AppTextStyles.bodySm.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                  height: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          AnimatedBar(value: sharePercent / 100, color: AppColors.primary),
        ],
      ),
    );
  }
}

class _StageOption extends StatelessWidget {
  const _StageOption({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        decoration: BoxDecoration(
          color: selected ? AppColors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          boxShadow: selected
              ? [BoxShadow(color: AppColors.shade.withValues(alpha: 0.1), blurRadius: 6, offset: const Offset(0, 2))]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (selected) ...[
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(color: AppColors.primaryVivid, shape: BoxShape.circle),
              ),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodySm.copyWith(
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? AppColors.primaryVivid : AppColors.textMuted,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// «الإيجار والعقد» أو «الاستضافة والتكاليف» (المنصات الإلكترونية).
class RentCard extends StatelessWidget {
  const RentCard({required this.rent, required this.project, super.key});

  final ProjectRent rent;
  final ProjectDetails project;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hosting = rent.kind == RentKind.hosting;

    return DetailsCard(
      title: hosting ? l10n.hostingTitle : l10n.rentTitle,
      gap: 12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StatGrid(
            tiles: [
              (
                hosting ? l10n.hostingAnnual : l10n.annualRent,
                CurrencyFormatter.format(rent.annualAmount, project.country),
              ),
              (hosting ? l10n.prepaidSubscriptions : l10n.contractRemaining, rent.term),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.secondarySoft, borderRadius: BorderRadius.circular(14)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(hosting ? l10n.hostingRemaining : l10n.rentRemaining, style: DetailsText.mutedMd),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        l10n.monthsLeft(rent.monthsLeft),
                        style: AppTextStyles.caption.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.secondaryDeep,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                AnimatedBar(value: rent.progress, color: AppColors.secondaryDeep),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.paidMonths(rent.paidMonths, ProjectRent.monthsPerYear),
                        style: DetailsText.tinyMuted,
                      ),
                    ),
                    Text(l10n.endsOn(ArabicDate.long(rent.endsAt)), style: DetailsText.tinyMuted),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// «الوصف الكامل».
class DescriptionCard extends StatelessWidget {
  const DescriptionCard({required this.text, super.key, this.title});

  final String text;

  /// الافتراضي «الوصف الكامل» («وصف المشروع» بالخاص).
  final String? title;

  @override
  Widget build(BuildContext context) {
    return DetailsCard(
      title: title ?? context.l10n.fullDescription,
      gap: 12,
      child: SelectableText(
        text,
        style: AppTextStyles.bodySm.copyWith(color: AppColors.ink, height: 22 / 13),
      ),
    );
  }
}

/// «يشمل البيع»: شيبس بنفسجية فاتحة بعلامة صح.
class IncludesCard extends StatelessWidget {
  const IncludesCard({required this.items, super.key});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return DetailsCard(
      title: context.l10n.saleIncludes,
      gap: 14,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final item in items)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(color: AppColors.lilac, borderRadius: BorderRadius.circular(999)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppIcon(AppIcons.check, size: 14, color: AppColors.primaryVivid),
                  const SizedBox(width: 6),
                  Text(
                    item,
                    style: AppTextStyles.bodySm.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryVivid,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// «سبب البيع».
class SaleReasonCard extends StatelessWidget {
  const SaleReasonCard({required this.reason, super.key});

  final String reason;

  @override
  Widget build(BuildContext context) {
    return DetailsCard(
      title: context.l10n.saleReason,
      gap: 14,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(14)),
        child: Row(
          children: [
            const AppIcon(AppIcons.info, size: 18, color: AppColors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                reason,
                style: AppTextStyles.bodySm.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// «التراخيص»: الساري بنفسجي، والمنتهي برتقالي محمر.
class LicensesCard extends StatelessWidget {
  const LicensesCard({required this.licenses, super.key});

  final List<ProjectLicense> licenses;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DetailsCard(
      title: l10n.licenses,
      gap: 14,
      child: Column(
        children: [
          for (final (index, license) in licenses.indexed) ...[
            if (index > 0) const SizedBox(height: 8),
            _LicenseRow(license: license),
          ],
        ],
      ),
    );
  }
}

class _LicenseRow extends StatelessWidget {
  const _LicenseRow({required this.license});

  final ProjectLicense license;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final active = license.active;
    final accent = active ? AppColors.primaryVivid : AppColors.expired;
    final date = ArabicDate.padded(license.expiresAt);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: active ? AppColors.surfaceSoft : AppColors.expiredSoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: active ? AppColors.lilac : AppColors.white, shape: BoxShape.circle),
            child: AppIcon(active ? AppIcons.check : AppIcons.x, size: 14, color: accent),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  license.name,
                  style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.2),
                ),
                const SizedBox(height: 4),
                Text(active ? l10n.endsOn(date) : l10n.expiredOn(date), style: DetailsText.tinyMuted),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: active ? AppColors.lilac : AppColors.white,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              active ? l10n.licenseActive : l10n.licenseInactive,
              style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w700, color: accent, height: 1.2),
            ),
          ),
        ],
      ),
    );
  }
}

/// «المستندات المرفقة».
class DocumentsCard extends StatelessWidget {
  const DocumentsCard({required this.documents, required this.onOpen, super.key});

  final List<ProjectDocument> documents;
  final ValueChanged<ProjectDocument> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DetailsCard(
      title: l10n.attachedDocuments,
      trailing: Text(l10n.filesCount(documents.length), style: DetailsText.muted),
      gap: 14,
      child: Column(
        children: [
          for (final (index, document) in documents.indexed) ...[
            if (index > 0) const SizedBox(height: 8),
            Material(
              color: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: AppColors.borderCard),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => onOpen(document),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(12)),
                        child: const AppIcon(AppIcons.file, size: 20, color: AppColors.primary),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              document.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.bodySm.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.ink,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(document.meta(l10n), style: DetailsText.tinyMuted),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Text(
                          l10n.viewFile,
                          style: AppTextStyles.bodySm.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// «الموقع على الخريطة»: خريطة مصغّرة (شوارع مرسومة ودبوس) والعنوان.
class LocationCard extends StatelessWidget {
  const LocationCard({required this.address, required this.onOpenMaps, super.key});

  final String address;
  final VoidCallback onOpenMaps;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DetailsCard(
      title: l10n.mapLocation,
      trailing: InkWell(
        onTap: onOpenMaps,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          child: Text(
            l10n.openInMaps,
            style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary, height: 1.2),
          ),
        ),
      ),
      gap: 14,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            onTap: onOpenMaps,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: const SizedBox(
                height: 160,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CustomPaint(painter: _MapPainter()),
                    Center(child: _MapPin()),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 2),
                child: AppIcon(AppIcons.mapPin, size: 16, color: AppColors.textMuted),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  address,
                  style: AppTextStyles.labelMd.copyWith(color: AppColors.ink, height: 20 / 13),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// دبوس بنفسجي بنبضة هادية حواليه.
class _MapPin extends StatefulWidget {
  const _MapPin();

  @override
  State<_MapPin> createState() => _MapPinState();
}

class _MapPinState extends State<_MapPin> with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600))
    ..repeat();

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 80,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _pulse,
            builder: (context, _) => Container(
              width: 24 + 56 * _pulse.value,
              height: 24 + 56 * _pulse.value,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.22 * (1 - _pulse.value)),
              ),
            ),
          ),
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.white, width: 3),
              boxShadow: [
                BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: const AppIcon(AppIcons.mapPin, size: 16, color: AppColors.white),
          ),
        ],
      ),
    );
  }
}

/// شوارع بسيطة على خلفية #ECE8F4 (لحد ما نركّب خريطة حقيقية).
class _MapPainter extends CustomPainter {
  const _MapPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.mapSurface);
    final block = Paint()..color = AppColors.white.withValues(alpha: 0.45);
    Paint road(double width) => Paint()
      ..color = AppColors.white
      ..strokeCap = StrokeCap.round
      ..strokeWidth = width;
    final w = size.width;
    final h = size.height;

    // بلوكات
    for (final rect in [
      Rect.fromLTWH(w * 0.06, h * 0.1, w * 0.22, h * 0.28),
      Rect.fromLTWH(w * 0.62, h * 0.08, w * 0.3, h * 0.22),
      Rect.fromLTWH(w * 0.1, h * 0.62, w * 0.26, h * 0.3),
      Rect.fromLTWH(w * 0.66, h * 0.6, w * 0.24, h * 0.3),
    ]) {
      canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(6)), block);
    }
    // شارع رئيسي وفرعي
    canvas
      ..drawLine(Offset(0, h * 0.5), Offset(w, h * 0.46), road(10))
      ..drawLine(Offset(w * 0.46, 0), Offset(w * 0.52, h), road(7))
      ..drawLine(Offset(w * 0.05, h), Offset(w * 0.4, 0), road(4))
      ..drawLine(Offset(w * 0.58, h), Offset(w, h * 0.7), road(4));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
