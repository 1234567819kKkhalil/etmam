import 'dart:async';

import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/auction/domain/repositories/auctions_repository.dart';
import 'package:etmam/features/auction/presentation/widgets/bid_success_dialog.dart';
import 'package:etmam/features/auction/presentation/widgets/place_bid_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

/// أفعال «صفقاتي» المشتركة بين التابات وصفحات التفاصيل.
abstract final class DealsActions {
  /// «زد سومك»: بيجيب المزاد الحالي (أعلى سوم ممكن تغيّر)، بيفتح شيت السوم، وبعدها رسالة النجاح.
  /// بيرجع true إذا انحط السوم.
  static Future<bool> raiseBid(BuildContext context, String auctionId) async {
    final result = await getIt<AuctionsRepository>().getAuction(auctionId);
    if (!context.mounted) return false;
    final details = result.fold((failure) {
      showEtmamToast(context, title: failure.message);
      return null;
    }, (details) => details);
    if (details == null) return false;
    final placed = await showPlaceBidSheet(
      context,
      auctionId: auctionId,
      project: details.project,
      auction: details.auction,
    );
    if (placed == null || !context.mounted) return false;
    unawaited(HapticFeedback.mediumImpact());
    await showBidSuccessDialog(context, project: details.project, amount: placed.currentBid);
    return true;
  }

  /// شات مع مستخدم (البائع، أعلى مزايد، أو المشتري).
  static void chat(BuildContext context, String? userId) {
    if (userId == null) {
      showEtmamToast(context, title: context.l10n.comingSoon);
      return;
    }
    unawaited(context.push(AppRoutes.chatWith(userId)));
  }
}
