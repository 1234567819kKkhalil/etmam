import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/presentation/cubit/add_story_cubit.dart';
import 'package:etmam/features/home/presentation/cubit/add_story_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// S02 · إضافة ستوري: معاينة الصورة، أدوات (نص، ملصق، ربط إعلان، موسيقى)،
/// صور «من المعرض»، و«نشر الآن». بترجع true لما تنتشر.
class AddStoryPage extends StatefulWidget {
  const AddStoryPage({super.key});

  @override
  State<AddStoryPage> createState() => _AddStoryPageState();
}

class _AddStoryPageState extends State<AddStoryPage> {
  /// مكان الملصقات على المعاينة (بتنسحب بالإصبع).
  Offset _captionOffset = Offset.zero;
  Offset _stickerOffset = const Offset(0, 120);

  AddStoryCubit get _cubit => context.read<AddStoryCubit>();

  static const List<String> _stickers = ['🔥', '⭐', '💰', '🎉', '📍', '🏷️', '✅', '❤️', '👏', '🚀', '☕', '🍽️'];

  Future<void> _editCaption() async {
    final text = await showEtmamBottomSheet<String>(
      context,
      title: context.l10n.storyAddText,
      child: _CaptionEditor(initial: _cubit.state.caption),
    );
    if (text != null) _cubit.setCaption(text);
  }

