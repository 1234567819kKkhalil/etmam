import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/presentation/project_actions.dart';
import 'package:etmam/features/projects/presentation/widgets/project_contact_bar.dart';
import 'package:etmam/features/projects/presentation/widgets/project_details_cards.dart';
import 'package:etmam/features/projects/presentation/widgets/project_gallery.dart';
import 'package:etmam/features/projects/presentation/widgets/project_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// هيكل صفحة تفاصيل أي إعلان (بيع، سوم، إيجار): المعرض، الصفحة اللي بتطلع فوقه،
/// الكروت ورا بعض، وشريط تحت. لحد ما توصل التفاصيل بيطلع هيكل تحميل تحت صورة الكرت.
class DetailsScaffold extends StatelessWidget {
  const DetailsScaffold({
    required this.images,
    required this.heroTag,
    required this.status,
    required this.onRetry,
    required this.favorite,
    required this.onFavorite,
    required this.onShare,
    required this.cards,
    super.key,
    this.errorMessage,
    this.bottomBar,
    this.galleryOverlay,
    this.lockedPhotos = false,
  });

  final List<String> images;

  /// فوق المعرض (ختم «تم البيع»).
  final Widget? galleryOverlay;

  /// المشاريع الخاصة: الصور مقفولة.
  final bool lockedPhotos;
  final Object heroTag;
  final LoadStatus status;
  final String? errorMessage;
  final Future<void> Function() onRetry;
  final bool favorite;

  /// null = لسا التفاصيل ما وصلت (الأزرار بتطلع معطّلة).
  final VoidCallback? onFavorite;
  final VoidCallback? onShare;

  /// null = لسا ما وصلت.
  final List<Widget>? cards;
  final Widget? bottomBar;

  @override
  Widget build(BuildContext context) {
    final cards = this.cards;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.surfaceSoft,
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Stack(
                children: [
                  ProjectGallery(
                    key: ValueKey(images.length),
                    images: images,
                    heroTag: heroTag,
                    favorite: favorite,
                    onFavorite: onFavorite,
                    onShare: onShare,
                    overlay: galleryOverlay,
                    locked: lockedPhotos,
                  ),
                  // الصفحة الفاتحة بتطلع فوق آخر 24 من الصورة
                  Padding(
                    padding: const EdgeInsets.only(top: ProjectGallery.height - 24),
                    child: Container(
                      height: 24,
                      decoration: const BoxDecoration(
                        color: AppColors.surfaceSoft,
                        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 48),
              sliver: SliverToBoxAdapter(
                child: switch ((cards, status)) {
                  (final List<Widget> list, _) => _CardList(cards: list),
                  (null, LoadStatus.failure) => _ErrorView(
                    message: errorMessage ?? context.l10n.genericError,
                    onRetry: onRetry,
                  ),
                  (null, _) => const _CardsSkeleton(),
                },
              ),
            ),
          ],
        ),
        bottomNavigationBar: bottomBar,
      ),
    );
  }
}

/// صفحة التفاصيل لصاحب الإعلان (DL03-6 ← DL03-13 و DL02E): كروت الإدارة ([panel]) بدل كرت البائع،
/// بدون «الإبلاغ عن الإعلان»، و[bottomBar] بدل شريط التواصل.
class OwnerView {
  const OwnerView({required this.panel, required this.bottomBar});

  final List<Widget> panel;
  final Widget bottomBar;
}

/// D01–D31 و SD01–SD31: نفس [DetailsScaffold] بكروت المشروع.
/// السوم بيضيف كرته بعد العنوان وبيغيّر الشريط والسعر.
class ProjectDetailsScaffold extends StatelessWidget {
  const ProjectDetailsScaffold({
    required this.project,
    required this.previewImage,
    required this.heroTag,
    required this.status,
    required this.onRetry,
    required this.favorite,
    required this.onFavorite,
    required this.onShare,
    required this.onReport,
    super.key,
    this.errorMessage,
    this.header,
    this.afterHeader = const [],
    this.bottomBar,
    this.galleryOverlay,
    this.owner,
  });

  final ProjectDetails? project;

  /// صاحب الإعلان فاتح إعلانه.
  final OwnerView? owner;

  /// فوق المعرض (ختم «تم البيع» بالمشاريع المباعة).
  final Widget? galleryOverlay;
  final String? previewImage;
  final Object heroTag;
  final LoadStatus status;
  final String? errorMessage;
  final Future<void> Function() onRetry;
  final bool favorite;
  final VoidCallback onFavorite;
  final VoidCallback onShare;
  final Future<bool> Function(String reason) onReport;

