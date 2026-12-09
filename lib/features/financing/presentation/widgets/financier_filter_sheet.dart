import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/cities.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/country_picker_sheet.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:flutter/material.dart';

/// اختيار النافذة. null = سكّرها بدون إشي.
typedef FinancierFilter = ({Country country, String? city});

/// F05 · «فلترة المعلنين»: الدولة والمدينة، «عرض المعلنين» و«مسح الفلتر» (بيرجع لدولة المستخدم).
Future<FinancierFilter?> showFinancierFilterSheet(
  BuildContext context, {
  required Country country,
  required Country defaultCountry,
  String? city,
}) {
  return showModalBottomSheet<FinancierFilter>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.white,
    barrierColor: AppColors.shade.withValues(alpha: 0.55),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    sheetAnimationStyle: const AnimationStyle(duration: Duration(milliseconds: 300), curve: Curves.easeOut),
    builder: (_) => _FilterSheet(country: country, city: city, defaultCountry: defaultCountry),
  );
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({required this.country, required this.defaultCountry, this.city});

  final Country country;
  final Country defaultCountry;
  final String? city;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late Country _country = widget.country;
  late String? _city = widget.city;

  Future<void> _pickCountry() async {
    final picked = await showCountryPicker(context, selected: _country, title: context.l10n.country);
    if (picked == null || picked == _country) return;
    // مدن الدولة القديمة ما إلها معنى
    setState(() {
      _country = picked;
      _city = null;
    });
  }

  Future<void> _pickCity() async {
    final l10n = context.l10n;
    final picked = await showEtmamBottomSheet<({String? city})>(
      context,
      title: l10n.city,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final city in <String?>[null, ..._country.cities])
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(city ?? l10n.allCities, style: AppTextStyles.bodyMd),
              trailing: city == _city ? const AppIcon(AppIcons.check, size: 18, color: AppColors.primary) : null,
              onTap: () => Navigator.of(context).pop((city: city)),
            ),
        ],
      ),
    );
    if (picked != null) setState(() => _city = picked.city);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final label = AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w500, height: 1.2);

    return Padding(
      padding: EdgeInsets.fromLTRB(24, 10, 24, 12 + MediaQuery.paddingOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(color: const Color(0xFFE4E3E8), borderRadius: BorderRadius.circular(3)),
            ),
          ),
          const SizedBox(height: 17),
          Text(l10n.filterAdvertisers, style: AppTextStyles.h3.copyWith(color: AppColors.primaryInk, height: 1.2)),
          const SizedBox(height: 4),
          Text(
            l10n.filterAdvertisersHint,
            style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary, height: 1.2),
          ),
          const SizedBox(height: 24),
          Text(l10n.country, style: label),
          const SizedBox(height: 8),
          _Picker(value: '${_country.nameAr} ${_country.flag}', onTap: _pickCountry),
          const SizedBox(height: 12),
          Text(l10n.city, style: label),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: _Picker(key: ValueKey(_city), value: _city ?? l10n.allCities, onTap: _pickCity),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton(
              onPressed: () => Navigator.of(context).pop<FinancierFilter>((country: _country, city: _city)),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.secondary,
                shape: const StadiumBorder(),
                textStyle: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w700),
              ),
              child: Text(l10n.showAdvertisers),
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: TextButton(
              onPressed: () =>
                  Navigator.of(context).pop<FinancierFilter>((country: widget.defaultCountry, city: null)),
              style: TextButton.styleFrom(foregroundColor: AppColors.textPrimary),
              child: Text(l10n.resetFilter, style: label),
            ),
          ),
        ],
      ),
    );
  }
}

class _Picker extends StatelessWidget {
  const _Picker({required this.value, required this.onTap, super.key});

  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceSoft,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: Text(value, style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w500, height: 1.2)),
              ),
              const AppIcon(AppIcons.chevronDown, size: 18, color: AppColors.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
}
