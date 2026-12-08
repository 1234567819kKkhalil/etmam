import 'dart:async';

import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/utils/thousands_formatter.dart';
import 'package:etmam/core/widgets/etmam_confirm_sheet.dart';
import 'package:etmam/features/ads/presentation/widgets/owner_panels.dart';
import 'package:etmam/features/auction/presentation/cubit/auction_details_cubit.dart';
import 'package:etmam/features/projects/presentation/project_actions.dart';
import 'package:etmam/features/projects/presentation/widgets/project_details_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// DL02E · صاحب المزاد فاتح مشروعه: بانر «هاد إعلانك · السوم شغّال»،
/// وتحت «مشاركة» و«شوف السومات».
OwnerView myAuctionOwnerView(BuildContext context, String auctionId) {
  final l10n = context.l10n;
  return OwnerView(
    panel: const [_MyAuctionBanner()],
    bottomBar: OwnerBottomBar(
      onShare: () => ProjectActions.share(context, AppRoutes.auctionDetails(auctionId)),
      primary: BlocSelector<AuctionDetailsCubit, AuctionDetailsState, int>(
        selector: (state) => state.details?.auction.bidsCount ?? 0,
        builder: (context, count) => EtmamArrowPill(
          label: l10n.viewBids(count),
          // جاي من «شوف السومات» غالباً، فبنرجع لها
          onTap: () => context.canPop()
              ? context.pop()
              : unawaited(context.push(AppRoutes.auctionBids(auctionId))),
        ),
      ),
    ),
  );
}

class _MyAuctionBanner extends StatelessWidget {
  const _MyAuctionBanner();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<AuctionDetailsCubit, AuctionDetailsState>(
      builder: (context, state) {
        final details = state.details;
        return OwnerBanner(
          chip: '${l10n.auctionLiveChip} •',
          title: l10n.myAuctionBanner,
          body: details == null
              ? ''
              : l10n.myAuctionStats(
                  ThousandsFormatter.format(details.project.views),
                  '${details.auction.bidsCount}',
                  '${details.project.number}',
                ),
        );
      },
    );
  }
}
