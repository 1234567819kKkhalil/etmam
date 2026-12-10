import 'dart:io';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/dashed_border.dart';
import 'package:flutter/material.dart';

/// الصورة الشخصية: دائرة 84 منقّطة فيها صورة شخص سعودي وهمي (مثال) وشريط كاميرا، أو الصورة بإطار بنفسجي.
/// زر «+» البرتقالي تحت ع الطرف.
class AvatarPicker extends StatelessWidget {
  const AvatarPicker({
    required this.onTap,
    required this.title,
    required this.hint,
    super.key,
    this.imagePath,
  });

  final String? imagePath;
  final String title;
  final String hint;
  final VoidCallback onTap;

  static const double _size = 84;

  @override
  Widget build(BuildContext context) {
    final hasImage = imagePath != null;

    return Semantics(
      button: true,
      label: title,
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            SizedBox(
              width: _size,
              height: _size,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: hasImage
                        ? Container(
                            key: ValueKey(imagePath),
                            width: _size,
                            height: _size,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.primary, width: 2.5),
                              image: DecorationImage(image: FileImage(File(imagePath!)), fit: BoxFit.cover),
                            ),
                          )
                        : const DashedBorder(
                            key: ValueKey('empty'),
                            color: AppColors.primary,
                            circle: true,
                            child: _PlaceholderPhoto(size: _size),
                          ),
                  ),
                  PositionedDirectional(
                    end: 0,
                    bottom: -2,
                    child: Container(
                      width: 28,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 2.5),
                      ),
                      child: const AppIcon(AppIcons.plus, size: 12, color: AppColors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(title, style: AppTextStyles.bodySm.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(hint, style: AppTextStyles.tiny.copyWith(fontSize: 11.5, color: AppColors.textMuted)),
          ],
        ),
      ),
    );
  }
}

/// صورة المثال جوا الدائرة الفاضية، وتحتها شريط بنفسجي شفاف بأيقونة الكاميرا.
class _PlaceholderPhoto extends StatelessWidget {
  const _PlaceholderPhoto({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Opacity(
              opacity: 0.85,
              child: Image.asset(
                AppImages.avatarPlaceholder,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const ColoredBox(color: AppColors.primarySoft),
              ),
            ),
            PositionedDirectional(
              start: 0,
              end: 0,
              bottom: 0,
              child: Container(
                height: size * 0.3,
                alignment: Alignment.center,
                color: AppColors.primary.withValues(alpha: 0.55),
                child: const AppIcon(AppIcons.camera, size: 14, color: AppColors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
