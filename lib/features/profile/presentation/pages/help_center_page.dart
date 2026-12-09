import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';
import 'package:etmam/features/profile/presentation/cubit/support_cubits.dart';
import 'package:etmam/features/profile/presentation/settings_ui.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// ST10 · مركز المساعدة: البحث، التصنيفات، والأسئلة الشائعة (واحد مفتوح بنفس الوقت).
class HelpCenterPage extends StatelessWidget {
  const HelpCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<HelpCenterCubit, HelpCenterState>(
      builder: (context, state) {
        final cubit = context.read<HelpCenterCubit>();
        final visible = state.visible;
        return SettingsScaffold(
          title: l10n.helpCenter,
          children: [
            Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [BoxShadow(color: AppColors.softShadow, blurRadius: 12, offset: Offset(0, 4))],
              ),
              child: TextField(
                onChanged: cubit.search,
                textInputAction: TextInputAction.search,
                style: AppTextStyles.bodySm,
                decoration: InputDecoration(
                  filled: false,
                  hintText: l10n.helpSearchHint,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  prefixIcon: const Padding(
                    padding: EdgeInsetsDirectional.only(start: 14, end: 8),
                    child: AppIcon(AppIcons.search, size: 18, color: AppColors.textMuted),
                  ),
                  prefixIconConstraints: const BoxConstraints(),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final topic in FaqTopic.values)
                  _TopicChip(
                    label: topic.label(l10n),
                    selected: state.topic == topic,
                    onTap: () => cubit.selectTopic(topic),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            Text(l10n.faqTitle, style: AppTextStyles.title.copyWith(fontSize: 16, color: AppColors.ink)),
            const SizedBox(height: 10),
            if (state.status != LoadStatus.ready)
              SettingsLoadView(status: state.status, message: state.errorMessage, onRetry: cubit.load)
            else if (visible.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: Text(
                  l10n.faqEmpty,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySm.copyWith(color: AppColors.textMuted),
                ),
              )
            else
              SettingsCard(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                children: [
                  for (final (index, item) in visible.indexed) ...[
                    if (index > 0) const Divider(height: 1, color: AppColors.divider),
                    _FaqTile(item: item, expanded: state.expandedId == item.id, onTap: () => cubit.toggle(item)),
                  ],
                ],
              ),
          ],
        );
      },
    );
  }
}

class _TopicChip extends StatelessWidget {
  const _TopicChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : AppColors.white,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: selected ? AppColors.primary : AppColors.divider),
          ),
          child: Text(
            label,
            style: AppTextStyles.caption.copyWith(
              fontWeight: FontWeight.w700,
              color: selected ? AppColors.white : AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  const _FaqTile({required this.item, required this.expanded, required this.onTap});

  final FaqItem item;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: AnimatedSize(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.question,
                      style: AppTextStyles.bodyMd.copyWith(
                        fontWeight: FontWeight.w700,
                        color: expanded ? AppColors.primary : AppColors.ink,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedRotation(
                    turns: expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: AppIcon(
                      AppIcons.chevronDown,
                      size: 16,
                      color: expanded ? AppColors.primary : AppColors.textMuted,
                    ),
                  ),
                ],
              ),
              if (expanded) ...[
                const SizedBox(height: 8),
                Text(item.answer, style: AppTextStyles.caption.copyWith(color: AppColors.textMuted, height: 1.7)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
