import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/widgets/etmam_confirm_sheet.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/ads/domain/entities/my_ad.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// أفعال الإعلان (من كرت «إعلاناتي» أو صفحة تفاصيله): التأكيد، التنفيذ، والتوست.
/// `run` بيرجع false إذا فشل، و`error` رسالة الفشل.
abstract final class MyAdActions {
  /// «علّم كمباع / كمؤجّر» (بتأكيد).
  static Future<bool> markClosed(
    BuildContext context,
    MyAd ad, {
    required Future<bool> Function() run,
    required String? Function() error,
  }) async {
    final l10n = context.l10n;
    final confirmed = await showEtmamConfirmSheet(
      context,
      icon: AppIcons.check,
      title: ad.isRent ? l10n.markRentedTitle : l10n.markSoldTitle,
      body: l10n.markClosedBody,
      confirmLabel: ad.isRent ? l10n.markRented : l10n.markSold,
      cancelLabel: l10n.cancel,
      tone: EtmamConfirmTone.primary,
    );
    if (!confirmed || !context.mounted) return false;
    return await _run(
      context,
      run: run,
      error: error,
      title: ad.isRent ? l10n.adMarkedRented : l10n.adMarkedSold,
      subtitle: l10n.adClosedBody,
    );
  }

  static Future<bool> pause(
    BuildContext context, {
    required Future<bool> Function() run,
    required String? Function() error,
  }) => _run(context, run: run, error: error, title: context.l10n.adPausedToast, icon: AppIcons.clock);

  static Future<bool> reactivate(
    BuildContext context, {
    required Future<bool> Function() run,
    required String? Function() error,
  }) => _run(context, run: run, error: error, title: context.l10n.adReactivated, icon: AppIcons.eye);

  static Future<bool> republish(
    BuildContext context, {
    required Future<bool> Function() run,
    required String? Function() error,
  }) => _run(context, run: run, error: error, title: context.l10n.adRepublished, subtitle: context.l10n.reviewNote);

  /// «حذف» (بتأكيد أحمر).
  static Future<bool> delete(
    BuildContext context, {
    required Future<bool> Function() run,
    required String? Function() error,
  }) async {
    final l10n = context.l10n;
    final confirmed = await showEtmamConfirmSheet(
      context,
      icon: AppIcons.trash,
      title: l10n.deleteAdTitle,
      body: l10n.deleteAdBody,
      confirmLabel: l10n.deleteAdAction,
      cancelLabel: l10n.cancel,
    );
    if (!confirmed || !context.mounted) return false;
    return await _run(context, run: run, error: error, title: l10n.adDeleted, icon: AppIcons.trash);
  }

  static Future<bool> _run(
    BuildContext context, {
    required Future<bool> Function() run,
    required String? Function() error,
    required String title,
    String? subtitle,
    String icon = AppIcons.check,
  }) async {
    final ok = await run();
    if (!context.mounted) return ok;
    if (!ok) {
      showEtmamToast(context, title: error() ?? context.l10n.genericError, icon: AppIcons.info);
      return false;
    }
    await HapticFeedback.lightImpact();
    if (!context.mounted) return true;
    showEtmamToast(context, title: title, subtitle: subtitle, icon: icon);
    return true;
  }
}
