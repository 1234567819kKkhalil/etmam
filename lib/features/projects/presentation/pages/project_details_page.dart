import 'dart:async';

import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/features/projects/presentation/cubit/project_details_cubit.dart';
import 'package:etmam/features/projects/presentation/pages/projects_page.dart';
import 'package:etmam/features/projects/presentation/project_actions.dart';
import 'package:etmam/features/projects/presentation/widgets/market_overlays.dart';
import 'package:etmam/features/projects/presentation/widgets/project_details_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// D01–D31 · تفاصيل إعلان بيع، و SOD01–SOD31 · نفس التفاصيل لمشروع مباع (بختم «تم البيع»).
/// نفس الصفحة لكل الأقسام، والكروت بتطلع حسب الداتا
/// (مثلاً الرخص التجارية ما إلها كرت إيجار، والمنصات بتعرض الاستضافة بداله).
class ProjectDetailsPage extends StatelessWidget {
  const ProjectDetailsPage({super.key, this.sold = false, this.owner});

  /// المشاريع المباعة: ختم «تم البيع» على المعرض.
  final bool sold;

  /// صاحب الإعلان فاتحه من «إعلاناتي» (DL03-6 ← DL03-10).
  final OwnerView? owner;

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
        return ProjectDetailsScaffold(
          project: state.details,
          previewImage: state.preview?.imageUrl,
          heroTag: ProjectsPage.heroTag(cubit.id),
          status: state.status,
          errorMessage: state.errorMessage,
          onRetry: cubit.load,
          favorite: state.favorite,
          onFavorite: () => _toggleFavorite(context),
          onShare: () => ProjectActions.share(
            context,
            sold ? AppRoutes.soldProjectDetails(cubit.id) : AppRoutes.projectDetails(cubit.id),
          ),
          onReport: cubit.report,
          galleryOverlay: sold ? const SoldGalleryOverlay() : null,
          owner: owner,
        );
      },
    );
  }
}
