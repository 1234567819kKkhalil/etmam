import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/auction/presentation/cubit/auction_details_cubit.dart';
import 'package:etmam/features/auction/presentation/widgets/auction_info_card.dart';
import 'package:etmam/features/auction/presentation/widgets/bid_success_dialog.dart';
import 'package:etmam/features/auction/presentation/widgets/place_bid_sheet.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/projects/presentation/pages/projects_page.dart';
import 'package:etmam/features/projects/presentation/project_actions.dart';
import 'package:etmam/features/projects/presentation/widgets/project_contact_bar.dart';
import 'package:etmam/features/projects/presentation/widgets/project_details_cards.dart';
import 'package:etmam/features/projects/presentation/widgets/project_details_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// SD01–SD31 · تفاصيل السوم: نفس كروت المشروع، وبعد العنوان كرت «تفاصيل السوم»،
/// والسعر بيصير «السوم الحالي» بشيب «● سوم مباشر»، وتحت «قدّم سومك» بدل الشات.
class AuctionDetailsPage extends StatelessWidget {
  const AuctionDetailsPage({super.key, this.owner});

  /// صاحب المزاد فاتحه من «طلبات المساومة» (DL02E).
  final OwnerView? owner;

  Future<void> _toggleFavorite(BuildContext context) async {
    if (!ProjectActions.requireLogin(context)) return;
    final l10n = context.l10n;
    final cubit = context.read<AuctionDetailsCubit>();
    unawaited(HapticFeedback.lightImpact());
    final ok = await cubit.toggleFavorite();
    if (!context.mounted) return;
    if (ok) {
      context.showSnack(cubit.state.favorite ? l10n.favoriteAdded : l10n.favoriteRemoved);
    } else {
      context.showSnack(cubit.state.errorMessage ?? l10n.genericError, isError: true);
    }
  }

  /// SB01 ← SB04: النافذة، وبعد التأكيد رسالة الشكر والسجل بيتحدّث.
  Future<void> _placeBid(BuildContext context, AuctionDetails details) async {
    if (!ProjectActions.requireLogin(context)) return;
    final cubit = context.read<AuctionDetailsCubit>();
    final placed = await showPlaceBidSheet(
      context,
      auctionId: cubit.id,
      project: details.project,
      auction: details.auction,
    );
    if (placed == null || !context.mounted) return;
    cubit.bidPlaced(placed);
    unawaited(HapticFeedback.mediumImpact());
    await showBidSuccessDialog(context, project: details.project, amount: placed.currentBid);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuctionDetailsCubit, AuctionDetailsState>(
      builder: (context, state) {
        final cubit = context.read<AuctionDetailsCubit>();
        final l10n = context.l10n;
        final details = state.details;
        final project = details?.project;

        return ProjectDetailsScaffold(
          project: project,
          previewImage: state.preview?.imageUrl,
          heroTag: ProjectsPage.heroTag(cubit.id),
          status: state.status,
          errorMessage: state.errorMessage,
          onRetry: cubit.load,
          favorite: state.favorite,
          onFavorite: () => _toggleFavorite(context),
          onShare: () => ProjectActions.share(context, AppRoutes.auctionDetails(cubit.id)),
          onReport: cubit.report,
          header: details == null
              ? null
              : ProjectHeaderCard(
                  project: details.project,
                  price: details.auction.currentBid,
                  priceLabel: l10n.currentBid,
                  pricePill: const LiveAuctionPill(),
                ),
          afterHeader: [
            if (details != null) AuctionInfoCard(auction: details.auction, country: details.project.country),
          ],
          owner: owner,
          bottomBar: details == null
              ? null
              : ProjectContactBar.forSeller(
                  details.project.seller,
                  title: details.project.title,
                  number: details.project.number,
                  listing: ProjectActions.chatListing(
                    details.project,
                    location: details.project.address,
                    kind: ListingKind.auction,
                  ),
                  primary: (
                    label: l10n.placeBid,
                    icon: AppIcons.gavel,
                    color: AppColors.secondary,
                    onTap: () => _placeBid(context, details),
                  ),
                ),
        );
      },
    );
  }
}
