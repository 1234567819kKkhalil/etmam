import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';
import 'package:etmam/features/ads/presentation/add_ad_ui.dart';
import 'package:etmam/features/ads/presentation/widgets/add_ad_form_widgets.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// AR01 · «نوع العقار»: شقة، فيلا، أرض، شاليه، غرفة، محل.
class AddAdRentTypePage extends StatefulWidget {
  const AddAdRentTypePage({super.key});

  @override
  State<AddAdRentTypePage> createState() => _AddAdRentTypePageState();
}

class _AddAdRentTypePageState extends State<AddAdRentTypePage> {
  RentPropertyType? _selected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final selected = _selected;
    return Scaffold(
      backgroundColor: AddAdStyle.background,
      body: Column(
        children: [
          AddAdHeader(title: l10n.addAdRentTypeTitle, step: 2, progress: false),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
              children: [
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    mainAxisExtent: 120,
                  ),
                  itemCount: RentPropertyType.values.length,
                  itemBuilder: (context, index) {
                    final type = RentPropertyType.values[index];
                    return _RentTypeTile(
                      label: AddAdLabels.rentType(l10n, type),
                      icon: AddAdLabels.rentTypeIcon(type),
                      selected: type == selected,
                      onTap: () => setState(() => _selected = type),
                    );
                  },
                ),
                const SizedBox(height: 16),
                AddAdNote(text: l10n.addAdRentNote),
              ],
            ),
          ),
          AddAdBottomBar(
            label: selected == null
                ? l10n.addAdContinue
                : l10n.addAdContinueWith(AddAdLabels.rentType(l10n, selected)),
            onContinue: selected == null
                ? null
                : () => context.push(AppRoutes.addListingForm, extra: AdTarget.rent(selected)),
          ),
        ],
      ),
    );
  }
}

/// مربع النوع 111×120: أيقونة 50، والمختار بخلفية بنفسجية فاتحة وإطار 2.
class _RentTypeTile extends StatelessWidget {
  const _RentTypeTile({required this.label, required this.icon, required this.selected, required this.onTap});

  final String label;
  final String icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFF9F5FF) : AppColors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? AppColors.primaryGradientStart : AppColors.borderInput,
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 50,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? null : AppColors.lavender,
                  gradient: selected ? AddAdStyle.gradient : null,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: AppIcon(icon, color: selected ? AppColors.white : AppColors.primary),
              ),
              const SizedBox(height: 10),
              Text(
                label,
                style: AppTextStyles.bodySm.copyWith(
                  fontWeight: FontWeight.w700,
                  color: selected ? AppColors.primary : AppColors.ink,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
