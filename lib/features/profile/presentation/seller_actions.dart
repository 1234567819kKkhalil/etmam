import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/services/external_launcher.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/phone_formatter.dart';
import 'package:etmam/core/widgets/etmam_action_sheet.dart';
import 'package:etmam/core/widgets/etmam_result_dialog.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_feedback_cubits.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_profile_cubit.dart';
import 'package:etmam/features/profile/presentation/widgets/call_seller_sheet.dart';
import 'package:etmam/features/profile/presentation/widgets/rate_seller_sheet.dart';
import 'package:etmam/features/profile/presentation/widgets/report_seller_sheet.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_common.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_reviews_sheet.dart';
import 'package:etmam/features/profile/presentation/widgets/share_seller_sheet.dart';
import 'package:etmam/features/projects/presentation/project_actions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// كل أزرار بروفايل البائع: الشات، الواتساب، الاتصال (SP08–SP09)، المشاركة (SP05)،
/// التقييم (SP03–SP04)، الإبلاغ (SP06–SP07)، والمتابعة (SP10).
abstract final class SellerActions {
  static void chat(BuildContext context, SellerProfile profile) {
    if (!ProjectActions.requireLogin(context)) return;
    unawaited(context.push(AppRoutes.chatWith(profile.id)));
  }

  static Future<void> whatsApp(BuildContext context, SellerProfile profile) async {
    final opened = await getIt<ExternalLauncher>().whatsApp(profile.phone);
    if (!opened && context.mounted) context.showSnack(context.l10n.whatsAppUnavailable, isError: true);
  }

  /// SP08 · شيت الرقم، وبعده يا اتصال يا نسخ (SP09).
  static Future<void> call(BuildContext context, SellerProfile profile) async {
    final action = await showEtmamActionSheet<CallSheetAction>(
      context,
      builder: (_) => CallSellerSheet(profile: profile),
    );
    if (action == null || !context.mounted) return;
    switch (action) {
      case CallSheetAction.call:
        final opened = await getIt<ExternalLauncher>().call(profile.phone);
        if (!opened && context.mounted) context.showSnack(context.l10n.callUnavailable, isError: true);
      case CallSheetAction.copy:
        unawaited(HapticFeedback.selectionClick());
        await Clipboard.setData(ClipboardData(text: profile.phone));
        if (!context.mounted) return;
        showEtmamToast(
          context,
          title: context.l10n.numberCopied,
          subtitle: PhoneFormatter.display(profile.phone),
          icon: AppIcons.copy,
        );
    }
  }

  /// SP05.
  static Future<void> share(BuildContext context, SellerProfile profile) =>
      showEtmamActionSheet<void>(context, builder: (_) => ShareSellerSheet(profile: profile));

  /// SP10 · متابعة / إلغاء متابعة، مع توست فيه «إلغاء» بيرجّعها.
  static Future<void> toggleFollow(BuildContext context) async {
    if (!ProjectActions.requireLogin(context)) return;
    final cubit = context.read<SellerProfileCubit>();
    final name = cubit.state.profile?.name ?? '';
    unawaited(HapticFeedback.lightImpact());
    final ok = await cubit.toggleFollow();
    if (!context.mounted) return;
    final l10n = context.l10n;
    if (!ok) {
      context.showSnack(cubit.state.errorMessage ?? l10n.genericError, isError: true);
      return;
    }
    final following = cubit.state.isFollowing;
    showEtmamToast(
      context,
      title: following ? l10n.followingNow(name) : l10n.unfollowedSeller(name),
      subtitle: following ? l10n.followingNowBody : null,
      icon: following ? AppIcons.check : AppIcons.userPlus,
      actionLabel: l10n.undo,
      onAction: () => unawaited(cubit.toggleFollow()),
    );
  }

  /// SP03 ← SP04: الشيت، وبعد الإرسال ديالوج الشكر وتحديث التقييمات.
  static Future<void> rate(BuildContext context, SellerProfile profile) async {
    if (!ProjectActions.requireLogin(context)) return;
    final stars = await showEtmamActionSheet<int>(
      context,
      builder: (_) => BlocProvider(
        create: (_) => getIt<RateSellerCubit>(param1: profile.id, param2: profile.rateableDeal?.id),
        child: RateSellerSheet(profile: profile),
      ),
    );
    if (stars == null || !context.mounted) return;
    final l10n = context.l10n;
    final profileCubit = context.read<SellerProfileCubit>();
    unawaited(HapticFeedback.mediumImpact());
    await showEtmamResultDialog<void>(
      context,
      icon: AppIcons.check,
      title: l10n.ratingThanksTitle,
      extra: StarsRow(value: stars, size: 18, spacing: 4),
      body: l10n.ratingThanksBody,
      actionLabel: l10n.backToProfile,
    );
    await profileCubit.load();
  }

  /// SP06 ← SP07: الشيت، وبعد الإرسال ديالوج «وصل بلاغك» برقم البلاغ.
  static Future<void> report(BuildContext context, SellerProfile profile) =>
      reportUser(context, userId: profile.id, name: profile.name);

  /// نفس البلاغ لأي مستخدم (من بروفايل البائع، أو من قائمة الشات CH12 بعنوان «الإبلاغ عن المستخدم»).
  static Future<void> reportUser(BuildContext context, {required String userId, required String name, String? title}) async {
    if (!ProjectActions.requireLogin(context)) return;
    final reference = await showEtmamActionSheet<String>(
      context,
      builder: (_) => BlocProvider(
        create: (_) => getIt<ReportSellerCubit>(param1: userId),
        child: ReportSellerSheet(sellerName: name, title: title),
      ),
    );
    if (reference == null || !context.mounted) return;
    final l10n = context.l10n;
    unawaited(HapticFeedback.mediumImpact());
    await showEtmamResultDialog<void>(
      context,
      icon: AppIcons.shield,
      iconSize: 28,
      title: l10n.reportSentTitle,
      body: l10n.reportSentBody,
      belowBody: reference.isEmpty ? null : _ReportReference(reference: reference),
      actionLabel: l10n.done,
      linkLabel: l10n.trackMyReports,
      // «بلاغاتي» (ST18) بقسم الإعدادات، لسا ما انبنى
      onLink: () => context.showSnack(l10n.comingSoon),
    );
  }

  /// «عرض الكل» · كل التقييمات.
  static Future<void> allReviews(BuildContext context, SellerProfile profile) =>
      showEtmamActionSheet<void>(
        context,
        builder: (_) => BlocProvider(
          create: (_) {
            final cubit = getIt<SellerReviewsCubit>(param1: profile.id);
            unawaited(cubit.load());
            return cubit;
          },
          child: const SellerReviewsSheet(),
        ),
      );
}

/// «#R-20841 · رقم البلاغ» بالديالوج.
class _ReportReference extends StatelessWidget {
  const _ReportReference({required this.reference});

  final String reference;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(context.l10n.reportNumber, style: SellerText.muted),
          const SizedBox(width: 6),
          Text(
            '#$reference',
            textDirection: TextDirection.ltr,
            style: AppTextStyles.labelMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}
