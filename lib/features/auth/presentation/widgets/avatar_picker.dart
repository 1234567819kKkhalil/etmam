import 'dart:io';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/dashed_border.dart';
import 'package:flutter/material.dart';

/// الصورة الشخصية: دائرة 84 منقّطة فاضية مع كاميرا، أو الصورة بإطار بنفسجي.
/// زر «+» البرتقالي تحت ع الطرف.
class AvatarPicker extends StatelessWidget {
  const AvatarPicker({required this.onTap, required this.title, required this.hint, super.key, this.imagePath});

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
                        : DashedBorder(
                            key: const ValueKey('empty'),
                            color: AppColors.primary,
                            circle: true,
                            child: Container(
                              width: _size,
                              height: _size,
                              alignment: Alignment.center,
                              decoration: const BoxDecoration(color: AppColors.primarySoft, shape: BoxShape.circle),
                              child: const AppIcon(AppIcons.camera, size: 28, color: AppColors.primary),
                            ),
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
            Text(
              title,
              style: AppTextStyles.bodySm.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(hint, style: AppTextStyles.tiny.copyWith(fontSize: 11.5, color: AppColors.textMuted)),
          ],
        ),
      ),
    );
  }
}
