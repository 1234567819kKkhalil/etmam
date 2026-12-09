import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:flutter/material.dart';

/// هيدر «التمويل والحلول المالية» (فيجما F01/F02): رجوع، العنوان، وصف بيتغيّر حسب التبويب،
/// والتبويبين بكبسولة بيضا بتنزلق بينهم.
class FinancingHeader extends StatelessWidget {
  const FinancingHeader({required this.segment, required this.onSegmentChanged, super.key});

  final FinancierSegment segment;
  final ValueChanged<FinancierSegment> onSegmentChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final top = MediaQuery.paddingOf(context).top;

    return Container(
      padding: EdgeInsets.fromLTRB(AppSizes.screenPadding, top + 8, AppSizes.screenPadding, 16),
      decoration: const BoxDecoration(
        color: AppColors.primaryDeep,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HeaderBackButton(),
          const SizedBox(height: 10),
          Text(
            l10n.financingTitle,
            style: AppTextStyles.h1.copyWith(color: AppColors.white, height: 26 / 22),
          ),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: Text(
              segment == FinancierSegment.individuals ? l10n.financingIndividualsHint : l10n.financingCompaniesHint,
              key: ValueKey(segment),
              style: AppTextStyles.bodySm.copyWith(color: AppColors.white, height: 1.2),
            ),
          ),
          const SizedBox(height: 14),
          _SegmentTabs(segment: segment, onChanged: onSegmentChanged),
        ],
      ),
    );
  }
}

/// زر الرجوع الشفاف (40، أبيض 14%).
class HeaderBackButton extends StatelessWidget {
  const HeaderBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: MaterialLocalizations.of(context).backButtonTooltip,
      child: Material(
        color: AppColors.white.withValues(alpha: 0.14),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: () => Navigator.of(context).maybePop(),
          customBorder: const CircleBorder(),
          child: const SizedBox.square(
            dimension: 40,
            child: Center(child: AppIcon(AppIcons.arrowBack, size: 18, color: AppColors.white)),
          ),
        ),
      ),
    );
  }
}

class _SegmentTabs extends StatelessWidget {
  const _SegmentTabs({required this.segment, required this.onChanged});

  final FinancierSegment segment;
  final ValueChanged<FinancierSegment> onChanged;

  static const Duration _duration = Duration(milliseconds: 280);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final labels = {
      FinancierSegment.individuals: l10n.financingIndividualsTab,
      FinancierSegment.companies: l10n.financingCompaniesTab,
    };

    return Container(
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Stack(
        children: [
          // الكبسولة البيضا بتنزلق تحت التبويب المختار
          AnimatedAlign(
            duration: _duration,
            curve: Curves.easeOutCubic,
            alignment: segment == FinancierSegment.individuals
                ? AlignmentDirectional.centerStart
                : AlignmentDirectional.centerEnd,
            child: FractionallySizedBox(
              widthFactor: 0.5,
              heightFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(999)),
              ),
            ),
          ),
          Row(
            children: [
              for (final entry in labels.entries)
                Expanded(
                  child: Semantics(
                    button: true,
                    selected: entry.key == segment,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onChanged(entry.key),
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: _duration,
                          style: AppTextStyles.bodyMd.copyWith(
                            color: entry.key == segment ? AppColors.primaryInk : AppColors.white,
                            fontWeight: entry.key == segment ? FontWeight.w700 : FontWeight.w500,
                            height: 1.2,
                          ),
                          child: Text(entry.value),
                        ),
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