  Future<void> _pickSticker() async {
    final sticker = await showEtmamBottomSheet<String>(
      context,
      title: context.l10n.storySticker,
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final emoji in _stickers)
            InkWell(
              onTap: () => Navigator.of(context).pop(emoji),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(16)),
                child: Text(emoji, style: const TextStyle(fontSize: 28)),
              ),
            ),
        ],
      ),
    );
    if (sticker != null) _cubit.setSticker(sticker);
  }

  Future<void> _linkListing() async {
    final l10n = context.l10n;
    unawaited(_cubit.loadMyListings());
    final result = await showEtmamBottomSheet<({Listing? listing})>(
      context,
      title: l10n.storyLinkListing,
      subtitle: l10n.storyLinkListingHint,
      child: BlocProvider.value(
        value: _cubit,
        child: BlocBuilder<AddStoryCubit, AddStoryState>(
          builder: (context, state) {
            final listings = state.myListings;
            if (listings == null) {
              return const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator(color: AppColors.primary)),
              );
            }
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final listing in listings)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    onTap: () => Navigator.of(context).pop((listing: listing)),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox.square(dimension: 44, child: EtmamImage(listing.imageUrl)),
                    ),
                    title: Text(listing.title, style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700)),
                    subtitle: listing.price == null
                        ? null
                        : Text(CurrencyFormatter.format(listing.price!, listing.country), style: AppTextStyles.caption),
                    trailing: state.linkedListing?.id == listing.id
                        ? const AppIcon(AppIcons.check, size: 20, color: AppColors.primary)
                        : null,
                  ),
                if (state.linkedListing != null)
                  TextButton(
                    onPressed: () => Navigator.of(context).pop((listing: null)),
                    child: Text(l10n.storyUnlinkListing, style: const TextStyle(color: AppColors.error)),
                  ),
              ],
            );
          },
        ),
      ),
    );
    if (result != null) _cubit.linkListing(result.listing);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final padding = MediaQuery.paddingOf(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: BlocConsumer<AddStoryCubit, AddStoryState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == AddStoryStatus.published) context.pop(true);
          if (state.status == AddStoryStatus.failure) {
            context.showSnack(state.errorMessage ?? l10n.genericError, isError: true);
          }
        },
        builder: (context, state) => Scaffold(
          backgroundColor: AppColors.primaryDeep,
          resizeToAvoidBottomInset: false,
          body: Padding(
            padding: EdgeInsets.only(top: padding.top + 10, bottom: padding.bottom + 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: _Preview(
                      state: state,
                      captionOffset: _captionOffset,
                      stickerOffset: _stickerOffset,
                      onMoveCaption: (delta) => setState(() => _captionOffset += delta),
                      onMoveSticker: (delta) => setState(() => _stickerOffset += delta),
                      onClose: () => context.pop(false),
                      onText: _editCaption,
                      onSticker: _pickSticker,
                      onLink: _linkListing,
                      onMusic: () => context.showSnack(l10n.comingSoon),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    l10n.storyFromGallery,
                    style: AppTextStyles.captionMedium.copyWith(color: AppColors.white.withValues(alpha: 0.7)),
                  ),
                ),
                const SizedBox(height: 8),
                _GalleryStrip(
                  state: state,
                  onSelect: _cubit.select,
                  onAdd: _cubit.addImage,
                  onRemove: _cubit.removeImage,
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 17,
                        child: _PublishButton(
                          label: l10n.storyPublishNow,
                          background: AppColors.secondary,
                          foreground: AppColors.white,
                          loading: state.isPublishing,
                          onTap: _cubit.publish,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 16,
                        child: _PublishButton(
                          label: l10n.storyPublishToStory,
                          background: AppColors.white,
                          foreground: AppColors.primaryInk,
                          onTap: state.isPublishing ? null : _cubit.publish,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview({
    required this.state,
    required this.captionOffset,
    required this.stickerOffset,
    required this.onMoveCaption,
    required this.onMoveSticker,
    required this.onClose,
    required this.onText,
    required this.onSticker,
    required this.onLink,
    required this.onMusic,
  });

  final AddStoryState state;
  final Offset captionOffset;
  final Offset stickerOffset;
  final ValueChanged<Offset> onMoveCaption;
  final ValueChanged<Offset> onMoveSticker;
  final VoidCallback onClose;
  final VoidCallback onText;
  final VoidCallback onSticker;
  final VoidCallback onLink;
  final VoidCallback onMusic;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final caption = state.caption;
    final sticker = state.sticker;
    final linked = state.linkedListing;

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: SizedBox.expand(key: ValueKey(state.currentImage), child: EtmamImage(state.currentImage)),
          ),
          if (caption != null)
            Center(
              child: _Draggable(
                offset: captionOffset,
                onMove: onMoveCaption,
                onTap: onText,
                child: Transform.rotate(
                  angle: -0.052,
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 260),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 16)],
                    ),
                    child: Text(
                      caption,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.title.copyWith(color: AppColors.primaryInk, fontSize: 17, height: 1.2),
                    ),
                  ),
                ),
              ),
            ),
          if (sticker != null)
            Center(
              child: _Draggable(
                offset: stickerOffset,
                onMove: onMoveSticker,
                onTap: onSticker,
                child: Text(sticker, style: const TextStyle(fontSize: 64)),
              ),
            ),
          PositionedDirectional(
            end: 16,
            top: 16,
            child: _GlassCircle(size: 36, label: l10n.close, onTap: onClose, child: const _Glyph('✕', size: 15)),
          ),
          PositionedDirectional(
            start: 16,
            top: 16,
            child: Column(
              children: [
                _GlassCircle(label: l10n.storyAddText, onTap: onText, child: const _Glyph('Aa')),
                const SizedBox(height: 14),
                _GlassCircle(label: l10n.storySticker, onTap: onSticker, child: const _Glyph('☺')),
                const SizedBox(height: 14),
                _GlassCircle(
                  label: l10n.storyLinkListing,
                  onTap: onLink,
                  highlighted: linked != null,
                  child: const _Glyph('🔗'),
                ),
                const SizedBox(height: 14),
                _GlassCircle(label: l10n.storyMusic, onTap: onMusic, child: const _Glyph('♫')),
              ],
            ),
          ),
          if (linked != null)
            Positioned(
              left: 40,
              right: 40,
              bottom: 36,
              child: _LinkedListing(listing: linked, onTap: onLink),
            ),
        ],
      ),
    );
  }
}

/// حقل نص الملصق (إله controller خاص فيه بيتسكّر مع النافذة).
class _CaptionEditor extends StatefulWidget {
  const _CaptionEditor({this.initial});

  final String? initial;

  @override
  State<_CaptionEditor> createState() => _CaptionEditorState();
}

