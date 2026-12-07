import 'dart:async';

import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/presentation/cubit/project_details_cubit.dart';
import 'package:etmam/features/projects/presentation/pages/projects_page.dart';
import 'package:etmam/features/projects/presentation/project_actions.dart';
import 'package:etmam/features/projects/presentation/widgets/market_overlays.dart';
import 'package:etmam/features/projects/presentation/widgets/project_contact_bar.dart';
import 'package:etmam/features/projects/presentation/widgets/project_details_cards.dart';
import 'package:etmam/features/projects/presentation/widgets/project_details_scaffold.dart';
import 'package:etmam/features/projects/presentation/widgets/project_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// PVD01–PVD31 · المشروع الخاص: الصور مقفولة، العنوان والمدينة والسعر بشيب «🔒 مشروع خاص»،
/// ووصف مختصر. التفاصيل الكاملة بتنعرض بعد التواصل مع المعلن (شات أو واتساب).
class PrivateProjectDetailsPage extends StatelessWidget {
  const PrivateProjectDetailsPage({super.key});

  Future<void> _toggleFavorite(BuildContext context) async {
    if (!ProjectActions.requireLogin(context)) return;
    final l10n = context.l10n;
    final cubit = context.read<ProjectDetailsCubit>();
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
    return BlocBuilder<ProjectDetailsCubit, ProjectDetailsState>(
      builder: (context, state) {
        final cubit = context.read<ProjectDetailsCubit>();
        final project = state.details;
        return DetailsScaffold(
          images: project?.images ?? [?state.preview?.imageUrl],
          heroTag: ProjectsPage.heroTag(cubit.id),
          lockedPhotos: true,
          status: state.status,
          errorMessage: state.errorMessage,
          onRetry: cubit.load,
          favorite: state.favorite,
          onFavorite: project == null ? null : () => _toggleFavorite(context),
          onShare: project == null
              ? null
              : () => ProjectActions.share(context, AppRoutes.privateProjectDetails(cubit.id)),
          cards: project == null ? null : _cards(context, project),
          bottomBar: project == null
              ? null
              : ProjectContactBar.forSeller(
                  project.seller,
                  title: project.title,
                  number: project.number,
                  showCall: false,
                  listing: _chatListing(context, project),
                ),
        );
      },
    );
  }

  static ChatListingRef _chatListing(BuildContext context, ProjectDetails project) => ProjectActions.chatListing(
    project,
    category: project.category.shortLabel(context.l10n),
    location: project.address,
  );

  List<Widget> _cards(BuildContext context, ProjectDetails project) {
    final l10n = context.l10n;
    return [
      SellerCard(
        seller: project.seller,
        onChat: () => ProjectActions.chat(context, project.seller, listing: _chatListing(context, project)),
        onProfile: () => ProjectActions.openSellerProfile(context, project.seller),
      ),
      ListingHeaderCard(
        compact: true,
        categoryLabel: project.category.shortLabel(l10n),
        country: project.country,
        postedAt: project.postedAt,
        title: project.title,
        subtitle: project.subtitle,
        // الخاص بيعرض الدولة والمدينة بس («السعودية · الرياض»)
        address: project.address.split(' · ').take(2).join(' · '),
        views: project.views,
        number: project.number,
        price: project.price,
        priceLabel: l10n.askingPrice,
        pill: const PrivatePill(),
      ),
      if (project.description.isNotEmpty)
        DescriptionCard(title: l10n.projectDescription, text: project.description.split('\n\n').first),
    ];
  }
}
