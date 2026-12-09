import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/features/ads/presentation/widgets/add_ad_form_widgets.dart';
import 'package:etmam/features/auction/presentation/deals_ui.dart';
import 'package:flutter/material.dart';

/// شيت «أضف إعلانك»: زوايا 28، مقبض 44×5، وبيطلع فوق الكيبورد.
Future<T?> _showAddAdSheet<T>(BuildContext context, WidgetBuilder builder) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.white,
    barrierColor: AppColors.textPrimary.withValues(alpha: 0.5),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    sheetAnimationStyle: const AnimationStyle(duration: Duration(milliseconds: 300), curve: Curves.easeOut),
    builder: (context) => ConstrainedBox(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.92),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 12, 20, 30 + MediaQuery.viewInsetsOf(context).bottom),
        child: builder(context),
      ),
    ),
  );
}

class _Handle extends StatelessWidget {
  const _Handle();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 44,
        height: 5,
        decoration: BoxDecoration(color: AppColors.borderInput, borderRadius: BorderRadius.circular(3)),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// اختيار تاريخ (AD-DP): انتهاء الترخيص، انتهاء الإيجار، متاح من تاريخ.
// ---------------------------------------------------------------------------

/// اختصارات «بعد 6 أشهر / بعد سنة...» (للتراخيص بس).
enum DateQuickPick {
  sixMonths(6),
  year(12),
  twoYears(24),
  threeYears(36);

  DateQuickPick(this.months);

  final int months;
}

/// شيت «تاريخ انتهاء الترخيص»: اختصارات، تقويم، وملخّص. بيرجع اليوم المختار أو null.
Future<DateTime?> showAddAdDateSheet(
  BuildContext context, {
  required String title,
  required String subtitle,
  DateTime? initial,
  bool quickPicks = false,
  DateTime? now,
}) {
  return _showAddAdSheet<DateTime>(
    context,
    (_) => _DateSheet(title: title, subtitle: subtitle, initial: initial, quickPicks: quickPicks, now: now),
  );
}

class _DateSheet extends StatefulWidget {
  const _DateSheet({
    required this.title,
    required this.subtitle,
    required this.initial,
    required this.quickPicks,
    required this.now,
  });

  final String title;
  final String subtitle;
  final DateTime? initial;
  final bool quickPicks;
  final DateTime? now;

  @override
  State<_DateSheet> createState() => _DateSheetState();
}

class _DateSheetState extends State<_DateSheet> {
  late final DateTime _today = DateUtils.dateOnly(widget.now ?? DateTime.now());
  late DateTime _selected = DateUtils.dateOnly(widget.initial ?? _addMonths(_today, 12));
  late DateTime _month = DateTime(_selected.year, _selected.month);

  static DateTime _addMonths(DateTime date, int months) {
    final target = DateTime(date.year, date.month + months);
    final day = date.day.clamp(1, DateUtils.getDaysInMonth(target.year, target.month));
    return DateTime(target.year, target.month, day);
  }

  void _select(DateTime date) => setState(() {
    _selected = date;
    _month = DateTime(date.year, date.month);
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final months = (_selected.year - _today.year) * 12 + _selected.month - _today.month;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _Handle(),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.title, style: AppTextStyles.title.copyWith(color: AppColors.ink, height: 1.2)),
                  const SizedBox(height: 4),
                  Text(
                    widget.subtitle,
                    style: AppTextStyles.captionMedium.copyWith(color: AppColors.textMuted, height: 1.2),
                  ),
                ],
              ),
            ),
            Material(
              color: AppColors.surfaceSoft,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => Navigator.of(context).pop(),
                child: const SizedBox.square(
                  dimension: 36,
                  child: Center(child: AppIcon(AppIcons.x, size: 16, color: AppColors.ink)),
                ),
              ),
            ),
          ],
        ),
        if (widget.quickPicks) ...[
          const SizedBox(height: 16),
          Row(
            children: [
              for (final (index, pick) in DateQuickPick.values.indexed) ...[
                if (index > 0) const SizedBox(width: 8),
                Expanded(
                  child: _QuickChip(
                    label: l10n.addAdQuickPick(pick.name),
                    selected: DateUtils.isSameDay(_selected, _addMonths(_today, pick.months)),
                    onTap: () => _select(_addMonths(_today, pick.months)),
                  ),
                ),
              ],
            ],
          ),
        ],
        const SizedBox(height: 16),
        AddAdCalendar(
          month: _month,
          selected: _selected,
          firstDay: _today,
          onMonth: (month) => setState(() => _month = month),
          onDay: _select,
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: AddAdStyle.tint(0.07), borderRadius: BorderRadius.circular(14)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${ArabicDate.weekday(_selected)} ${ArabicDate.long(_selected)}',
                style: AppTextStyles.bodyMd.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                  height: 1.2,
                ),
              ),
              if (widget.quickPicks) ...[
                const SizedBox(height: 4),
                Text(
                  months >= 12 && months % 12 == 0
                      ? l10n.addAdValidForYears(months ~/ 12)
                      : l10n.addAdValidForMonths(months.clamp(0, 999)),
                  style: AppTextStyles.tinyMedium.copyWith(fontSize: 11.5, color: AppColors.textMuted, height: 1.2),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        EtmamPillButton(
          label: l10n.addAdConfirmDate,
          onPressed: () => Navigator.of(context).pop(_selected),
          labelStyle: AppTextStyles.title.copyWith(fontSize: 15.5, height: 1.2),
        ),
      ],
    );
  }
}

