import 'dart:async';

import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/projects/presentation/project_actions.dart';
import 'package:etmam/features/projects/presentation/widgets/listings_grid.dart';
import 'package:etmam/features/projects/presentation/widgets/project_contact_bar.dart';
import 'package:etmam/features/projects/presentation/widgets/project_details_cards.dart';
import 'package:etmam/features/projects/presentation/widgets/project_details_scaffold.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';
import 'package:etmam/features/rent/presentation/cubit/rental_details_cubit.dart';
import 'package:etmam/features/rent/presentation/widgets/rent_cards.dart';
import 'package:etmam/features/rent/presentation/widgets/rent_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// RD01–RD06 · تفاصيل الإيجار: المعرض، المعلن، العنوان والسعر، مدة الإيجار (بتغيّر السعر)،
/// تفاصيل القسم، المرافق، الوصف، الشروط، والخريطة.
class RentalDetailsPage extends StatelessWidget {
  const RentalDetailsPage({super.key, this.owner});

  /// صاحب الإعلان فاتحه من «إعلاناتي» (DL03-7، DL03-11 ← DL03-13).
  final OwnerView? owner;

  Future<void> _toggleFavorite(BuildContext context) async {
    if (!ProjectActions.requireLogin(context)) return;
    final l10n = context.l10n;
    final cubit = context.read<RentalDetailsCubit>();
    unawaited(HapticFeedback.lightImpact());
    final ok = await cubit.toggleFavorite();
    if (!context.mounted) return;
    if (ok) {
      context.showSnack(cubit.state.favorite ? l10n.favoriteAdded : l10n.favoriteRemoved);
    } else {
      context.showSnack(cubit.state.errorMessage ?? l10n.genericError, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RentalDetailsCubit, RentalDetailsState>(
      builder: (context, state) {
        final cubit = context.read<RentalDetailsCubit>();
        final rental = state.details;

        return DetailsScaffold(
          images: rental?.images ?? [?state.preview?.imageUrl],
          heroTag: ListingGridTile.heroTag(cubit.id),
          status: state.status,
          errorMessage: state.errorMessage,
          onRetry: cubit.load,
          favorite: state.favorite,
          onFavorite: rental == null ? null : () => _toggleFavorite(context),
          onShare: rental == null ? null : () => ProjectActions.share(context, AppRoutes.rentalDetails(cubit.id)),
          cards: rental == null ? null : _cards(context, rental, state),
          bottomBar: rental == null
              ? null
              : owner?.bottomBar ??
                    ProjectContactBar.forSeller(
                      rental.seller,
                      title: rental.title,
                      number: rental.number,
                      listing: _chatListing(context, rental),
                    ),
        );
      },
    );
  }

  static ChatListingRef _chatListing(BuildContext context, RentalDetails rental) => ProjectActions.chatListing(
    rental,
    category: rental.category.label(context.l10n),
    location: rental.address,
  );

  List<Widget> _cards(BuildContext context, RentalDetails rental, RentalDetailsState state) {
    final l10n = context.l10n;
    final cubit = context.read<RentalDetailsCubit>();
    final option = state.selectedOption;
    final tag = rental.tag;

    final owner = this.owner;
    return [
      if (owner != null)
        ...owner.panel
      else
        SellerCard(
          seller: rental.seller,
          onChat: () => ProjectActions.chat(context, rental.seller, listing: _chatListing(context, rental)),
          onProfile: () => ProjectActions.openSellerProfile(context, rental.seller),
        ),
      ListingHeaderCard(
        categoryLabel: rental.category.label(l10n),
        country: rental.country,
        postedAt: rental.postedAt,
        title: rental.title,
        subtitle: rental.subtitle,
        address: rental.address,
        views: rental.views,
        number: rental.number,
        price: option?.amount ?? rental.price,
        priceLabel: l10n.rentPrice,
        currencyLabel: (option?.duration ?? rental.duration).per(l10n, rental.country),
        pill: tag == null ? null : StatusPill(label: tag),
      ),
      if (rental.options.isNotEmpty)
        RentOptionsCard(
          options: rental.options,
          selected: state.selected,
          country: rental.country,
          onSelected: (duration) {
            unawaited(HapticFeedback.selectionClick());
            cubit.selectDuration(duration);
          },
        ),
      if (rental.specs.isNotEmpty) StatsCard(title: rental.specsTitle, stats: rental.specs),
      if (rental.amenities.isNotEmpty) AmenitiesCard(items: rental.amenities),
      if (rental.description.isNotEmpty) DescriptionCard(text: rental.description),
      if (rental.terms.isNotEmpty) StatsCard(title: l10n.rentTerms, stats: rental.terms),
      LocationCard(
        address: rental.address,
        onOpenMaps: () => ProjectActions.openMaps(
          context,
          address: rental.address,
          latitude: rental.latitude,
          longitude: rental.longitude,
        ),
      ),
      if (owner == null) ReportAdButton(onTap: () => ProjectActions.report(context, cubit.report)),
    ];
  }
}
