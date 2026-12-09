import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// التوست الغامق من فيجما («مكونات · Toast»، SP09 و SP10):
/// مربع أيقونة بنفسجي 40، عنوان وسطر تحته، وزر شفاف اختياري («إلغاء»).
/// بيطلع من تحت فوق كل شي، وبيختفي لحاله بعد [duration].
void showEtmamToast(
  BuildContext context, {
  required String title,
  String? subtitle,
  String icon = AppIcons.check,
  Color iconColor = AppColors.verifiedBadge,
  String? actionLabel,
  VoidCallback? onAction,
  Duration duration = const Duration(seconds: 4),
}) {
  final overlay = Overlay.of(context, rootOverlay: true);
  _EtmamToastController.current?.dismiss();
  late final OverlayEntry entry;
  final controller = _EtmamToastController(() => entry.remove());
  entry = OverlayEntry(
    builder: (_) => _ToastHost(
      controller: controller,
      duration: duration,
      child: _Toast(
        title: title,
        subtitle: subtitle,
        icon: icon,
        iconColor: iconColor,
        actionLabel: actionLabel,
        onAction: onAction == null
            ? null
            : () {
                controller.dismiss();
                onAction();
              },
      ),
    ),
  );
  _EtmamToastController.current = controller;
  overlay.insert(entry);
}

/// بيتأكد إنه في توست واحد بس على الشاشة.
class _EtmamToastController {
  _EtmamToastController(this._remove);

  static _EtmamToastController? current;

  final VoidCallback _remove;
  VoidCallback? _hide;
  bool _removed = false;

  void dismiss() {
    if (_hide != null) {
      _hide!();
    } else {
      remove();
    }
  }

  void remove() {
    if (_removed) return;
    _removed = true;
    if (current == this) current = null;
    _remove();
  }
}

class _ToastHost extends StatefulWidget {
  const _ToastHost({required this.controller, required this.duration, required this.child});

  final _EtmamToastController controller;
  final Duration duration;
  final Widget child;

  @override
  State<_ToastHost> createState() => _ToastHostState();
}

class _ToastHostState extends State<_ToastHost> with SingleTickerProviderStateMixin {
  late final AnimationController _animation = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
    reverseDuration: const Duration(milliseconds: 200),
  );
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    widget.controller._hide = _hide;
    _animation.forward();
    _timer = Timer(widget.duration, _hide);
  }

  Future<void> _hide() async {
    _timer?.cancel();
    if (!mounted) return;
    await _animation.reverse();
    widget.controller.remove();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curve = CurvedAnimation(parent: _animation, curve: Curves.easeOutCubic);
    return Positioned(
      left: 16,
      right: 16,
      // فيجما: 40 فوق آخر الشاشة
      bottom: 40,
      child: FadeTransition(
        opacity: curve,
        child: SlideTransition(
          position: Tween(begin: const Offset(0, 0.6), end: Offset.zero).animate(curve),
          child: Dismissible(
            key: const ValueKey('etmam-toast'),
            direction: DismissDirection.down,
            onDismissed: (_) => widget.controller.remove(),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

class _Toast extends StatelessWidget {
  const _Toast({
    required this.title,
    required this.icon,
    required this.iconColor,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? subtitle;
  final String icon;

  /// مربع الأيقونة: بنفسجي (تم)، أو برتقالي (ST17 «أرسلنا رمز التحقق»).
  final Color iconColor;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Semantics(
        liveRegion: true,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.toast,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.white.withValues(alpha: 0.08)),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryDark.withValues(alpha: 0.30),
                blurRadius: 28,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: iconColor, borderRadius: BorderRadius.circular(14)),
                child: AppIcon(icon, size: 20, color: AppColors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.title.copyWith(fontSize: 14.5, color: AppColors.white),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.captionMedium.copyWith(color: AppColors.white.withValues(alpha: 0.6)),
                      ),
                    ],
                  ],
                ),
              ),
              if (actionLabel != null) ...[
                const SizedBox(width: 12),
                Material(
                  color: AppColors.white.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(999),
                  child: InkWell(
                    onTap: onAction,
                    borderRadius: BorderRadius.circular(999),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      child: Text(
                        actionLabel!,
                        style: AppTextStyles.labelMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
