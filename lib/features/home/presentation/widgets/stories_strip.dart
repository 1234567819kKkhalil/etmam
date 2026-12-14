import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/core/widgets/etmam_pressable.dart';
import 'package:etmam/features/home/domain/entities/story.dart';
import 'package:flutter/material.dart';

/// شريط القصص تحت الهيدر: «أضف قصتك» وبعدها القصص (اللي ما انشافت بحلقة متدرّجة).
class StoriesStrip extends StatelessWidget {
  const StoriesStrip({
    required this.groups,
    required this.onAddStory,
    required this.onOpenStory,
    super.key,
    this.myAvatarUrl,
  });

  final List<StoryGroup> groups;
  final String? myAvatarUrl;
  final VoidCallback onAddStory;
  final ValueChanged<int> onOpenStory;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 98,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsetsDirectional.only(start: 16, end: 16, top: 4),
        itemCount: groups.length + 1,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          if (index == 0) return _AddStory(avatarUrl: myAvatarUrl, onTap: onAddStory);
          final group = groups[index - 1];
          return _StaggeredIn(
            index: index,
            child: _StoryBubble(
              key: ValueKey(group.id),
              group: group,
              heroTag: storyHeroTag(group.id),
              onTap: () => onOpenStory(index - 1),
            ),
          );
        },
      ),
    );
  }

  /// نفس الـ Hero بالشريط وبعارض القصة.
  static String storyHeroTag(String groupId) => 'story-avatar-$groupId';
}

class _StoryBubble extends StatelessWidget {
  const _StoryBubble({required this.group, required this.heroTag, required this.onTap, super.key});

  final StoryGroup group;
  final String heroTag;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _StoryTile(
      label: group.ownerName,
      onTap: onTap,
      child: SizedBox.square(
        dimension: 68,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // الحلقة: اللي ما انشافت متدرّجة وبتلف ببطء، واللي انشافت رمادية ثابتة
            if (group.seen)
              const DecoratedBox(decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.storySeen))
            else
              const _SpinningRing(),
            Padding(
              padding: const EdgeInsets.all(3),
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                child: Hero(
                  tag: heroTag,
                  child: ClipOval(child: _Avatar(url: group.avatarUrl, name: group.ownerName)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// «أضف قصتك»: صورتي بإطار رمادي وزائد برتقالي.
class _AddStory extends StatelessWidget {
  const _AddStory({required this.onTap, this.avatarUrl});

  final String? avatarUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _StoryTile(
      label: context.l10n.addYourStory,
      labelWeight: FontWeight.w500,
      onTap: onTap,
      child: SizedBox(
        width: 68,
        height: 68,
        child: Stack(
          children: [
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.borderMuted, width: 1.5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(2.5),
                    child: ClipOval(
                      child: avatarUrl == null
                          ? const ColoredBox(
                              color: AppColors.primarySoft,
                              child: Center(child: AppIcon(AppIcons.user, size: 26, color: AppColors.primary)),
                            )
                          : EtmamImage(avatarUrl),
                    ),
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              start: 0,
              bottom: 0,
              child: Container(
                width: 22,
                height: 22,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.secondary,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 2),
                ),
                child: const AppIcon(AppIcons.plus, size: 12, color: AppColors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoryTile extends StatelessWidget {
  const _StoryTile({required this.label, required this.onTap, required this.child, this.labelWeight = FontWeight.w400});

  final String label;
  final VoidCallback onTap;
  final Widget child;
  final FontWeight labelWeight;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: EtmamPressable(
        onTap: onTap,
        pressedScale: 0.92,
        child: SizedBox(
          width: 68,
          child: Column(
            children: [
              child,
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: AppTextStyles.tiny.copyWith(fontWeight: labelWeight, height: 1.2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// صورة صاحب القصة، أو أول حرف من اسمه على تدرّج بنفسجي.
class _Avatar extends StatelessWidget {
  const _Avatar({required this.url, required this.name});

  final String? url;
  final String name;

  @override
  Widget build(BuildContext context) {
    if (url != null) return EtmamImage(url);
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
      child: Center(
        child: Text(
          name.characters.first,
          style: AppTextStyles.h2.copyWith(color: AppColors.white, fontSize: 20),
        ),
      ),
    );
  }
}

/// الدوائر بتدخل وحدة ورا التانية (fade + scale) أول ما تفتح الرئيسية.
class _StaggeredIn extends StatelessWidget {
  const _StaggeredIn({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final delay = (index * 60).clamp(0, 400);
    final total = 320 + delay;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(delay / total, 1, curve: Curves.easeOutBack),
      builder: (context, value, child) => Opacity(
        opacity: value.clamp(0.0, 1.0),
        child: Transform.scale(scale: 0.85 + 0.15 * value, child: child),
      ),
      child: child,
    );
  }
}

/// حلقة القصة الجديدة: التدرّج بيلف ببطء (لفّة كل 4 ثواني) عشان تلفت النظر.
class _SpinningRing extends StatefulWidget {
  const _SpinningRing();

  @override
  State<_SpinningRing> createState() => _SpinningRingState();
}

class _SpinningRingState extends State<_SpinningRing> with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(vsync: this, duration: const Duration(seconds: 4))
    ..repeat();

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _spin,
      child: const DecoratedBox(decoration: BoxDecoration(shape: BoxShape.circle, gradient: AppColors.storyRing)),
    );
  }
}