  /// بدل كرت العنوان الافتراضي (السوم بيغيّر السعر والشيب).
  final Widget? header;

  /// كروت بعد العنوان (كرت «تفاصيل السوم»).
  final List<Widget> afterHeader;

  /// null = شريط التواصل الافتراضي (شات، واتساب، اتصال).
  final Widget? bottomBar;

  @override
  Widget build(BuildContext context) {
    final project = this.project;
    final chatListing = project == null ? null : _chatListing(context, project);
    return DetailsScaffold(
      images: project?.images ?? [?previewImage],
      heroTag: heroTag,
      status: status,
      errorMessage: errorMessage,
      onRetry: onRetry,
      favorite: favorite,
      onFavorite: project == null ? null : onFavorite,
      onShare: project == null ? null : onShare,
      galleryOverlay: galleryOverlay,
      cards: project == null ? null : _projectCards(context, project),
      bottomBar: project == null
          ? null
          : owner?.bottomBar ??
                bottomBar ??
                ProjectContactBar.forSeller(
                  project.seller,
                  title: project.title,
                  number: project.number,
                  listing: chatListing,
                ),
    );
  }

  static ChatListingRef _chatListing(BuildContext context, ProjectDetails project) => ProjectActions.chatListing(
    project,
    category: project.category.shortLabel(context.l10n),
    location: project.address,
  );

  List<Widget> _projectCards(BuildContext context, ProjectDetails project) {
    final rent = project.rent;
    final reason = project.saleReason;
    final owner = this.owner;
    return [
      if (owner != null)
        ...owner.panel
      else
        SellerCard(
          seller: project.seller,
          onChat: () => ProjectActions.chat(context, project.seller, listing: _chatListing(context, project)),
          onProfile: () => ProjectActions.openSellerProfile(context, project.seller),
        ),
      header ?? ProjectHeaderCard(project: project),
      ...afterHeader,
      if (project.stats.isNotEmpty) StatsCard(title: project.statsTitle, stats: project.stats),
      StatusCard(stage: project.stage, sharePercent: project.sharePercent),
      if (rent != null) RentCard(rent: rent, project: project),
      if (project.description.isNotEmpty) DescriptionCard(text: project.description),
      if (project.includes.isNotEmpty) IncludesCard(items: project.includes),
      if (reason != null && reason.isNotEmpty) SaleReasonCard(reason: reason),
      if (project.licenses.isNotEmpty) LicensesCard(licenses: project.licenses),
      if (project.documents.isNotEmpty)
        DocumentsCard(documents: project.documents, onOpen: (_) => context.showSnack(context.l10n.documentUnavailable)),
      LocationCard(
        address: project.address,
        onOpenMaps: () => ProjectActions.openMaps(
          context,
          address: project.address,
          latitude: project.latitude,
          longitude: project.longitude,
        ),
      ),
      if (owner == null) ReportAdButton(onTap: () => ProjectActions.report(context, onReport)),
    ];
  }
}

/// «الإبلاغ عن الإعلان» تحت آخر كرت.
class ReportAdButton extends StatelessWidget {
  const ReportAdButton({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(foregroundColor: AppColors.textMuted),
        child: Text(context.l10n.reportAd, style: AppTextStyles.caption.copyWith(color: AppColors.textMuted)),
      ),
    );
  }
}

/// الكروت بتطلع ورا بعض: أول 4 بالتتابع، والباقي تحت الشاشة فبيطلع مع بعض.
class _CardList extends StatelessWidget {
  const _CardList({required this.cards});

  final List<Widget> cards;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, card) in cards.indexed) ...[
          if (index > 0) const SizedBox(height: 16),
          EtmamFadeUpIn(
            delay: Duration(milliseconds: 60 * (index < 4 ? index : 4)),
            offset: 18,
            child: card,
          ),
        ],
      ],
    );
  }
}

class _CardsSkeleton extends StatelessWidget {
  const _CardsSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EtmamSkeleton(height: 74, radius: 20),
        SizedBox(height: 16),
        EtmamSkeleton(height: 263, radius: 20),
        SizedBox(height: 16),
        EtmamSkeleton(height: 217, radius: 20),
        SizedBox(height: 16),
        EtmamSkeleton(height: 207, radius: 20),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: Column(
        children: [
          Text(message, textAlign: TextAlign.center, style: AppTextStyles.bodyMd),
          TextButton(onPressed: onRetry, child: Text(context.l10n.retry)),
        ],
      ),
    );
  }
}
