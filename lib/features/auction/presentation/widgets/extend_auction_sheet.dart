import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/core/widgets/etmam_confirm_sheet.dart';
import 'package:etmam/features/auction/presentation/deals_ui.dart';
import 'package:flutter/material.dart';

/// DL02C-3 · تمديد السوم: تقويم + ساعة ودقيقة + ص/م، وملخص المدة المضافة.
/// بيرجع الموعد الجديد أو null.
Future<DateTime?> showExtendAuctionSheet(BuildContext context, {required DateTime currentEnd}) {
  final l10n = context.l10n;
  return showEtmamBottomSheet<DateTime>(
    context,
    title: l10n.extendAuctionAction,
    subtitle: l10n.extendTitle,
    child: ExtendAuctionPicker(currentEnd: currentEnd),
  );
}

class ExtendAuctionPicker extends StatefulWidget {
  const ExtendAuctionPicker({required this.currentEnd, super.key});

  final DateTime currentEnd;

  @override
  State<ExtendAuctionPicker> createState() => _ExtendAuctionPickerState();
}

class _ExtendAuctionPickerState extends State<ExtendAuctionPicker> {
  static const List<int> _minutes = [0, 15, 30, 45];

  late DateTime _month;
  late DateTime _day;

  /// 1 ← 12
  late int _hour;
  late int _minute;
  late bool _pm;

  @override
  void initState() {
    super.initState();
    // الاقتراح الأول: نفس الساعة بعد يومين
    final suggested = widget.currentEnd.add(const Duration(days: 2));
    _month = DateTime(suggested.year, suggested.month);
    _day = DateTime(suggested.year, suggested.month, suggested.day);
    _pm = suggested.hour >= 12;
    _hour = suggested.hour % 12 == 0 ? 12 : suggested.hour % 12;
    _minute = _minutes.lastWhere((minute) => minute <= suggested.minute);
  }

  DateTime get _selected => DateTime(_day.year, _day.month, _day.day, (_hour % 12) + (_pm ? 12 : 0), _minute);

  bool get _valid => _selected.isAfter(widget.currentEnd);

  DateTime get _firstDay => DateTime(widget.currentEnd.year, widget.currentEnd.month, widget.currentEnd.day);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final selected = _selected;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              const AppIcon(AppIcons.clock, size: 15, color: AppColors.textMuted),
              const SizedBox(width: 6),
              Text(l10n.currentEndLabel, style: AppTextStyles.caption.copyWith(color: AppColors.textMuted)),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  DealsLabels.fullDate(widget.currentEnd),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        _Label(l10n.dateLabel),
        const SizedBox(height: 8),
        _Calendar(
          month: _month,
          selected: _day,
          firstDay: _firstDay,
          onMonth: (month) => setState(() => _month = month),
          onDay: (day) => setState(() => _day = day),
        ),
        const SizedBox(height: 14),
        _Label(l10n.timeLabel),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _Stepper(
                value: _hour.toString().padLeft(2, '0'),
                onUp: () => setState(() => _hour = _hour % 12 + 1),
                onDown: () => setState(() => _hour = _hour == 1 ? 12 : _hour - 1),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text(':', style: AppTextStyles.h2.copyWith(color: AppColors.ink)),
            ),
            Expanded(
              child: _Stepper(
                value: _minute.toString().padLeft(2, '0'),
                onUp: () => setState(() => _minute = _minutes[(_minutes.indexOf(_minute) + 1) % _minutes.length]),
                onDown: () => setState(
                  () => _minute = _minutes[(_minutes.indexOf(_minute) - 1 + _minutes.length) % _minutes.length],
                ),
              ),
            ),
            const SizedBox(width: 10),
            _Meridiem(pm: _pm, onChanged: ({required pm}) => setState(() => _pm = pm)),
          ],
        ),
        const SizedBox(height: 14),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: _valid
              ? Container(
                  key: const ValueKey('summary'),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(14)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.extendSummary(DealsLabels.duration(l10n, selected.difference(widget.currentEnd))),
                        style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.newEndAt(DealsLabels.fullDate(selected)),
                        style: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
                      ),
                    ],
                  ),
                )
              : Container(
                  key: const ValueKey('invalid'),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppColors.expiredSoft, borderRadius: BorderRadius.circular(14)),
                  child: Text(
                    l10n.extendMustBeLater,
                    style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.expired),
                  ),
                ),
        ),
        const SizedBox(height: 16),
        AnimatedOpacity(
          duration: const Duration(milliseconds: 200),
          opacity: _valid ? 1 : 0.45,
          child: EtmamArrowPill(
            label: l10n.confirmNewEnd,
            onTap: _valid ? () => Navigator.of(context).pop(selected) : null,
          ),
        ),
      ],
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink));
}

