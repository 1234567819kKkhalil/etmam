import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/presentation/account_type_ui.dart';
import 'package:etmam/features/auth/presentation/widgets/account_type_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

/// 03B · اختيار نوع الحساب (ستايل 2 · فيجما 834:6818 / 834:6886).
/// الاختيار حالة واجهة بس، فما بيحتاج Cubit.
class AccountTypePage extends StatefulWidget {
  const AccountTypePage({super.key});

  @override
  State<AccountTypePage> createState() => _AccountTypePageState();
}

class _AccountTypePageState extends State<AccountTypePage> {
  AccountType? _selected;

  static const Color _background = Color(0xFFFAF9FE);
  static const Color _glow = Color(0xFFEDE5FC);

  Future<void> _continue() async {
    final type = _selected;
    if (type == null) return;
    switch (type) {
      case AccountType.visitor:
        context.go(AppRoutes.home);
      case AccountType.sellerBuyer:
      case AccountType.financier:
        await context.push(AppRoutes.registerFor(type.apiValue));
      case AccountType.saudiFactory:
        await context.push(AppRoutes.registerBusinessFor(BusinessKind.factory.apiValue));
      case AccountType.business:
        final kind = await _pickBusinessKind();
        if (kind != null && mounted) await context.push(AppRoutes.registerBusinessFor(kind.apiValue));
    }
  }

  Future<BusinessKind?> _pickBusinessKind() {
    final l10n = context.l10n;
    const kinds = [BusinessKind.agency, BusinessKind.distributor, BusinessKind.products];
    return showEtmamBottomSheet<BusinessKind>(
      context,
      title: l10n.businessKindTitle,
      subtitle: l10n.businessKindSubtitle,
      child: Builder(
        builder: (sheetContext) => Column(
          children: [
            for (final kind in kinds) ...[
              AccountTypeCard(
                title: kind.title(l10n),
                description: kind.description(l10n),
                iconAsset: kind.icon,
                selected: false,
                onTap: () => Navigator.of(sheetContext).pop(kind),
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: _background,
        body: Stack(
          children: [
            const _TopGlow(),
            SafeArea(
              bottom: false,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 6, AppSizes.screenPadding, 24),
                children: [
                  _Header(stepLabel: l10n.stepOf(2, 4), progress: 0.5),
                  const SizedBox(height: 24),
                  // فيجما 834:6886: صندوق العنوان 40 والوصف 22، وبعدهم 32 للكروت
                  SizedBox(
                    height: 40,
                    child: Align(
                      alignment: AlignmentDirectional.topStart,
                      child: Text(l10n.accountTypeTitle, style: AppTextStyles.h2),
                    ),
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    height: 22,
                    child: Text(
                      l10n.accountTypeSubtitle,
                      style: AppTextStyles.caption.copyWith(fontSize: 12.5, color: AppColors.textMuted),
                    ),
                  ),
                  const SizedBox(height: 32),
                  for (final type in AccountType.values) ...[
                    AccountTypeCard(
                      title: type.title(l10n),
                      description: type.description(l10n),
                      iconAsset: type.icon,
                      badge: type.isRecommended ? l10n.accountTypeRecommended : null,
                      selected: _selected == type,
                      onTap: () {
                        unawaited(HapticFeedback.selectionClick());
                        setState(() => _selected = type);
                      },
                    ),
                    const SizedBox(height: 14),
                  ],
                  const SizedBox(height: 4),
                  _InfoNote(text: l10n.accountTypeChangeLater),
                ],
              ),
            ),
          ],
        ),
        // فيجما: الزر 22 فوق آخر الشاشة، أو فوق شريط النظام إذا كان أعلى
        bottomNavigationBar: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            8,
            AppSizes.screenPadding,
            math.max(22, MediaQuery.paddingOf(context).bottom + 8).toDouble(),
          ),
          child: EtmamPillButton(
            label: l10n.continueAction,
            labelStyle: AppTextStyles.bodyLg.copyWith(fontSize: 15.5, fontWeight: FontWeight.w700),
            onPressed: _selected == null ? null : _continue,
          ),
        ),
      ),
    );
  }
}

/// زر الرجوع الدائري + شريط التقدم + «2 / 4».
class _Header extends StatelessWidget {
  const _Header({required this.stepLabel, required this.progress});

  final String stepLabel;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Semantics(
          button: true,
          label: MaterialLocalizations.of(context).backButtonTooltip,
          child: GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            child: Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.10),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const AppIcon(AppIcons.arrowBack, size: 18, color: AppColors.textPrimary),
            ),
          ),
        ),
        const SizedBox(width: 28),
        Text(
          stepLabel,
          textDirection: TextDirection.ltr,
          style: AppTextStyles.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: Container(
              height: 6,
              color: const Color(0xFFE5E0F2),
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: progress,
                heightFactor: 1,
                child: const DecoratedBox(decoration: BoxDecoration(gradient: AppColors.primaryGradient)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _InfoNote extends StatelessWidget {
  const _InfoNote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
            child: Text(
              'i',
              style: AppTextStyles.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700, height: 1),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: AppTextStyles.captionMedium.copyWith(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }
}

/// التوهّج فوق: تدرّج بنفسجي فاتح + دائرتين ضبابيتين (بنفسجي يمين، برتقالي يسار).
class _TopGlow extends StatelessWidget {
  const _TopGlow();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SizedBox(
        height: 300,
        width: double.infinity,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [_AccountTypePageState._glow, _AccountTypePageState._background],
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              top: -60,
              start: -60,
              child: _BlurredCircle(size: 220, color: const Color(0xFF7833C7).withValues(alpha: 0.18), sigma: 40),
            ),
            PositionedDirectional(
              top: 40,
              end: -40,
              child: _BlurredCircle(size: 160, color: AppColors.secondary.withValues(alpha: 0.12), sigma: 35),
            ),
          ],
        ),
      ),
    );
  }
}

class _BlurredCircle extends StatelessWidget {
  const _BlurredCircle({required this.size, required this.color, required this.sigma});

  final double size;
  final Color color;
  final double sigma;

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}
