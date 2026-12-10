import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/features/onboarding/presentation/widgets/category_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

/// 02 · الواجهة الافتتاحية (فيجما 24:52).
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    void browse() => context.go(AppRoutes.home);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(AppIcons.logoMarkWhite, width: 32, height: 32),
                          const SizedBox(width: 10),
                          Text(l10n.appName, style: AppTextStyles.h3.copyWith(color: AppColors.white)),
                        ],
                      ),
                      const SizedBox(height: 40),
                      Row(
                        children: [
                          Expanded(
                            child: CategoryTile(
                              label: l10n.categorySaleProjects,
                              iconAsset: AppIcons.store,
                              onTap: browse,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CategoryTile(label: l10n.categoryRent, iconAsset: AppIcons.building, onTap: browse),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: CategoryTile(label: l10n.categoryAuction, iconAsset: AppIcons.gavel, onTap: browse),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CategoryTile(
                              label: l10n.categoryFinancing,
                              iconAsset: AppIcons.coins,
                              onTap: browse,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: CategoryTile(
                              label: l10n.welcomeAgencies,
                              iconAsset: AppIcons.truck,
                              onTap: browse,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CategoryTile(
                              label: l10n.welcomeSaudiIndustries,
                              iconAsset: AppIcons.factory,
                              onTap: browse,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      Text(l10n.welcomeTitle, style: AppTextStyles.h1.copyWith(color: AppColors.white)),
                      const SizedBox(height: 8),
                      Text(
                        l10n.welcomeSubtitle,
                        style: AppTextStyles.bodySm.copyWith(
                          color: AppColors.white.withValues(alpha: 0.72),
                          height: 22 / 13,
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          Expanded(
                            child: EtmamPillButton(
                              label: l10n.createAccount,
                              variant: EtmamPillVariant.secondary,
                              large: false,
                              onPressed: () => context.push(AppRoutes.accountType),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: EtmamPillButton(
                              label: l10n.login,
                              variant: EtmamPillVariant.white,
                              large: false,
                              onPressed: () => context.push(AppRoutes.login),
                            ),
                          ),
                        ],
                      ),
                      // فيجما 24:52: «تصفّح كزائر» 28 تحت الأزرار و70 فوق آخر الشاشة
                      const SizedBox(height: 28),
                      Center(
                        child: GestureDetector(
                          onTap: browse,
                          behavior: HitTestBehavior.opaque,
                          child: Text(
                            l10n.browseAsGuest,
                            style: AppTextStyles.bodySm.copyWith(color: AppColors.white.withValues(alpha: 0.72)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 70),
                    ],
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
