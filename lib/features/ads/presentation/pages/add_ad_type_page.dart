import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';
import 'package:etmam/features/ads/presentation/cubit/advertiser_name_cubit.dart';
import 'package:etmam/features/ads/presentation/widgets/add_ad_form_widgets.dart';
import 'package:etmam/features/ads/presentation/widgets/advertiser_name_sheet.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/presentation/account_type_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// AD01 / AD02 · «أضف إعلانك»: بيع وتقبيل، مشروع خاص، سوم، أو إيجار.
/// الحسابات التجارية بتشوف كارد خامس: وكالة، موزّع، أضف المنتج، أو أضف مصنعك (فيجما AD01).
/// إذا الحساب لسا بدون اسم (التسجيل برقم الجوال بس) بنطلب الاسم لحاله أول إشي.
class AddAdTypePage extends StatefulWidget {
  const AddAdTypePage({super.key});

  @override
  State<AddAdTypePage> createState() => _AddAdTypePageState();
}

class _AddAdTypePageState extends State<AddAdTypePage> {
  AdType? _selected;
  bool _businessSelected = false;
  late final BusinessKind? _business = getIt<SessionManager>().businessAccount;

  /// الاسم الناقص: بنسأل عنه، وإذا سكّر النافذة بدون اسم بنرجع (ما في إعلان بدون اسم المعلن).
  Future<void> _askForName() async {
    final saved = await showAdvertiserNameSheet(context);
    if (!saved && mounted) context.pop();
  }