/// تقويم شهري: الأيام قبل الموعد الحالي معطّلة، واليوم المختار دائرة متدرّجة.
class _Calendar extends StatelessWidget {
  const _Calendar({
    required this.month,
    required this.selected,
    required this.firstDay,
    required this.onMonth,
    required this.onDay,
  });

  final DateTime month;
  final DateTime selected;
  final DateTime firstDay;
  final ValueChanged<DateTime> onMonth;
  final ValueChanged<DateTime> onDay;

  /// السبت أول الأسبوع.
  static const List<String> _weekdays = ['س', 'ح', 'ن', 'ث', 'ر', 'خ', 'ج'];

  @override
  Widget build(BuildContext context) {
    final days = DateUtils.getDaysInMonth(month.year, month.month);
    // DateTime.weekday: الإثنين 1 … الأحد 7؛ بدنا السبت = 0
    final offset = (DateTime(month.year, month.month).weekday + 1) % 7;
    final canGoBack = DateTime(month.year, month.month).isAfter(DateTime(firstDay.year, firstDay.month));
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _MonthArrow(
                icon: AppIcons.chevronRight,
                enabled: canGoBack,
                onTap: () => onMonth(DateTime(month.year, month.month - 1)),
              ),
              Expanded(
                child: Text(
                  ArabicDate.monthYear(month),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                ),
              ),
              _MonthArrow(
                icon: AppIcons.chevronLeft,
                enabled: true,
                onTap: () => onMonth(DateTime(month.year, month.month + 1)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (final day in _weekdays)
                Expanded(
                  child: Text(
                    day,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: offset + days,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, mainAxisExtent: 38),
            itemBuilder: (context, index) {
              if (index < offset) return const SizedBox.shrink();
              final date = DateTime(month.year, month.month, index - offset + 1);
              final enabled = !date.isBefore(firstDay);
              final isSelected = DateUtils.isSameDay(date, selected);
              return Center(
                child: GestureDetector(
                  onTap: enabled ? () => onDay(date) : null,
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 34,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: isSelected ? AppColors.bubbleGradient : null,
                    ),
                    child: Text(
                      '${date.day}',
                      style: AppTextStyles.bodySm.copyWith(
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected
                            ? AppColors.white
                            : enabled
                            ? AppColors.ink
                            : AppColors.textPlaceholder,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _MonthArrow extends StatelessWidget {
  const _MonthArrow({required this.icon, required this.enabled, required this.onTap});

  final String icon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceSoft,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: enabled ? onTap : null,
        customBorder: const CircleBorder(),
        child: SizedBox.square(
          dimension: 32,
          child: Center(
            child: AppIcon(icon, size: 16, color: enabled ? AppColors.primary : AppColors.textPlaceholder),
          ),
        ),
      ),
    );
  }
}

/// رقم بسهمين (فوق/تحت).
class _Stepper extends StatelessWidget {
  const _Stepper({required this.value, required this.onUp, required this.onDown});

  final String value;
  final VoidCallback onUp;
  final VoidCallback onDown;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          _StepButton(icon: AppIcons.chevronDown, onTap: onDown),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.center,
              textDirection: TextDirection.ltr,
              style: AppTextStyles.h2.copyWith(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.primary),
            ),
          ),
          _StepButton(icon: AppIcons.chevronUp, onTap: onUp),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onTap});

  final String icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: SizedBox.square(
        dimension: 32,
        child: Center(child: AppIcon(icon, size: 16, color: AppColors.textMuted)),
      ),
    );
  }
}

class _Meridiem extends StatelessWidget {
  const _Meridiem({required this.pm, required this.onChanged});

  final bool pm;
  final void Function({required bool pm}) onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          for (final (value, label) in [(false, l10n.amShort), (true, l10n.pmShort)])
            GestureDetector(
              onTap: () => onChanged(pm: value),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 40,
                padding: const EdgeInsets.symmetric(vertical: 5),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: pm == value ? AppColors.primary : AppColors.white.withValues(alpha: 0),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  label,
                  style: AppTextStyles.caption.copyWith(
                    fontWeight: FontWeight.w700,
                    color: pm == value ? AppColors.white : AppColors.textMuted,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
