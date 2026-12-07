import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// صورة من السيرفر (بكاش)، من الـ assets (الـ Fake data)، أو من الجهاز (صورة اختارها المستخدم).
class EtmamImage extends StatelessWidget {
  const EtmamImage(this.url, {super.key, this.fit = BoxFit.cover, this.placeholderIcon = AppIcons.store});

  final String? url;
  final BoxFit fit;

  /// الأيقونة اللي بتطلع إذا ما في صورة (مثل فيجما: متجر بالنص).
  final String placeholderIcon;

  @override
  Widget build(BuildContext context) {
    final source = url;
    final fallback = _Fallback(icon: placeholderIcon);
    if (source == null || source.isEmpty) return fallback;
    if (source.startsWith('assets/')) {
      return Image.asset(source, fit: fit, gaplessPlayback: true, errorBuilder: (_, _, _) => fallback);
    }
    if (!source.startsWith('http')) {
      return Image.file(File(source), fit: fit, gaplessPlayback: true, errorBuilder: (_, _, _) => fallback);
    }
    return CachedNetworkImage(
      imageUrl: source,
      fit: fit,
      fadeInDuration: const Duration(milliseconds: 250),
      placeholder: (_, _) => const ColoredBox(color: AppColors.surfaceSunken),
      errorWidget: (_, _, _) => fallback,
    );
  }

  /// للـ precache والـ backgrounds.
  static ImageProvider provider(String source) {
    if (source.startsWith('assets/')) return AssetImage(source);
    if (!source.startsWith('http')) return FileImage(File(source));
    return CachedNetworkImageProvider(source);
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback({required this.icon});

  final String icon;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.primarySoft,
      child: Center(child: AppIcon(icon, size: 36, color: AppColors.primary.withValues(alpha: 0.35))),
    );
  }
}
