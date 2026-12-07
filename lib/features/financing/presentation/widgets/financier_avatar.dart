import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// صورة الممول: دائرة للفرد، ومربع بزوايا (28%) للشركة. بدون صورة بيطلع أول حرف على تدرّج.
/// وشارة التوثيق البنفسجية تحت عالطرف.
class FinancierAvatar extends StatelessWidget {
  const FinancierAvatar({required this.financier, required this.size, super.key});

  final Financier financier;

  /// 48 بالكرت، 88 بالملف.
  final double size;

  /// تدرّجات اللوغو من فيجما (F02).
  static const List<List<Color>> _gradients = [
    [Color(0xFF2A0759), Color(0xFF6B1FC4)],
    [AppColors.secondary, Color(0xFFFFA06E)],
    [Color(0xFF3B0F6B), Color(0xFF601FA5)],
    [Color(0xFF541D8F), Color(0xFF893FD8)],
  ];

  static String heroTag(String id) => 'financier-avatar-$id';

  @override
  Widget build(BuildContext context) {
    final radius = financier.isCompany ? BorderRadius.circular(size * 0.28) : BorderRadius.circular(size / 2);
    final badge = size >= 80 ? 28.0 : 20.0;

    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Hero(
              tag: heroTag(financier.id),
              child: ClipRRect(borderRadius: radius, child: _image()),
            ),
          ),
          if (financier.verified)
            PositionedDirectional(
              end: size >= 80 ? 2 : -2,
              bottom: size >= 80 ? 0 : -2,
              child: Container(
                width: badge,
                height: badge,
                padding: EdgeInsets.all(badge * 0.08),
                decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                child: SvgPicture.asset(AppIcons.verified),
              ),
            ),
        ],
      ),
    );
  }

  Widget _image() {
    if (financier.avatarUrl != null) return EtmamImage(financier.avatarUrl, placeholderIcon: AppIcons.user);
    final colors = _gradients[financier.id.hashCode.abs() % _gradients.length];
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Center(
        child: Text(
          financier.name.characters.first,
          style: AppTextStyles.h1.copyWith(color: AppColors.white, fontSize: size * 0.4, height: 1),
        ),
      ),
    );
  }
}
