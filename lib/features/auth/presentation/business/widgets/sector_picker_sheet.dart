import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/business_catalog.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:flutter/material.dart';

/// نافذة «اختر القطاع» (فيجما A03-S): شبكة عمودين، اختيار واحد أو أكثر، وزر تأكيد.
/// [compact] = ستايل «نوع الصناعة» للمصانع (كروت أصغر، وأول خيار «كل الصناعات» بعرض كامل).
/// بترجع القائمة المختارة، أو null إذا سكّرها بدون تأكيد.
Future<List<String>?> showSectorPicker(
  BuildContext context, {
  required List<CatalogItem> options,
  required List<String> initial,
  required bool multi,
  required String title,
  required String subtitle,
  required String confirmLabel,
  bool compact = false,
}) {
  return showModalBottomSheet<List<String>>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.white,
    barrierColor: AppColors.textPrimary.withValues(alpha: 0.5),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    // فيجما: Move in 0.3s ease-out
    sheetAnimationStyle: const AnimationStyle(duration: Duration(milliseconds: 300), curve: Curves.easeOut),
    builder: (context) => _SectorPickerSheet(
      options: options,
      initial: initial,
      multi: multi,
      title: title,
      subtitle: subtitle,
      confirmLabel: confirmLabel,
      compact: compact,
    ),
  );
}

class _SectorPickerSheet extends StatefulWidget {
  const _SectorPickerSheet({
    required this.options,
    required this.initial,
    required this.multi,
    required this.title,
    required this.subtitle,
    required this.confirmLabel,
    required this.compact,
  });

  final List<CatalogItem> options;
  final List<String> initial;
  final bool multi;
  final String title;
  final String subtitle;
  final String confirmLabel;
  final bool compact;

  @override
  State<_SectorPickerSheet> createState() => _SectorPickerSheetState();
}

class _SectorPickerSheetState extends State<_SectorPickerSheet> {
  late final List<String> _selected = [...widget.initial];

  void _toggle(String id) {
    setState(() {
      if (!widget.multi) {
        _selected
          ..clear()
          ..add(id);
      } else if (_selected.contains(id)) {
        _selected.remove(id);
      } else {
        _selected.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // «كل الصناعات» بأول القائمة بعرض كامل، والباقي عمودين
    final full = widget.compact ? widget.options.take(1).toList() : const <CatalogItem>[];
    final grid = widget.compact ? widget.options.skip(1).toList() : widget.options;
    final rows = <List<CatalogItem>>[
      for (var i = 0; i < grid.length; i += 2) grid.sublist(i, i + 2 > grid.length ? grid.length : i + 2),
    ];
    final gap = widget.compact ? 8.0 : 10.0;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.92),
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 10, 16, 12 + MediaQuery.paddingOf(context).bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(color: AppColors.borderSubtle, borderRadius: BorderRadius.circular(3)),
              ),
            ),
            const SizedBox(height: 14),
            Text(widget.title, style: AppTextStyles.h3.copyWith(color: AppColors.primary)),
            const SizedBox(height: 3),
            Text(widget.subtitle, style: AppTextStyles.captionMedium.copyWith(color: AppColors.textTertiary)),
            const SizedBox(height: 14),
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: widget.compact ? 16 : 0),
                child: Column(
                  children: [
                    for (final item in full) ...[
                      _IndustryTile(item: item, selected: _selected.contains(item.id), onTap: () => _toggle(item.id)),
                      SizedBox(height: gap),
                    ],
                    for (final row in rows) ...[
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (var i = 0; i < 2; i++) ...[
                              if (i == 1) SizedBox(width: gap),
                              Expanded(
                                child: i < row.length
                                    ? (widget.compact
                                          ? _IndustryTile(
                                              item: row[i],
                                              selected: _selected.contains(row[i].id),
                                              onTap: () => _toggle(row[i].id),
                                            )
                                          : _SectorTile(
                                              item: row[i],
                                              selected: _selected.contains(row[i].id),
                                              onTap: () => _toggle(row[i].id),
                                            ))
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ],
                        ),
                      ),
                      SizedBox(height: gap),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 4),
            EtmamPillButton(
              label: widget.confirmLabel,
              iconAsset: AppIcons.check,
              onPressed: _selected.isEmpty ? null : () => Navigator.of(context).pop(List<String>.of(_selected)),
            ),
          ],
        ),
      ),
    );
  }
}

const Color _radioBorder = Color(0xFFCCC7DB);
const Duration _tileDuration = Duration(milliseconds: 180);

/// كرت قطاع 174 عرض: أيقونة 40 + راديو فوق، والاسم تحت.
class _SectorTile extends StatelessWidget {
  const _SectorTile({required this.item, required this.selected, required this.onTap});

  final CatalogItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: _tileDuration,
          constraints: const BoxConstraints(minHeight: 93),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: selected ? AppColors.primaryGradient : null,
            color: selected ? null : AppColors.surfaceSoft,
            borderRadius: BorderRadius.circular(18),
            border: selected ? null : Border.all(color: AppColors.borderSubtle),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AnimatedContainer(
                    duration: _tileDuration,
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selected ? AppColors.white.withValues(alpha: 0.2) : AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: AppIcon(
                      item.icon ?? AppIcons.store,
                      size: 20,
                      color: selected ? AppColors.white : AppColors.primary,
                    ),
                  ),
                  const Spacer(),
                  _TileRadio(selected: selected, size: 20, onGradient: selected),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                item.label,
                style: AppTextStyles.captionMedium.copyWith(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: selected ? AppColors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// كرت صناعة مضغوط (52): أيقونة 32، الاسم، وراديو 18.
class _IndustryTile extends StatelessWidget {
  const _IndustryTile({required this.item, required this.selected, required this.onTap});

  final CatalogItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: _tileDuration,
          constraints: const BoxConstraints(minHeight: 52),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: selected ? AppColors.primarySoft : AppColors.surfaceSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected ? AppColors.primary : Colors.transparent, width: 1.5),
          ),
          child: Row(
            children: [
              AnimatedContainer(
                duration: _tileDuration,
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: selected ? AppColors.primaryGradient : null,
                  color: selected ? null : AppColors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: AppIcon(
                  item.icon ?? AppIcons.factory,
                  size: 16,
                  color: selected ? AppColors.white : AppColors.primary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  item.label,
                  style: AppTextStyles.tiny.copyWith(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: selected ? AppColors.primary : AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _TileRadio(selected: selected, size: 18, onGradient: false),
            ],
          ),
        ),
      ),
    );
  }
}

class _TileRadio extends StatelessWidget {
  const _TileRadio({required this.selected, required this.size, required this.onGradient});

  final bool selected;
  final double size;

  /// على خلفية متدرّجة: دائرة بيضا وصح بنفسجي. غير هيك: دائرة متدرّجة وصح أبيض.
  final bool onGradient;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: _tileDuration,
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected && onGradient ? AppColors.white : (selected ? null : AppColors.white),
        gradient: selected && !onGradient ? AppColors.primaryGradient : null,
        border: selected ? null : Border.all(color: _radioBorder, width: 1.5),
      ),
      child: selected
          ? AppIcon(AppIcons.check, size: size * 0.6, color: onGradient ? AppColors.primary : AppColors.white)
          : null,
    );
  }
}