  void _continue() {
    if (_businessSelected) {
      if (_business case final kind?) unawaited(context.push(AppRoutes.addBusinessListing, extra: kind));
      return;
    }
    final type = _selected;
    if (type == null) return;
    if (type == AdType.rent) {
      unawaited(context.push(AppRoutes.addListingRentType));
    } else {
      unawaited(context.push(AppRoutes.addListingCategory, extra: type));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final top = MediaQuery.paddingOf(context).top;
    return BlocListener<AdvertiserNameCubit, AdvertiserNameState>(
      listenWhen: (previous, current) =>
          previous.status == AdvertiserNameStatus.checking && current.status == AdvertiserNameStatus.missing,
      listener: (context, state) => unawaited(_askForName()),
      child: Scaffold(
        backgroundColor: AddAdStyle.background,
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Stack(
                  children: [
                    AddAdHeroHeader(
                      title: l10n.addAdTitle,
                      subtitle: l10n.addAdTypeQuestion,
                      step: 1,
                      style: AddAdHeroStyle.type,
                    ),
                    Padding(
                      // الكروت بتبدأ عند 172 بفيجما (فوق آخر 28 من الهيدر)
                      padding: EdgeInsets.fromLTRB(16, 172 - 44 + top, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final type in AdType.values) ...[
                            _TypeCard(
                              option: _TypeOption.ad(context, type),
                              selected: _selected == type,
                              onTap: () => setState(() {
                                _selected = type;
                                _businessSelected = false;
                              }),
                            ),
                            const SizedBox(height: 12),
                          ],
                          if (_business case final kind?) ...[
                            _TypeCard(
                              option: _TypeOption.business(context, kind),
                              selected: _businessSelected,
                              onTap: () => setState(() {
                                _selected = null;
                                _businessSelected = true;
                              }),
                            ),
                            const SizedBox(height: 12),
                          ],
                          const SizedBox(height: 2),
                          AddAdNote(text: l10n.addAdReviewNote),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16, 10, 16, 12 + MediaQuery.paddingOf(context).bottom),
              child: EtmamPillButton(
                label: l10n.addAdContinue,
                onPressed: _selected == null && !_businessSelected ? null : _continue,
                labelStyle: AppTextStyles.title.copyWith(fontSize: 15.5, height: 1.2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// محتوى كارد نوع الإعلان.
class _TypeOption {
  const _TypeOption({
    required this.title,
    required this.tag,
    required this.body,
    required this.chips,
    required this.orangeTag,
    required this.icon,
  });

  factory _TypeOption.ad(BuildContext context, AdType type) {
    final l10n = context.l10n;
    return switch (type) {
      AdType.sale => _TypeOption(
        title: l10n.addAdTypeSale,
        tag: l10n.addAdTypeSaleTag,
        body: l10n.addAdTypeSaleBody,
        chips: [l10n.addAdChipRestaurants, l10n.addAdChipShops, l10n.addAdChipCompanies, '+25'],
        orangeTag: false,
        icon: const _TypeIcon(icon: AppIcons.handshake, color: AppColors.white, gradient: AddAdStyle.gradient),
      ),
      AdType.privateProject => _TypeOption(
        title: l10n.addAdTypePrivate,
        tag: l10n.addAdTypePrivateTag,
        body: l10n.addAdTypePrivateBody,
        chips: [l10n.addAdChipChat, l10n.addAdChipWhatsapp],
        orangeTag: true,
        icon: const _TypeIcon(icon: AppIcons.shield, color: AppColors.secondary, background: AppColors.secondarySoft),
      ),
      AdType.auction => _TypeOption(
        title: l10n.addAdTypeAuction,
        tag: l10n.addAdTypeAuctionTag,
        body: l10n.addAdTypeAuctionBody,
        chips: [l10n.addAdChipOpeningPrice, l10n.addAdChipDuration],
        orangeTag: false,
        icon: const _TypeIcon(icon: AppIcons.gavel, color: AppColors.primary, background: AppColors.lavender),
      ),
      AdType.rent => _TypeOption(
        title: l10n.addAdTypeRent,
        tag: l10n.addAdTypeRentTag,
        body: l10n.addAdTypeRentBody,
        chips: [l10n.addAdChipApartments, l10n.addAdChipChalets, l10n.addAdChipShops],
        orangeTag: true,
        icon: const _TypeIcon(icon: AppIcons.home, color: AppColors.secondary, background: AppColors.secondarySoft),
      ),
    };
  }

  /// الكارد الخامس للحسابات التجارية: بلاط متدرّج 50 وأيقونة بيضاء 26، وتاغ برتقالي، بدون شيبس.
  factory _TypeOption.business(BuildContext context, BusinessKind kind) {
    final l10n = context.l10n;
    return _TypeOption(
      title: l10n.addAdBusinessTitle(kind.apiValue),
      tag: l10n.addAdBusinessTag(kind.apiValue),
      body: l10n.addAdBusinessBody(kind.apiValue),
      chips: const [],
      orangeTag: true,
      icon: _TypeIcon(
        icon: kind == BusinessKind.factory ? AppIcons.factory : AppIcons.truck,
        color: AppColors.white,
        gradient: AddAdStyle.gradient,
        size: 26,
      ),
    );
  }

  final String title;
  final String tag;
  final String body;
  final List<String> chips;
  final bool orangeTag;
  final _TypeIcon icon;
}

class _TypeCard extends StatelessWidget {
  const _TypeCard({required this.option, required this.selected, required this.onTap});

  final _TypeOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final _TypeOption(:title, :tag, :body, :chips, :orangeTag) = option;
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: EdgeInsets.all(selected ? 15 : 16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: selected ? AppColors.primaryGradientStart : AppColors.borderSubtle,
              width: selected ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: selected ? 0.18 : 0.06),
                offset: Offset(0, selected ? 14 : 8),
                blurRadius: selected ? 15 : 10,
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              option.icon,
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            style: AppTextStyles.cardTitle.copyWith(color: AppColors.ink, height: 1.2),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: orangeTag ? AppColors.secondarySoft : AppColors.lavender,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            tag,
                            style: AppTextStyles.tiny.copyWith(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: orangeTag ? AppColors.secondary : AppColors.primary,
                              height: 1.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      body,
                      style: AppTextStyles.caption.copyWith(color: AppColors.textMuted, height: 19 / 12),
                    ),
                    if (chips.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final chip in chips)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceSoft,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                chip,
                                style: AppTextStyles.tiny.copyWith(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textMuted,
                                  height: 1.3,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 14),
              _Radio(selected: selected),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypeIcon extends StatelessWidget {
  const _TypeIcon({required this.icon, required this.color, this.background, this.gradient, this.size = 24});

  final String icon;
  final Color color;
  final Color? background;
  final Gradient? gradient;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: background, gradient: gradient, borderRadius: BorderRadius.circular(16)),
      child: AppIcon(icon, color: color, size: size),
    );
  }
}

class _Radio extends StatelessWidget {
  const _Radio({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: selected ? AddAdStyle.gradient : null,
        border: selected ? null : Border.all(color: const Color(0xFFD1CCE0), width: 2),
      ),
      child: selected
          ? Text(
              '✓',
              style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.white, height: 1),
            )
          : null,
    );
  }
}
