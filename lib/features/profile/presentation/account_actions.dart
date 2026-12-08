import 'dart:async';

import 'package:etmam/core/config/env.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/widgets/etmam_confirm_sheet.dart';
import 'package:etmam/core/widgets/etmam_dropdown_field.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/profile/presentation/cubit/account_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';

/// أفعال صفحة حسابي (ST01): المشاركة، تسجيل الخروج (ST13)، وحذف الحساب (ST14).
abstract final class AccountActions {
  static Future<void> shareApp(BuildContext context) async {
    final message = context.l10n.shareAppMessage(Env.webBaseUrl);
    await SharePlus.instance.share(ShareParams(text: message));
  }

  /// ST13: تأكيد، وبعدها الراوتر بيرجّع لتسجيل الدخول لحاله.
  static Future<void> logout(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<AccountCubit>();
    final confirmed = await showEtmamConfirmSheet(
      context,
      icon: AppIcons.logOut,
      title: l10n.logoutTitle,
      body: l10n.logoutBody,
      confirmLabel: l10n.logoutAction,
      cancelLabel: l10n.cancel,
    );
    if (!confirmed) return;
    unawaited(HapticFeedback.mediumImpact());
    await cubit.logout();
  }

  /// ST14: تأكيد مع سبب اختياري.
  static Future<void> deleteAccount(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<AccountCubit>();
    final reason = ValueNotifier<String?>(null);
    final confirmed = await showEtmamConfirmSheet(
      context,
      icon: AppIcons.trash,
      title: l10n.deleteAccountTitle,
      body: l10n.deleteAccountBody,
      confirmLabel: l10n.deleteAccountConfirm,
      cancelLabel: l10n.cancel,
      extra: ValueListenableBuilder<String?>(
        valueListenable: reason,
        builder: (context, value, _) => EtmamDropdownField<String>(
          label: l10n.deleteReasonLabel,
          hint: l10n.deleteReasonHint,
          value: value,
          items: [
            l10n.deleteReasonNotUseful,
            l10n.deleteReasonDone,
            l10n.deleteReasonNotifications,
            l10n.deleteReasonPrivacy,
            l10n.deleteReasonOther,
          ],
          itemLabel: (item) => item,
          onChanged: (item) => reason.value = item,
        ),
      ),
    );
    final picked = reason.value;
    reason.dispose();
    if (!confirmed || !context.mounted) return;
    final deleted = await cubit.deleteAccount(reason: picked);
    if (!context.mounted) return;
    if (!deleted) {
      context.showSnack(cubit.state.errorMessage ?? l10n.genericError, isError: true);
      return;
    }
    showEtmamToast(context, title: l10n.accountDeleted, icon: AppIcons.check);
  }
}
