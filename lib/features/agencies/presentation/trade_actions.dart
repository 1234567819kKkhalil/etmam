import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/services/external_launcher.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/presentation/project_actions.dart';
import 'package:flutter/material.dart';

/// أزرار التواصل بالوكالات والتوزيع والصناعات: شات، واتساب برسالة جاهزة، وبروفايل المعلن.
abstract final class TradeActions {
  /// «تواصل مع الوكيل» / «اطلب عرض سعر» / «تواصل شات» (الضيف بيروح لتسجيل الدخول).
  static void chat(BuildContext context, ProjectSeller seller) => ProjectActions.chat(context, seller);

  static void openProfile(BuildContext context, ProjectSeller seller) =>
      ProjectActions.openSellerProfile(context, seller);

  /// [title]: اسم الإعلان بالرسالة الجاهزة.
  static Future<void> whatsApp(BuildContext context, ProjectSeller seller, {required String title}) async {
    final l10n = context.l10n;
    final opened = await getIt<ExternalLauncher>().whatsApp(seller.phone, message: l10n.tradeWhatsAppMessage(title));
    if (!opened && context.mounted) context.showSnack(l10n.whatsAppUnavailable, isError: true);
  }
}