class _CaptionEditorState extends State<_CaptionEditor> {
  late final TextEditingController _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 40,
        textInputAction: TextInputAction.done,
        style: AppTextStyles.title.copyWith(color: AppColors.primaryInk),
        decoration: InputDecoration(hintText: context.l10n.storyTextHint),
        onSubmitted: (value) => Navigator.of(context).pop(value),
      ),
    );
  }
}

/// ملصق بينسحب بالإصبع (وبنضغطة بيتعدّل).
class _Draggable extends StatelessWidget {
  const _Draggable({required this.offset, required this.onMove, required this.onTap, required this.child});

  final Offset offset;
  final ValueChanged<Offset> onMove;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: offset,
      child: GestureDetector(
        onPanUpdate: (details) => onMove(details.delta),
        onTap: onTap,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.6, end: 1),
          duration: const Duration(milliseconds: 380),
          curve: Curves.easeOutBack,
          builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
          child: child,
        ),
      ),
    );
  }
}

class _GlassCircle extends StatelessWidget {
  const _GlassCircle({
    required this.label,
    required this.onTap,
    required this.child,
    this.size = 44,
    this.highlighted = false,
  });

  final String label;
  final VoidCallback onTap;
  final Widget child;
  final double size;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: highlighted ? AppColors.secondary : AppColors.white.withValues(alpha: 0.25),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: size,
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}

class _Glyph extends StatelessWidget {
  const _Glyph(this.text, {this.size = 16});

  final String text;
  final double size;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: AppTextStyles.title.copyWith(color: AppColors.white, fontSize: size, height: 1),
  );
}

/// «مرتبطة بإعلان: …» زجاجي فوق الصورة.
class _LinkedListing extends StatelessWidget {
  const _LinkedListing({required this.listing, required this.onTap});

  final Listing listing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final price = listing.price;
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.white.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox.square(dimension: 40, child: EtmamImage(listing.imageUrl)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.storyLinkedTo(listing.title),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.caption.copyWith(
                          fontSize: 12.5,
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                      if (price != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          CurrencyFormatter.format(price, listing.country),
                          style: AppTextStyles.tiny.copyWith(
                            color: AppColors.white.withValues(alpha: 0.85),
                            height: 1.2,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// «من المعرض»: الصور المختارة (المختارة بإطار برتقالي) وزر + لصورة جديدة.
class _GalleryStrip extends StatelessWidget {
  const _GalleryStrip({required this.state, required this.onSelect, required this.onAdd, required this.onRemove});

  final AddStoryState state;
  final ValueChanged<int> onSelect;
  final VoidCallback onAdd;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    final canAdd = state.imagePaths.length < AddStoryCubit.maxImages;
    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: state.imagePaths.length + (canAdd ? 1 : 0),
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == state.imagePaths.length) {
            return Semantics(
              button: true,
              label: context.l10n.storyAddImage,
              child: InkWell(
                onTap: onAdd,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.white.withValues(alpha: 0.3)),
                  ),
                  child: const AppIcon(AppIcons.plus, size: 20, color: AppColors.white),
                ),
              ),
            );
          }
          final selected = index == state.selected;
          return GestureDetector(
            onTap: () => onSelect(index),
            onLongPress: () => onRemove(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: selected ? AppColors.secondary : Colors.transparent, width: 2.5),
              ),
              child: ClipRRect(borderRadius: BorderRadius.circular(9.5), child: EtmamImage(state.imagePaths[index])),
            ),
          );
        },
      ),
    );
  }
}

class _PublishButton extends StatelessWidget {
  const _PublishButton({
    required this.label,
    required this.background,
    required this.foreground,
    required this.onTap,
    this.loading = false,
  });

  final String label;
  final Color background;
  final Color foreground;
  final VoidCallback? onTap;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: FilledButton(
        onPressed: loading ? null : onTap,
        style: FilledButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          disabledBackgroundColor: background.withValues(alpha: 0.7),
          shape: const StadiumBorder(),
          textStyle: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700),
        ),
        child: loading
            ? SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2, color: foreground))
            : Text(label),
      ),
    );
  }
}
