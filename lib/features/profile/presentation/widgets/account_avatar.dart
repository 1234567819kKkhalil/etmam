import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:flutter/material.dart';

/// صورة المستخدم الدائرية ([ring]: إطار أبيض مع ظل، مثل ST01 و ST02).
class AccountAvatar extends StatelessWidget {
  const AccountAvatar({required this.url, super.key, this.size = 64, this.ring = false});

  final String? url;
  final double size;
  final bool ring;

  @override
  Widget build(BuildContext context) {
    final image = ClipOval(
      child: SizedBox.square(
        dimension: size,
        child: EtmamImage(url, placeholderIcon: AppIcons.user),
      ),
    );
    if (!ring) return image;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.lilac, width: 2),
        boxShadow: const [BoxShadow(color: AppColors.softShadow, blurRadius: 12, offset: Offset(0, 4))],
      ),
      child: image,
    );
  }
}
