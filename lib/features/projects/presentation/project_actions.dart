import 'dart:async';

import 'package:etmam/core/config/env.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/services/external_launcher.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/presentation/widgets/project_contact_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

/// أزرار صفحة التفاصيل المشتركة (البيع والسوم): شات، واتساب، اتصال، خرائط، مشاركة وإبلاغ.
abstract final class ProjectActions {
  /// الضيف لازم يسجّل دخول قبل الشات والمفضلة والسوم.
  static bool requireLogin(BuildContext context) {
    if (getIt<SessionManager>().isLoggedIn) return true;
    unawaited(context.push(AppRoutes.login));
    return false;
  }

  /// «بروفايل البائع» (SP01).
  static void openSellerProfile(BuildContext context, ProjectSeller seller) =>
      unawaited(context.push(AppRoutes.sellerProfile(seller.userId)));

  /// [listing]: الإعلان اللي فاتح منه، فالمحادثة بتبدأ بكرته (CHD01).
  static void chat(BuildContext context, ProjectSeller seller, {ChatListingRef? listing}) {
    if (!requireLogin(context)) return;
    unawaited(context.push(AppRoutes.chatWith(seller.userId), extra: listing));
  }

  /// كرت الإعلان بأول رسالة بالشات («مطاعم · #5732»، «السعودية · الرياض · حي النرجس»).
  /// [kind]: بدل نوع الإعلان (السوم بيفتح صفحة المزاد).
  static ChatListingRef chatListing(Listing listing, {String category = '', String location = '', ListingKind? kind}) =>
      ChatListingRef(
        id: listing.id,
        kind: kind ?? listing.kind,
        title: listing.title,
        number: listing.number,
        country: listing.country,
        price: listing.price,
        imageUrl: listing.imageUrl,
        categoryLabel: category,
        location: location,
      );

  /// [title] و[number] للرسالة الجاهزة («شفت إعلانك ... (#5732)»).
  static Future<void> whatsApp(
    BuildContext context,
    ProjectSeller seller, {
    required String title,
    required int number,
  }) async {
    final l10n = context.l10n;
    final opened = await getIt<ExternalLauncher>().whatsApp(
      seller.phone,
      message: l10n.projectWhatsAppMessage(title, '$number'),
    );
    if (!opened && context.mounted) context.showSnack(l10n.whatsAppUnavailable, isError: true);
  }

  static Future<void> call(BuildContext context, ProjectSeller seller) async {
    final opened = await getIt<ExternalLauncher>().call(seller.phone);
    if (!opened && context.mounted) context.showSnack(context.l10n.callUnavailable, isError: true);
  }

  static Future<void> openMaps(
    BuildContext context, {
    required String address,
    double? latitude,
    double? longitude,
  }) async {
    final opened = await getIt<ExternalLauncher>().maps(address: address, latitude: latitude, longitude: longitude);
    if (!opened && context.mounted) context.showSnack(context.l10n.mapsUnavailable, isError: true);
  }

  /// لحد ما نضيف share_plus: بننسخ رابط الإعلان.
  static Future<void> share(BuildContext context, String path) async {
    await Clipboard.setData(ClipboardData(text: '${Env.webBaseUrl}$path'));
    if (context.mounted) context.showSnack(context.l10n.linkCopied);
  }

  static Future<void> report(BuildContext context, Future<bool> Function(String reason) send) async {
    final reason = await showReportSheet(context);
    if (reason == null) return;
    final sent = await send(reason);
    if (!context.mounted) return;
    final l10n = context.l10n;
    context.showSnack(sent ? l10n.reportSent : l10n.genericError, isError: !sent);
  }
}
