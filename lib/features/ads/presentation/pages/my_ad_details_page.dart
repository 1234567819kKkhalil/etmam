import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/utils/thousands_formatter.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/ads/domain/entities/my_ad.dart';
import 'package:etmam/features/ads/presentation/cubit/my_ads_cubit.dart';
import 'package:etmam/features/ads/presentation/my_ad_actions.dart';
import 'package:etmam/features/ads/presentation/my_ads_ui.dart';
import 'package:etmam/features/ads/presentation/widgets/owner_panels.dart';
import 'package:etmam/features/projects/presentation/pages/project_details_page.dart';
import 'package:etmam/features/projects/presentation/project_actions.dart';
import 'package:etmam/features/projects/presentation/widgets/project_details_scaffold.dart';
import 'package:etmam/features/rent/presentation/pages/rental_details_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// DL03-6 ← DL03-13 · صاحب الإعلان فاتح إعلانه من «إعلاناتي»: نفس صفحة التفاصيل،
/// بس بدل كرت البائع بانر الحالة والمفتاح والأزرار، وتحت «مشاركة».
class MyAdDetailsPage extends StatelessWidget {
  const MyAdDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyAdCubit, MyAd>(
      builder: (context, ad) {
        final owner = OwnerView(panel: _panel(context, ad), bottomBar: _bottomBar(context, ad));
        return ad.isRent
            ? RentalDetailsPage(owner: owner)
            : ProjectDetailsPage(owner: owner, sold: ad.status == MyAdStatus.closed);
      },
    );
  }

  String _sharePath(MyAd ad) => ad.isRent ? AppRoutes.rentalDetails(ad.id) : AppRoutes.projectDetails(ad.id);

  Widget _bottomBar(BuildContext context, MyAd ad) =>
      OwnerBottomBar(onShare: () => ProjectActions.share(context, _sharePath(ad)));

  List<Widget> _panel(BuildContext context, MyAd ad) {
    final l10n = context.l10n;
    final cubit = context.read<MyAdCubit>();
    String? error() => cubit.errorMessage;
    final stats = l10n.adStatsLine(
      ThousandsFormatter.format(ad.views),
      ThousandsFormatter.format(ad.chats),
      '${ad.number}',
    );

    Future<void> delete() async {
      final deleted = await MyAdActions.delete(context, run: cubit.delete, error: error);
      if (deleted && context.mounted) context.pop();
    }

    void edit() => showEtmamToast(context, title: l10n.comingSoon, icon: AppIcons.info);

    final deleteAction = (label: l10n.deleteAction, icon: AppIcons.trash, color: AppColors.expired, onTap: delete);
    final editAction = (label: l10n.editAd, icon: AppIcons.file, color: AppColors.primary, onTap: edit);

    return switch (ad.status) {
      // DL03-6 / DL03-7 / DL03-11
      MyAdStatus.active => [
        OwnerBanner(
          chip: '${l10n.adStatusActive} •',
          title: l10n.yourAdBanner(ad.typeLabel(l10n)),
          body: stats,
        ),
        OwnerToggleCard(
          title: ad.isRent ? l10n.toggleRentedTitle : l10n.toggleSoldTitle,
          body: ad.isRent ? l10n.toggleRentedBody : l10n.toggleSoldBody,
          value: false,
          onChanged: (_) => MyAdActions.markClosed(
            context,
            ad,
            run: () => cubit.setClosed(closed: true),
            error: error,
          ),
        ),
        OwnerActionRow(
          actions: [
            deleteAction,
            (
              label: l10n.pauseAd,
              icon: AppIcons.clock,
              color: AppColors.paused,
              onTap: () => MyAdActions.pause(context, run: () => cubit.setPaused(paused: true), error: error),
            ),
            editAction,
          ],
        ),
      ],
      // DL03-9 / DL03-12
      MyAdStatus.paused => [
        OwnerBanner(
          color: AppColors.paused,
          chip: l10n.adStatusPaused,
          title: l10n.pausedBannerTitle,
          body: l10n.pausedBannerBody,
        ),
        OwnerToggleCard(
          title: l10n.visibleToggleTitle,
          body: l10n.visibleToggleBody,
          value: false,
          onChanged: (_) => MyAdActions.reactivate(context, run: () => cubit.setPaused(paused: false), error: error),
        ),
        OwnerActionRow(actions: [deleteAction, editAction]),
      ],
      // DL03-8
      MyAdStatus.review => [
        OwnerBanner(
          gradient: const LinearGradient(colors: [AppColors.secondary, AppColors.secondaryDeep]),
          icon: AppIcons.clock,
          title: l10n.reviewBannerTitle,
          body: l10n.reviewBannerBody,
        ),
        const OwnerReviewSteps(),
        OwnerActionRow(actions: [deleteAction, editAction]),
      ],
      // DL03-10 / DL03-13
      MyAdStatus.closed => [
        OwnerBanner(
          color: AppColors.verifiedBadge,
          icon: AppIcons.check,
          title: ad.isRent ? l10n.rentedBannerTitle : l10n.soldBannerTitle,
          body: switch (ad.closedAt) {
            final closedAt? => ad.isRent
                ? l10n.rentedBannerBody(ArabicDate.long(closedAt))
                : l10n.soldBannerBody(ArabicDate.long(closedAt)),
            null => l10n.adClosedBody,
          },
        ),
        OwnerActionRow(
          actions: [
            deleteAction,
            (
              label: l10n.republishAd,
              icon: AppIcons.arrowUp,
              color: AppColors.primary,
              onTap: () => MyAdActions.republish(context, run: cubit.republish, error: error),
            ),
          ],
        ),
      ],
    };
  }
}
