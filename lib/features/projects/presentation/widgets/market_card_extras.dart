import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';
import 'package:etmam/features/projects/presentation/pages/projects_page.dart';
import 'package:etmam/features/projects/presentation/widgets/market_overlays.dart';
import 'package:flutter/material.dart';

/// كرت المشروع الخاص (PV01): الصورة مقفولة بشيب «مشروع خاص».
ProjectCardExtras privateCardExtras(BuildContext context, SaleProject project) =>
    (corner: null, priceCaption: null, overlay: const PrivateCardOverlay());

/// كرت المباع (SO01): ختم «تم البيع»، «مباع» بالزاوية، و«سعر البيع · ريال سعودي».
ProjectCardExtras soldCardExtras(BuildContext context, SaleProject project) {
  final l10n = context.l10n;
  return (
    corner: project.isNew ? (label: l10n.soldBadge, color: AppColors.seal) : null,
    priceCaption: l10n.soldPriceCaption(project.country.currencyNameAr),
    overlay: const SoldCardOverlay(),
  );
}
