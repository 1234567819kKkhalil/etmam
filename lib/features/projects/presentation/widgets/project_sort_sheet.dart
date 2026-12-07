import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/presentation/widgets/project_labels.dart';
import 'package:flutter/material.dart';

/// «ترتيب ▾»: الخيارات حسب السوق (الأحدث، الأقل سعراً، ينتهي قريباً...).
Future<ProjectSort?> showProjectSortSheet(
  BuildContext context, {
  required ProjectSort current,
  required List<ProjectSort> options,
}) {
  final l10n = context.l10n;
  return showEtmamBottomSheet<ProjectSort>(
    context,
    title: l10n.sortBy,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final sort in options)
          Builder(
            builder: (context) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                sort.label(l10n),
                style: AppTextStyles.bodyMd.copyWith(
                  fontWeight: sort == current ? FontWeight.w700 : FontWeight.w400,
                  color: sort == current ? AppColors.primaryInk : AppColors.ink,
                ),
              ),
              trailing: sort == current ? const AppIcon(AppIcons.check, size: 18, color: AppColors.primary) : null,
              onTap: () => Navigator.of(context).pop(sort),
            ),
          ),
      ],
    ),
  );
}
