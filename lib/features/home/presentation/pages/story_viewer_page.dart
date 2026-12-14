import 'dart:async';
import 'dart:math' as math;

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/utils/time_ago.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/features/home/domain/entities/story.dart';
import 'package:etmam/features/home/presentation/widgets/listing_kind_ui.dart';
import 'package:etmam/features/home/presentation/widgets/stories_strip.dart';
import 'package:etmam/features/home/presentation/widgets/story_overlays.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class StoryViewerArgs {
  const StoryViewerArgs({required this.groups, required this.initialIndex});

  final List<StoryGroup> groups;
  final int initialIndex;
}

/// S01 · عرض الستوري: القصص بتتقلّب لحالها (5 ثواني)، بين الأشخاص بحركة مكعّب،
/// اضغط يسار/يمين للتالي/السابق، امسك للإيقاف، واسحب لتحت للإغلاق.
/// بترجع للرئيسية القصص اللي انشافت عشان حلقتها تصير رمادي.
class StoryViewerPage extends StatefulWidget {
  const StoryViewerPage({required this.args, super.key});

  final StoryViewerArgs args;

  @override
  State<StoryViewerPage> createState() => _StoryViewerPageState();
}

class _StoryViewerPageState extends State<StoryViewerPage> {
  late final PageController _pages = PageController(initialPage: widget.args.initialIndex);
  late int _current = widget.args.initialIndex;
  final Set<String> _seen = {};

  /// سحب الإغلاق لتحت (0..1).
  double _dismiss = 0;

  List<StoryGroup> get _groups => widget.args.groups;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _close() => context.pop(_seen);

  void _nextGroup() {
    if (_current >= _groups.length - 1) return _close();
    _pages.nextPage(duration: const Duration(milliseconds: 450), curve: Curves.easeInOutCubic);
  }

  void _previousGroup() {
    if (_current == 0) return;
    _pages.previousPage(duration: const Duration(milliseconds: 450), curve: Curves.easeInOutCubic);
  }

  void _onDragUpdate(DragUpdateDetails details) {
    final height = MediaQuery.sizeOf(context).height;
    setState(() => _dismiss = (_dismiss + details.delta.dy / height).clamp(0.0, 1.0));
  }