class _QuickChip extends StatelessWidget {
  const _QuickChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 7),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: selected ? AddAdStyle.gradient : null,
          color: selected ? null : AppColors.surfaceSoft,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.tiny.copyWith(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: selected ? AppColors.white : AppColors.textMuted,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}

/// التقويم الشهري (الأحد أول الأسبوع): أيام الشهر اللي قبل والجاي باهتة، واليوم المختار متدرّج.
class AddAdCalendar extends StatelessWidget {
  const AddAdCalendar({
    required this.month,
    required this.selected,
    required this.firstDay,
    required this.onMonth,
    required this.onDay,
    super.key,
  });

  final DateTime month;
  final DateTime selected;

  /// الأيام قبله معطّلة.
  final DateTime firstDay;
  final ValueChanged<DateTime> onMonth;
  final ValueChanged<DateTime> onDay;

  static const List<String> _weekdays = ['ح', 'ن', 'ث', 'ر', 'خ', 'ج', 'س'];

  @override
  Widget build(BuildContext context) {
    // DateTime.weekday: الإثنين 1 … الأحد 7؛ بدنا الأحد = 0
    final offset = DateTime(month.year, month.month).weekday % 7;
    final first = DateTime(month.year, month.month, 1 - offset);
    final rows = ((offset + DateUtils.getDaysInMonth(month.year, month.month)) / 7).ceil();
    final canGoBack = DateTime(month.year, month.month).isAfter(DateTime(firstDay.year, firstDay.month));
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderInput),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _MonthArrow(symbol: '›', enabled: canGoBack, onTap: () => onMonth(DateTime(month.year, month.month - 1))),
              Expanded(
                child: Text(
                  ArabicDate.monthYear(month),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.2),
                ),
              ),
              _MonthArrow(symbol: '‹', enabled: true, onTap: () => onMonth(DateTime(month.year, month.month + 1))),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              for (final day in _weekdays)
                Expanded(
                  child: Text(
                    day,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w700, color: AppColors.textMuted),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          for (var row = 0; row < rows; row++)
            Row(
              children: [
                for (var column = 0; column < 7; column++)
                  Expanded(
                    child: _Day(
                      date: DateTime(first.year, first.month, first.day + row * 7 + column),
                      month: month,
                      selected: selected,
                      firstDay: firstDay,
                      onTap: onDay,
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _Day extends StatelessWidget {
  const _Day({
    required this.date,
    required this.month,
    required this.selected,
    required this.firstDay,
    required this.onTap,
  });

  final DateTime date;
  final DateTime month;
  final DateTime selected;
  final DateTime firstDay;
  final ValueChanged<DateTime> onTap;

  @override
  Widget build(BuildContext context) {
    final inMonth = date.month == month.month;
    final enabled = !date.isBefore(firstDay);
    final isSelected = DateUtils.isSameDay(date, selected);
    return GestureDetector(
      onTap: enabled ? () => onTap(date) : null,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 38,
        margin: const EdgeInsets.all(1),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: isSelected ? AddAdStyle.gradient : null,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          '${date.day}',
          style: AppTextStyles.bodyMd.copyWith(
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            height: 1.2,
            color: isSelected
                ? AppColors.white
                : inMonth && enabled
                ? AppColors.ink
                : AddAdStyle.outsideDay,
          ),
        ),
      ),
    );
  }
}

class _MonthArrow extends StatelessWidget {
  const _MonthArrow({required this.symbol, required this.enabled, required this.onTap});

  final String symbol;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceSoft,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(10),
        child: SizedBox.square(
          dimension: 32,
          child: Center(
            child: Text(
              symbol,
              style: AppTextStyles.bodyLg.copyWith(
                fontWeight: FontWeight.w700,
                height: 1,
                color: enabled ? AppColors.primary : AddAdStyle.outsideDay,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// «متى بينتهي السوم؟» (فيجما Sheet · مدة السوم) و«متى بيبدأ السوم؟».
// ---------------------------------------------------------------------------

/// تاريخ وساعة (ساعة، دقيقة، ص/م) مع ملخّص المدة. بيرجع الموعد أو null.
Future<DateTime?> showAuctionTimeSheet(
  BuildContext context, {
  required DateTime initial,
  required DateTime start,
  required Duration duration,
  required bool isStart,
  DateTime? now,
}) {
  return _showAddAdSheet<DateTime>(
    context,
    (_) => _AuctionTimeSheet(
      initial: initial,
      start: start,
      duration: duration,
      isStart: isStart,
      now: now ?? DateTime.now(),
    ),
  );
}

class _AuctionTimeSheet extends StatefulWidget {
  const _AuctionTimeSheet({
    required this.initial,
    required this.start,
    required this.duration,
    required this.isStart,
    required this.now,
  });

  final DateTime initial;
  final DateTime start;

  /// مدة السوم المختارة (لما نغيّر البداية، النهاية بتمشي معها).
  final Duration duration;
  final bool isStart;
  final DateTime now;

  @override
  State<_AuctionTimeSheet> createState() => _AuctionTimeSheetState();
}

class _AuctionTimeSheetState extends State<_AuctionTimeSheet> {
  static const int _minuteStep = 5;

  late DateTime _day = DateUtils.dateOnly(widget.initial);
  late DateTime _month = DateTime(_day.year, _day.month);

  /// 1 ← 12
  late int _hour = widget.initial.hour % 12 == 0 ? 12 : widget.initial.hour % 12;
  late int _minute = widget.initial.minute - widget.initial.minute % _minuteStep;
  late bool _pm = widget.initial.hour >= 12;

  DateTime get _selected => DateTime(_day.year, _day.month, _day.day, (_hour % 12) + (_pm ? 12 : 0), _minute);

  DateTime get _start => widget.isStart ? _selected : widget.start;

  DateTime get _end => widget.isStart ? _selected.add(widget.duration) : _selected;

  bool get _valid => widget.isStart ? !_selected.isBefore(widget.now) : _selected.isAfter(widget.start);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final selected = _selected;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _Handle(),
        const SizedBox(height: 12),
        Center(
          child: Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: AddAdStyle.tint(0.1), shape: BoxShape.circle),
            child: const AppIcon(AppIcons.clock, size: 30, color: AppColors.primary),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          widget.isStart ? l10n.addAdAuctionStartTitle : l10n.addAdAuctionEndTitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.title.copyWith(color: AppColors.ink, height: 1.2),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.dateLabel,
          style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
        ),
        const SizedBox(height: 12),
        AddAdCalendar(
          month: _month,
          selected: _day,
          firstDay: DateUtils.dateOnly(widget.isStart ? widget.now : widget.start),
          onMonth: (month) => setState(() => _month = month),
          onDay: (day) => setState(() => _day = day),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.timeLabel,
          style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 72,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _TimeBox(
                  value: _hour.toString().padLeft(2, '0'),
                  label: l10n.addAdHour,
                  onUp: () => setState(() => _hour = _hour % 12 + 1),
                  onDown: () => setState(() => _hour = _hour == 1 ? 12 : _hour - 1),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Center(
                  child: Text(
                    ':',
                    style: AppTextStyles.h2.copyWith(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: _TimeBox(
                  value: _minute.toString().padLeft(2, '0'),
                  label: l10n.addAdMinute,
                  onUp: () => setState(() => _minute = (_minute + _minuteStep) % 60),
                  onDown: () => setState(() => _minute = (_minute - _minuteStep + 60) % 60),
                ),
              ),
              const SizedBox(width: 10),
              _Meridiem(pm: _pm, onChanged: ({required pm}) => setState(() => _pm = pm)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: _valid
              ? Container(
                  key: const ValueKey('summary'),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AddAdStyle.tint(0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.primaryGradientStart.withValues(alpha: 0.35)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.addAdAuctionLength(DealsLabels.duration(l10n, _end.difference(_start))),
                              style: AppTextStyles.bodyMd.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.addAdAuctionWindow(
                                AuctionTimeLabel.of(l10n, _start, now: widget.now),
                                '${ArabicDate.weekday(_end)} ${ArabicDate.long(_end)} · ${ArabicDate.time(_end)}',
                              ),
                              style: AppTextStyles.caption.copyWith(color: AppColors.textMuted, height: 1.2),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const AppIcon(AppIcons.clock, size: 20, color: AppColors.primary),
                    ],
                  ),
                )
              : Container(
                  key: const ValueKey('invalid'),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppColors.expiredSoft, borderRadius: BorderRadius.circular(14)),
                  child: Text(
                    widget.isStart ? l10n.addAdAuctionStartPast : l10n.addAdAuctionEndBeforeStart,
                    style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.expired),
                  ),
                ),
        ),
        const SizedBox(height: 12),
        EtmamPillButton(
          label: l10n.addAdConfirmTime,
          onPressed: _valid ? () => Navigator.of(context).pop(selected) : null,
          labelStyle: AppTextStyles.title.copyWith(fontSize: 15, height: 1.2),
        ),
        const SizedBox(height: 12),
        Material(
          color: AppColors.surfaceSoft,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => Navigator.of(context).pop(),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Text(
                l10n.cancel,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// «اليوم · 9:00 م» أو «الثلاثاء · 9:00 م» (حقول «بيبدأ» و«بينتهي»).
abstract final class AuctionTimeLabel {
  static String of(AppLocalizations l10n, DateTime time, {required DateTime now}) {
    final today = DateUtils.dateOnly(now);
    final day = DateUtils.dateOnly(time);
    final name = day == today
        ? l10n.addAdToday
        : day.difference(today).inDays < 7
        ? ArabicDate.weekday(time)
        : ArabicDate.dayMonth(time);
    return '$name · ${ArabicDate.time(time)}';
  }
}

/// مربع الساعة / الدقيقة: «⌃» بتزيد، والسحب لتحت بينقّص.
class _TimeBox extends StatelessWidget {
  const _TimeBox({required this.value, required this.label, required this.onUp, required this.onDown});

  final String value;
  final String label;
  final VoidCallback onUp;
  final VoidCallback onDown;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragEnd: (details) {
        final velocity = details.primaryVelocity ?? 0;
        if (velocity < 0) onUp();
        if (velocity > 0) onDown();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.lavender,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.primaryGradientStart.withValues(alpha: 0.5), width: 1.5),
        ),
        child: Row(
          children: [
            _Nudge(icon: AppIcons.chevronDown, onTap: onDown),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    value,
                    textDirection: TextDirection.ltr,
                    style: AppTextStyles.h2.copyWith(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                      height: 1.2,
                    ),
                  ),
                  Text(label, style: AddAdStyle.muted),
                ],
              ),
            ),
            _Nudge(icon: AppIcons.chevronUp, onTap: onUp),
          ],
        ),
      ),
    );
  }
}

class _Nudge extends StatelessWidget {
  const _Nudge({required this.icon, required this.onTap});

  final String icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: SizedBox(
        width: 30,
        height: 44,
        child: Center(child: AppIcon(icon, size: 14, color: AppColors.textMuted)),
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
      width: 56,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
      child: Column(
        children: [
          for (final (index, (value, label)) in [(true, l10n.pmShort), (false, l10n.amShort)].indexed) ...[
            if (index > 0) const SizedBox(height: 4),
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(pm: value),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: pm == value ? AddAdStyle.gradient : null,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    label,
                    style: AppTextStyles.bodyMd.copyWith(
                      fontWeight: FontWeight.w700,
                      color: pm == value ? AppColors.white : AppColors.textMuted,
                      height: 1.2,
                    ),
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
