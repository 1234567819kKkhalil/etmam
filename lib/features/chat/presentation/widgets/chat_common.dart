import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:flutter/material.dart';

/// نصوص الشات (أحجام وأوزان فيجما CH01–CH16).
abstract final class ChatText {
  static TextStyle get name => AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.ink);
  static TextStyle get muted => AppTextStyles.bodySm.copyWith(color: AppColors.textMuted);
  static TextStyle get meta => AppTextStyles.tiny.copyWith(fontSize: 10.5, color: AppColors.textMuted);
  static TextStyle get body => AppTextStyles.bodyMd.copyWith(color: AppColors.ink, height: 22 / 14);
}

/// صورة الطرف التاني: حلقة متدرّجة إذا في رسائل جديدة، ونقطة خضرا إذا متصل.
class ChatAvatar extends StatelessWidget {
  const ChatAvatar({
    required this.url,
    required this.size,
    super.key,
    this.ring = false,
    this.online = false,
    this.dotSize = 14,
    this.dotColor = AppColors.online,
  });

  final String? url;
  final double size;

  /// حلقة التدرّج (برتقالي ← بنفسجي) حوالين الصورة.
  final bool ring;
  final bool online;
  final double dotSize;

  /// أخضر بالقائمة، وبنفسجي بالتوب بار (فيجما CHD01).
  final Color dotColor;

  @override
  Widget build(BuildContext context) {
    final image = ClipOval(
      child: ColoredBox(
        color: AppColors.lavender,
        child: EtmamImage(url, placeholderIcon: AppIcons.user),
      ),
    );
    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: ring
                ? DecoratedBox(
                    decoration: const BoxDecoration(shape: BoxShape.circle, gradient: AppColors.storyRing),
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: DecoratedBox(
                        decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.white),
                        child: Padding(padding: const EdgeInsets.all(2), child: image),
                      ),
                    ),
                  )
                : image,
          ),
          if (online)
            PositionedDirectional(
              end: 0,
              bottom: 0,
              child: Container(
                width: dotSize,
                height: dotSize,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 2.5),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// دائرة رمادية فاتحة 40 بأيقونة 20 (رجوع، اتصال، المزيد).
class ChatCircleButton extends StatelessWidget {
  const ChatCircleButton({
    required this.icon,
    required this.onTap,
    required this.tooltip,
    super.key,
    this.size = 40,
    this.iconSize = 20,
    this.color = AppColors.surfaceSoft,
    this.iconColor = AppColors.ink,
  });

  final String icon;
  final VoidCallback? onTap;
  final String tooltip;
  final double size;
  final double iconSize;
  final Color color;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: color,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox.square(
            dimension: size,
            child: Center(
              child: AppIcon(
                icon,
                size: iconSize,
                color: onTap == null ? iconColor.withValues(alpha: 0.35) : iconColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// تلات نقاط بتنط («يكتب الآن» وفقاعة الكتابة).
class TypingDots extends StatefulWidget {
  const TypingDots({super.key, this.color = AppColors.verifiedBadge, this.size = 4});

  final Color color;
  final double size;

  @override
  State<TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<TypingDots> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  @override
  void initState() {
    super.initState();
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 3; i++) ...[
            if (i > 0) SizedBox(width: widget.size * 0.75),
            Opacity(opacity: _opacity(i), child: _dot()),
          ],
        ],
      ),
    );
  }

  /// كل نقطة بتضوي بدورها.
  double _opacity(int index) {
    final phase = (_controller.value * 3 - index) % 3;
    return phase < 1 ? 1 - phase * 0.65 : 0.35;
  }

  Widget _dot() => Container(
    width: widget.size,
    height: widget.size,
    decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle),
  );
}

/// خلفية المحادثة: لون فاتح ونقاط بنفسجية خفيفة كل 18.
class ChatDotsBackground extends StatelessWidget {
  const ChatDotsBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.chatBackground,
      child: CustomPaint(painter: const _DotsPainter(), child: child),
    );
  }
}

class _DotsPainter extends CustomPainter {
  const _DotsPainter();

  static const double _gap = 18;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.chatDots;
    for (var y = _gap / 2; y < size.height; y += _gap) {
      for (var x = _gap / 2; x < size.width; x += _gap) {
        canvas.drawCircle(Offset(x, y), 1.2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DotsPainter oldDelegate) => false;
}
