import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/services/external_launcher.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/presentation/chat_ui.dart';
import 'package:etmam/features/chat/presentation/cubit/chat_media_cubit.dart';
import 'package:etmam/features/chat/presentation/widgets/chat_common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// CH06 · «الصور والروابط»: تابين، والصور بشبكة 3 (114 بزوايا 14 ومسافة 8) مقسّمة «هذا الأسبوع» و«أقدم».
class ChatMediaPage extends StatelessWidget {
  const ChatMediaPage({required this.userName, super.key});

  final String userName;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.scaffold,
        body: BlocBuilder<ChatMediaCubit, ChatMediaState>(
          builder: (context, state) {
            final cubit = context.read<ChatMediaCubit>();
            return Column(
              children: [
                Container(
                  color: AppColors.white,
                  padding: EdgeInsets.fromLTRB(16, MediaQuery.paddingOf(context).top + 6, 16, 14),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          ChatCircleButton(
                            icon: AppIcons.arrowBack,
                            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                            onTap: () => Navigator.of(context).maybePop(),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.mediaTitle,
                                  style: AppTextStyles.title.copyWith(fontSize: 17, color: AppColors.ink),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  l10n.withUser(userName),
                                  style: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _Tabs(
                        selected: state.tab,
                        photos: state.media.photos.length,
                        links: state.media.links.length,
                        onSelect: cubit.selectTab,
                      ),
                    ],
                  ),
                ),
                Expanded(child: _content(context, state)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _content(BuildContext context, ChatMediaState state) {
    final l10n = context.l10n;
    if (state.status == LoadStatus.loading) {
      return GridView.count(
        crossAxisCount: 3,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        children: List.generate(9, (_) => const EtmamSkeleton()),
      );
    }
    if (state.status == LoadStatus.failure) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? l10n.genericError, style: ChatText.muted),
            TextButton(onPressed: () => unawaited(context.read<ChatMediaCubit>().load()), child: Text(l10n.retry)),
          ],
        ),
      );
    }
    final media = state.media;
    final empty = state.tab == ChatMediaTab.photos ? media.photos.isEmpty : media.links.isEmpty;
    if (empty) {
      return Center(child: Text(l10n.noMedia, style: ChatText.muted));
    }
    return state.tab == ChatMediaTab.photos ? _PhotosGrid(photos: media.photos) : _LinksList(links: media.links);
  }
}

class _Tabs extends StatelessWidget {
  const _Tabs({required this.selected, required this.photos, required this.links, required this.onSelect});

  final ChatMediaTab selected;
  final int photos;
  final int links;
  final ValueChanged<ChatMediaTab> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          for (final (tab, label) in [
            (ChatMediaTab.photos, l10n.mediaPhotosTab(photos)),
            (ChatMediaTab.links, l10n.mediaLinksTab(links)),
          ])
            Expanded(
              child: Semantics(
                button: true,
                selected: tab == selected,
                child: GestureDetector(
                  onTap: () => onSelect(tab),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 38,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: tab == selected ? AppColors.white : null,
                      borderRadius: BorderRadius.circular(11),
                      boxShadow: tab == selected
                          ? const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8, offset: Offset(0, 2))]
                          : null,
                    ),
                    child: Text(
                      label,
                      style: AppTextStyles.labelMd.copyWith(
                        fontWeight: FontWeight.w700,
                        color: tab == selected ? AppColors.primary : AppColors.chipText,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// بيقسّم حسب الأسبوع: «هذا الأسبوع» وبعدين «أقدم».
List<(String, List<T>)> _sections<T>(BuildContext context, List<T> items, DateTime Function(T) date) {
  final l10n = context.l10n;
  final weekAgo = DateTime.now().subtract(const Duration(days: 7));
  final recent = items.where((item) => date(item).isAfter(weekAgo)).toList();
  final older = items.where((item) => !date(item).isAfter(weekAgo)).toList();
  return [if (recent.isNotEmpty) (l10n.thisWeek, recent), if (older.isNotEmpty) (l10n.earlier, older)];
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),
      child: Text(
        label,
        style: AppTextStyles.labelMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
      ),
    );
  }
}

class _PhotosGrid extends StatelessWidget {
  const _PhotosGrid({required this.photos});

  final List<ChatPhoto> photos;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        for (final (title, items) in _sections(context, photos, (photo) => photo.sentAt)) ...[
          SliverToBoxAdapter(child: _SectionTitle(title)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid.count(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: [for (final photo in items) _PhotoTile(photo: photo)],
            ),
          ),
        ],
        SliverToBoxAdapter(child: SizedBox(height: MediaQuery.paddingOf(context).bottom + 24)),
      ],
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({required this.photo});

  final ChatPhoto photo;

  void _open(BuildContext context) {
    unawaited(
      showDialog<void>(
        context: context,
        barrierColor: AppColors.shade.withValues(alpha: 0.92),
        builder: (context) => GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: InteractiveViewer(
            child: Center(
              child: EtmamImage(photo.url, fit: BoxFit.contain, placeholderIcon: AppIcons.image),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _open(context),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          fit: StackFit.expand,
          children: [
            EtmamImage(photo.url, placeholderIcon: AppIcons.image),
            if (photo.isVideo)
              Center(
                child: Container(
                  width: 34,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: AppColors.shade.withValues(alpha: 0.5), shape: BoxShape.circle),
                  child: const AppIcon(AppIcons.play, size: 14, color: AppColors.white),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _LinksList extends StatelessWidget {
  const _LinksList({required this.links});

  final List<ChatLink> links;

  Future<void> _open(BuildContext context, ChatLink link) async {
    final opened = await getIt<ExternalLauncher>().openUrl(link.url);
    if (!opened && context.mounted) context.showSnack(context.l10n.linkUnavailable, isError: true);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom + 24),
      children: [
        for (final (title, items) in _sections(context, links, (link) => link.sentAt)) ...[
          _SectionTitle(title),
          for (final link in items)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Material(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  onTap: () => unawaited(_open(context, link)),
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(12)),
                          child: const AppIcon(AppIcons.link, size: 20, color: AppColors.primary),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                link.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.labelMd.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.ink,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                link.url,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textDirection: TextDirection.ltr,
                                style: AppTextStyles.tiny.copyWith(color: AppColors.primaryVivid),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(ChatLabels.listTime(context.l10n, link.sentAt), style: ChatText.meta),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ],
    );
  }
}
