import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/services/external_launcher.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:etmam/features/financing/presentation/cubit/financier_profile_cubit.dart';
import 'package:etmam/features/financing/presentation/widgets/financier_avatar.dart';
import 'package:etmam/features/financing/presentation/widgets/financing_header.dart';
import 'package:etmam/features/financing/presentation/widgets/financing_labels.dart';
import 'package:etmam/features/financing/presentation/widgets/financing_type_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// F03 · ملف ممول فرد / F04 · ملف شركة تمويل.
class FinancierProfilePage extends StatelessWidget {
  const FinancierProfilePage({super.key});

  Future<void> _whatsApp(BuildContext context, Financier financier) async {
    final l10n = context.l10n;
    final opened = await getIt<ExternalLauncher>().whatsApp(
      financier.phone,
      message: l10n.financingWhatsAppMessage(financier.name),
    );
    if (!opened && context.mounted) context.showSnack(l10n.whatsAppUnavailable, isError: true);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: BlocBuilder<FinancierProfileCubit, FinancierProfileState>(
        builder: (context, state) {
          final financier = state.financier;
          return Scaffold(
            backgroundColor: AppColors.scaffold,
            body: switch ((financier, state.status)) {
              (final Financier f, _) => _ProfileBody(financier: f),
              (null, LoadStatus.failure) => _ProfileError(
                message: state.errorMessage ?? context.l10n.genericError,
                onRetry: context.read<FinancierProfileCubit>().load,
              ),
              (null, _) => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
            },
            bottomNavigationBar: financier == null
                ? null
                : _ContactBar(
                    onChat: () => context.push(AppRoutes.chatWith(financier.userId)),
                    onWhatsApp: () => _whatsApp(context, financier),
                  ),
          );
        },
      ),
    );
  }
}

class _ProfileBody extends StatelessWidget {
  const _ProfileBody({required this.financier});

  final Financier financier;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ProfileHeader(financier: financier),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Reveal(order: 0, child: _InfoCard(financier: financier)),
                const SizedBox(height: 14),
                _Reveal(
                  order: 1,
                  child: Text(
                    l10n.adText,
                    style: AppTextStyles.bodyLg.copyWith(
                      color: AppColors.primaryInk,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _Reveal(order: 2, child: _AdCard(financier: financier)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// الهيدر البنفسجي: الصورة/اللوغو بالنص (Hero من الكرت)، الاسم، والجهة.
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.financier});

  final Financier financier;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return Container(
      padding: EdgeInsets.fromLTRB(24, top + 8, 24, 20),
      decoration: const BoxDecoration(
        color: AppColors.primaryDeep,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Column(
        children: [
          const Align(alignment: AlignmentDirectional.centerStart, child: HeaderBackButton()),
          FinancierAvatar(financier: financier, size: 88),
          const SizedBox(height: 8),
          Text(
            financier.name,
            textAlign: TextAlign.center,
            style: AppTextStyles.h2.copyWith(color: AppColors.white, height: 1.2),
          ),
          const SizedBox(height: 4),
          Text(
            financier.isCompany && financier.cities.isNotEmpty
                ? '${financier.title} · ${financier.cities.first}'
                : financier.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySm.copyWith(color: AppColors.white, height: 1.2),
          ),
        ],
      ),
    );
  }
}

/// كرت المعلومات: العنوان يمين رمادي، والقيمة يسار، وبينهم فواصل.
class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.financier});

  final Financier financier;

  @override
  Widget build(BuildContext context) {
    final rows = financier.infoRows(context.l10n);
    return _WhiteCard(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        children: [
          for (final (index, (label, value)) in rows.indexed) ...[
            if (index > 0) const Divider(height: 1, thickness: 1, color: Color(0xFFF0ECF6)),
            SizedBox(
              height: 33,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: AppTextStyles.bodySm.copyWith(color: AppColors.textTertiary, height: 1.2),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      // رقم الجوال بيضل من اليسار لليمين
                      textDirection: value.startsWith('+') ? TextDirection.ltr : null,
                      style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w500, height: 1.2),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// «نص الإعلان»: أنواع التمويل وبعدها النص كامل.
class _AdCard extends StatelessWidget {
  const _AdCard({required this.financier});

  final Financier financier;

  @override
  Widget build(BuildContext context) {
    return _WhiteCard(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [for (final type in financier.financingTypes) FinancingTypeChip(type, large: true)],
          ),
          const SizedBox(height: 14),
          SelectableText(financier.adText, style: AppTextStyles.bodySm.copyWith(height: 21 / 13)),
        ],
      ),
    );
  }
}

class _WhiteCard extends StatelessWidget {
  const _WhiteCard({required this.child, required this.padding});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderCard),
      ),
      child: child,
    );
  }
}

/// «تواصل عبر الشات» البنفسجي و«تواصل عبر واتساب» الأخضر.
class _ContactBar extends StatelessWidget {
  const _ContactBar({required this.onChat, required this.onWhatsApp});

  final VoidCallback onChat;
  final VoidCallback onWhatsApp;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      minimum: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
        child: Row(
          children: [
            Expanded(
              child: _ContactButton(
                label: l10n.contactViaChat,
                icon: AppIcons.chat,
                color: AppColors.primary,
                onTap: onChat,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _ContactButton(
                label: l10n.contactViaWhatsApp,
                icon: AppIcons.whatsapp,
                color: AppColors.whatsapp,
                onTap: onWhatsApp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactButton extends StatelessWidget {
  const _ContactButton({required this.label, required this.icon, required this.color, required this.onTap});

  final String label;
  final String icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      shape: const StadiumBorder(),
      child: InkWell(
        onTap: () {
          unawaited(HapticFeedback.lightImpact());
          onTap();
        },
        customBorder: const StadiumBorder(),
        child: SizedBox(
          height: 56,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppIcon(icon, size: 20, color: AppColors.white),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyMd.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileError extends StatelessWidget {
  const _ProfileError({required this.message, required this.onRetry});

  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const Align(alignment: AlignmentDirectional.centerStart, child: BackButton()),
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(message, textAlign: TextAlign.center, style: AppTextStyles.bodyMd),
                  TextButton(onPressed: onRetry, child: Text(context.l10n.retry)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// الكروت بتطلع ورا بعض بعد ما يفتح الملف.
class _Reveal extends StatelessWidget {
  const _Reveal({required this.order, required this.child});

  final int order;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final delay = 120 + order * 70;
    final total = 380 + delay;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(delay / total, 1, curve: Curves.easeOutCubic),
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(offset: Offset(0, 18 * (1 - value)), child: child),
      ),
      child: child,
    );
  }
}