  void _onDragEnd(DragEndDetails details) {
    if (_dismiss > 0.18 || (details.primaryVelocity ?? 0) > 700) return _close();
    setState(() => _dismiss = 0);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _close();
        },
        child: Scaffold(
          backgroundColor: Colors.black.withValues(alpha: 1 - _dismiss),
          resizeToAvoidBottomInset: false,
          body: GestureDetector(
            onVerticalDragUpdate: _onDragUpdate,
            onVerticalDragEnd: _onDragEnd,
            child: AnimatedContainer(
              duration: _dismiss == 0 ? const Duration(milliseconds: 220) : Duration.zero,
              curve: Curves.easeOut,
              transform: Matrix4.identity()
                ..translateByDouble(0, _dismiss * MediaQuery.sizeOf(context).height * 0.6, 0, 1)
                ..scaleByDouble(1 - _dismiss * 0.25, 1 - _dismiss * 0.25, 1, 1),
              transformAlignment: Alignment.topCenter,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(_dismiss > 0 ? 28 : 0),
                child: PageView.builder(
                  controller: _pages,
                  itemCount: _groups.length,
                  onPageChanged: (index) => setState(() => _current = index),
                  itemBuilder: (context, index) => _CubeTransition(
                    controller: _pages,
                    index: index,
                    child: _StoryGroupView(
                      group: _groups[index],
                      active: index == _current && _dismiss == 0,
                      onFinished: _nextGroup,
                      onBeforeFirst: _previousGroup,
                      onSeen: () => _seen.add(_groups[index].id),
                      onClose: _close,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// حركة المكعّب بين قصص الأشخاص.
class _CubeTransition extends StatelessWidget {
  const _CubeTransition({required this.controller, required this.index, required this.child});

  final PageController controller;
  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return AnimatedBuilder(
      animation: controller,
      child: child,
      builder: (context, child) {
        final page = controller.hasClients && controller.position.haveDimensions
            ? controller.page ?? controller.initialPage.toDouble()
            : controller.initialPage.toDouble();
        final delta = (index - page).clamp(-1.0, 1.0);
        if (delta == 0) return child!;
        // بالعربي الصفحة الجاية بتيجي من اليسار
        final sign = rtl ? -1 : 1;
        return Transform(
          alignment: (delta * sign) > 0 ? Alignment.centerLeft : Alignment.centerRight,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..rotateY(delta * sign * math.pi / 2.6),
          child: child,
        );
      },
    );
  }
}

class _StoryGroupView extends StatefulWidget {
  const _StoryGroupView({
    required this.group,
    required this.active,
    required this.onFinished,
    required this.onBeforeFirst,
    required this.onSeen,
    required this.onClose,
  });

  final StoryGroup group;

  /// الصفحة الظاهرة هلّق (التانية واقفة).
  final bool active;
  final VoidCallback onFinished;
  final VoidCallback onBeforeFirst;
  final VoidCallback onSeen;
  final VoidCallback onClose;

  @override
  State<_StoryGroupView> createState() => _StoryGroupViewState();
}

class _StoryGroupViewState extends State<_StoryGroupView> with SingleTickerProviderStateMixin {
  static const Duration _itemDuration = Duration(seconds: 5);

  late final AnimationController _progress = AnimationController(vsync: this, duration: _itemDuration)
    ..addStatusListener(_onStatus);

  int _item = 0;

  /// ماسك الشاشة: بنخبّي كل إشي غير الصورة.
  bool _holding = false;

  /// كاتب رد أو فاتح شاشة تانية.
  bool _paused = false;

  bool _liked = false;

  List<StoryItem> get _items => widget.group.items;
  StoryItem get _story => _items[_item];

  @override
  void initState() {
    super.initState();
    if (widget.active) _play();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _precacheNext();
  }

  @override
  void didUpdateWidget(_StoryGroupView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !oldWidget.active) _play();
    if (!widget.active && oldWidget.active) _progress.stop();
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  void _play() {
    if (_item == _items.length - 1) widget.onSeen();
    _progress.forward();
  }

  void _onStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) _next();
  }

  void _next() {
    if (_item >= _items.length - 1) return widget.onFinished();
    setState(() => _item++);
    _progress.value = 0;
    _precacheNext();
    _play();
  }

  void _previous() {
    if (_item == 0) {
      if (_progress.value < 0.15) return widget.onBeforeFirst();
      _progress.value = 0;
      return _play();
    }
    setState(() => _item--);
    _progress.value = 0;
    _play();
  }

  void _precacheNext() {
    if (_item + 1 < _items.length) {
      unawaited(precacheImage(EtmamImage.provider(_items[_item + 1].imageUrl), context));
    }
  }

  /// كاتب رد أو فاتح شاشة تانية: وقّف العدّاد.
  void _pause() {
    setState(() => _paused = true);
    _progress.stop();
  }

  void _resume() {
    setState(() => _paused = false);
    if (widget.active && !_holding) _play();
  }

  void _onTapUp(TapUpDetails details) {
    if (_paused) {
      FocusScope.of(context).unfocus();
      return _resume();
    }
    final width = MediaQuery.sizeOf(context).width;
    final tappedLeft = details.globalPosition.dx < width / 2;
    // بالعربي: اليسار = التالي، اليمين = السابق
    final forward = Directionality.of(context) == TextDirection.rtl ? tappedLeft : !tappedLeft;
    if (forward) {
      _next();
    } else {
      _previous();
    }
  }

  void _hold() {
    setState(() => _holding = true);
    _progress.stop();
  }

  void _release() {
    setState(() => _holding = false);
    if (!_paused) _play();
  }

  void _toggleLike() {
    unawaited(HapticFeedback.lightImpact());
    setState(() => _liked = !_liked);
  }

  Future<void> _openListing(StoryListing listing) async {
    _pause();
    await context.push(listing.kind.detailsRoute(listing.id));
    if (mounted) _resume();
  }

  Future<void> _openMore() async {
    _pause();
    final l10n = context.l10n;
    final message = await showEtmamBottomSheet<String>(
      context,
      title: widget.group.ownerName,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const AppIcon(AppIcons.info, size: 22, color: AppColors.error),
            title: Text(l10n.storyReport),
            onTap: () => Navigator.of(context).pop(l10n.storyReported),
          ),
          ListTile(
            leading: const AppIcon(AppIcons.bell, size: 22),
            title: Text(l10n.storyMute),
            onTap: () => Navigator.of(context).pop(l10n.storyMuted(widget.group.ownerName)),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (message != null) context.showSnack(message);
    _resume();
  }

  void _sendReply(String text) {
    if (text.trim().isEmpty) return;
    FocusScope.of(context).unfocus();
    context.showSnack(context.l10n.storyReplySent);
    _resume();
  }

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    final story = _story;
    final showChrome = !_holding;

    return Stack(
      fit: StackFit.expand,
      children: [
        // الصورة (بتتبدّل بـ fade وتكبير خفيف بين القصص، وبتقرّب ببطء طول مدة القصة)
        GestureDetector(
          onTapUp: _onTapUp,
          onLongPressStart: (_) => _hold(),
          onLongPressEnd: (_) => _release(),
          child: ClipRect(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 320),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 1.04, end: 1).animate(
                    CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
                  ),
                  child: child,
                ),
              ),
              child: AnimatedBuilder(
                key: ValueKey(story.id),
                animation: _progress,
                builder: (context, child) => Transform.scale(scale: 1 + 0.06 * _progress.value, child: child),
                child: SizedBox.expand(child: EtmamImage(story.imageUrl)),
              ),
            ),
          ),
        ),
        // ظل فوق وتحت (فيجما: 65% و 85%)
        const IgnorePointer(child: StoryShades()),
        AnimatedOpacity(
          opacity: showChrome ? 1 : 0,
          duration: const Duration(milliseconds: 200),
          child: IgnorePointer(
            ignoring: !showChrome,
            child: Stack(
              children: [
                Positioned(
                  top: padding.top + 2,
                  left: 12,
                  right: 12,
                  child: AnimatedBuilder(
                    animation: _progress,
                    builder: (context, _) =>
                        StoryProgressBars(count: _items.length, current: _item, progress: _progress.value),
                  ),
                ),
                Positioned(
                  top: padding.top + 18,
                  left: 20,
                  right: 20,
                  child: StoryHeader(
                    heroTag: StoriesStrip.storyHeroTag(widget.group.id),
                    avatarUrl: widget.group.avatarUrl,
                    name: widget.group.ownerName,
                    subtitle: [TimeAgo.format(story.createdAt), ?story.city].join(' · '),
                    onClose: widget.onClose,
                    onMore: _openMore,
                  ),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: (keyboard > 0 ? keyboard : padding.bottom) + 12,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (story.linkedListing != null && keyboard == 0) ...[
                        StoryListingCard(
                          key: ValueKey(story.linkedListing!.id),
                          listing: story.linkedListing!,
                          onOpen: () => _openListing(story.linkedListing!),
                        ),
                        const SizedBox(height: 28),
                      ],
                      StoryReplyBar(
                        liked: _liked,
                        onLike: _toggleLike,
                        onFocus: _pause,
                        onSend: _sendReply,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
