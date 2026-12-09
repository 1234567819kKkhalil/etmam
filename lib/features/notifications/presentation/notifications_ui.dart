import 'dart:ui';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/notifications/domain/entities/app_notification.dart';

/// شكل الإشعار: الأيقونة ولون مربعها (46 بزوايا 14)، أو صورة صاحب الإشعار مع شارة صغيرة (22).
typedef NotificationLook = ({String icon, Color tint, Color ink, bool avatar});

/// الزر الصغير تحت النص («زد سومك»، «شوف السوم»، «تواصل مع البائع»).
typedef NotificationAction = ({String label, Color background, Color ink});

extension NotificationTypeUi on NotificationType {
  NotificationLook get look => switch (this) {
    NotificationType.outbid => (
      icon: AppIcons.gavel,
      tint: AppColors.secondarySoft,
      ink: AppColors.secondary,
      avatar: false,
    ),
    NotificationType.auctionEnding => (
      icon: AppIcons.clock,
      tint: AppColors.expiredSoft,
      ink: AppColors.expired,
      avatar: false,
    ),
    NotificationType.newBid => (icon: AppIcons.gavel, tint: AppColors.lavender, ink: AppColors.primary, avatar: false),
    NotificationType.leadingBid => (
      icon: AppIcons.starFilled,
      tint: AppColors.ratingSoft,
      ink: AppColors.star,
      avatar: false,
    ),
    NotificationType.auctionWon => (
      icon: AppIcons.trophy,
      tint: AppColors.lilac,
      ink: AppColors.verifiedBadge,
      avatar: false,
    ),
    NotificationType.auctionEnded => (
      icon: AppIcons.clock,
      tint: AppColors.divider,
      ink: AppColors.textMuted,
      avatar: false,
    ),
    NotificationType.auctionStarted => (
      icon: AppIcons.eye,
      tint: AppColors.violetSoft,
      ink: AppColors.violet,
      avatar: false,
    ),
    NotificationType.message => (icon: AppIcons.chat, tint: AppColors.primary, ink: AppColors.white, avatar: true),
    NotificationType.newListing => (
      icon: AppIcons.store,
      tint: AppColors.newListingBadge,
      ink: AppColors.white,
      avatar: true,
    ),
    NotificationType.newFollower => (icon: AppIcons.user, tint: AppColors.primary, ink: AppColors.white, avatar: true),
    NotificationType.blocked => (
      icon: AppIcons.ban,
      tint: AppColors.expiredSoft,
      ink: AppColors.expired,
      avatar: false,
    ),
    NotificationType.account => (
      icon: AppIcons.shield,
      tint: AppColors.lavender,
      ink: AppColors.primary,
      avatar: false,
    ),
  };

  /// الزر بيطلع بس مع الإشعار الجديد (المقروء بيكتفي بالضغط على الكرت).
  NotificationAction? action(AppLocalizations l10n) => switch (this) {
    NotificationType.outbid => (
      label: l10n.notifRaiseBid,
      background: AppColors.secondarySoft,
      ink: AppColors.secondary,
    ),
    NotificationType.auctionEnding => (
      label: l10n.notifViewAuction,
      background: AppColors.expiredSoft,
      ink: AppColors.expired,
    ),
    NotificationType.auctionWon => (
      label: l10n.notifContactSeller,
      background: AppColors.lilac,
      ink: AppColors.verifiedBadge,
    ),
    _ => null,
  };
}

extension NotificationCategoryUi on NotificationCategory {
  String label(AppLocalizations l10n) => switch (this) {
    NotificationCategory.all => l10n.notifTabAll,
    NotificationCategory.auction => l10n.notifTabAuction,
    NotificationCategory.messages => l10n.notifTabMessages,
    NotificationCategory.following => l10n.notifTabFollowing,
    NotificationCategory.account => l10n.notifTabAccount,
  };
}

abstract final class NotificationLabels {
  static DateTime _day(DateTime time) => DateTime(time.year, time.month, time.day);

  static int _daysAgo(DateTime time, DateTime now) => _day(now).difference(_day(time)).inDays;

  /// الوقت الصغير بالكرت: «الآن»، «10 د»، «1 س»، «أمس»، وإلا «12/11».
  static String time(AppLocalizations l10n, DateTime time, {DateTime? now}) {
    final current = now ?? DateTime.now();
    final diff = current.difference(time);
    final days = _daysAgo(time, current);
    if (diff.inMinutes < 1) return l10n.timeNow;
    if (diff.inHours < 1) return l10n.minutesShort(diff.inMinutes);
    if (days <= 0) return l10n.hoursShort(diff.inHours);
    if (days == 1) return l10n.yesterday;
    return '${time.day}/${time.month}';
  }

  /// عنوان المجموعة: «اليوم»، «أمس»، أو التاريخ.
  static String group(AppLocalizations l10n, DateTime time, {DateTime? now}) {
    final days = _daysAgo(time, now ?? DateTime.now());
    if (days <= 0) return l10n.today;
    if (days == 1) return l10n.yesterday;
    return ArabicDate.long(time);
  }

  static bool sameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;
}

extension NotificationTargetRoute on NotificationTarget {
  /// صفحة الإعلان حسب نوعه.
  String? get listingRoute {
    final id = listingId;
    if (id == null) return null;
    return switch (listingKind) {
      ListingKind.auction => AppRoutes.auctionDetails(id),
      ListingKind.rent => AppRoutes.rentalDetails(id),
      ListingKind.private => AppRoutes.privateProjectDetails(id),
      ListingKind.sold => AppRoutes.soldProjectDetails(id),
      _ => AppRoutes.projectDetails(id),
    };
  }
}
