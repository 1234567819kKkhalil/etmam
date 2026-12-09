import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/utils/time_ago.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';
import 'package:flutter/painting.dart';

/// شيب الحالة بكروت «صفقاتي»: خلفية ولون نص.
typedef DealChip = ({String label, Color background, Color ink});

abstract final class DealsLabels {
  static DateTime _day(DateTime time) => DateTime(time.year, time.month, time.day);

  /// تحت 6 ساعات العدّاد بيطلع ساعة (02:14:33) بالأحمر.
  static bool isUrgent(DateTime endsAt, {DateTime? now}) =>
      endsAt.difference(now ?? DateTime.now()) < const Duration(hours: 6);

  /// «باقي 02:14:33» (تحت 6 ساعات)، «باقي 18 ساعة»، «باقي 3 أيام».
  static String timeLeft(AppLocalizations l10n, DateTime endsAt, {DateTime? now}) {
    final left = endsAt.difference(now ?? DateTime.now());
    if (left.isNegative) return l10n.auctionEnded;
    if (left < const Duration(hours: 6)) return l10n.timeLeftClock(left.clock);
    if (left < const Duration(days: 1)) return l10n.timeLeftHours(left.inHours);
    return l10n.timeLeftDays(left.inDays);
  }

  /// «6:00 م» اليوم، «أمس · 6:00 م»، وإلا «20 نوفمبر».
  static String dayOrDate(AppLocalizations l10n, DateTime time, {DateTime? now}) {
    final days = _day(now ?? DateTime.now()).difference(_day(time)).inDays;
    if (days <= 0) return ArabicDate.time(time);
    if (days == 1) return l10n.yesterdayAt(ArabicDate.time(time));
    return ArabicDate.dayMonth(time);
  }

  /// وقت السوم بالسجل: «قبل 4 دقائق»، «أمس · 9:12 م»، أو التاريخ.
  static String bidTime(AppLocalizations l10n, DateTime time, {DateTime? now}) {
    final current = now ?? DateTime.now();
    if (current.difference(time) < const Duration(hours: 12) && _day(current) == _day(time)) {
      return TimeAgo.format(time, now: current);
    }
    return dayOrDate(l10n, time, now: current);
  }

  /// «الثلاثاء 1 ديسمبر 2026 · 8:00 م».
  static String fullDate(DateTime time) => '${ArabicDate.weekday(time)} ${ArabicDate.long(time)} · ${ArabicDate.time(time)}';

  /// «3 أيام و2 ساعة و18 دقيقة».
  static String duration(AppLocalizations l10n, Duration value) {
    final parts = [
      if (value.inDays > 0) l10n.durationDays(value.inDays),
      if (value.inHours % 24 > 0) l10n.durationHours(value.inHours % 24),
      if (value.inMinutes % 60 > 0) l10n.durationMinutes(value.inMinutes % 60),
    ];
    return parts.isEmpty ? l10n.durationMinutes(0) : parts.join(' و');
  }
}

extension MyBidStatusUi on MyBidStatus {
  DealChip chip(AppLocalizations l10n) => switch (this) {
    MyBidStatus.outbid => (label: l10n.bidOutbid, background: AppColors.secondarySoft, ink: AppColors.secondary),
    MyBidStatus.leading => (label: l10n.bidLeading, background: AppColors.lilac, ink: AppColors.verifiedBadge),
    MyBidStatus.won => (label: l10n.bidWon, background: AppColors.lilac, ink: AppColors.verifiedBadge),
    MyBidStatus.lost => (label: l10n.bidLost, background: AppColors.divider, ink: AppColors.textMuted),
  };
}

/// لون الأحرف بدل الصور (DL02C): كل مزايد لونه ثابت حسب اسمه.
abstract final class BidderTint {
  static const List<Color> _inks = [
    AppColors.primary,
    AppColors.secondary,
    AppColors.verifiedBadge,
    AppColors.violet,
  ];

  static Color ink(String name) => _inks[name.runes.fold(0, (sum, rune) => sum + rune) % _inks.length];

  static String initial(String name) => name.trim().isEmpty ? '؟' : String.fromCharCode(name.trim().runes.first);
}
