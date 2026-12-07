import 'package:flutter/material.dart';

/// بيخلّي التطبيق كله ينرسم على عرض فيجما (390) ويتكبّر أو يتصغّر حسب عرض الجهاز.
/// النتيجة: كل الأرقام بالشاشات (padding، margin، أحجام الخطوط) بتضل نفس فيجما بالظبط
/// على كل الجوالات، بدون ما نلمس ولا شاشة.
///
/// كمان بيثبّت حجم النص، عشان إعداد «حجم الخط» بالجوال ما يكبّر النصوص فوق تصميم فيجما.
class DesignScale extends StatelessWidget {
  const DesignScale({required this.child, super.key});

  /// عرض فريمات فيجما.
  static const double designWidth = 390;

  /// حدود التكبير: الجوالات الصغيرة ما بتصغر أكتر من هيك، والتابلت ما بيكبر أكتر من هيك
  /// (بالتابلت بيضل في عرض زيادة والعناصر بتتمدد عليه بشكل طبيعي).
  static const double _minScale = 0.8;
  static const double _maxScale = 1.3;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final deviceSize = media.size;
    if (deviceSize.isEmpty) return child;

    final scale = (deviceSize.width / designWidth).clamp(_minScale, _maxScale);
    final logicalSize = deviceSize / scale;

    return MediaQuery(
      data: media.copyWith(
        size: logicalSize,
        devicePixelRatio: media.devicePixelRatio * scale,
        padding: media.padding / scale,
        viewPadding: media.viewPadding / scale,
        viewInsets: media.viewInsets / scale,
        systemGestureInsets: media.systemGestureInsets / scale,
        textScaler: TextScaler.noScaling,
      ),
      child: FittedBox(
        fit: BoxFit.fill,
        alignment: Alignment.topLeft,
        child: SizedBox.fromSize(size: logicalSize, child: child),
      ),
    );
  }
}
