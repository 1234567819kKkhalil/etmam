import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// هيدر الرئيسية البنفسجي (فيجما 68:219 · Header):
/// الشعار، الإشعارات، مفتاح الدولة، الترحيب، وشريط البحث.
/// تحت الترحيب شارة نوع الحساب («حساب وكالة · مؤسسة رواسي للتجارة» فيجما 915:103162).
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.country,
    required this.onCountryTap,
    required this.onNotificationsTap,
    required this.onSearchTap,
    super.key,
    this.userName,
    this.avatarUrl,
    this.hasUnreadNotifications = false,
    this.accountBadge,
  });

  final String? userName;

  /// صورة المستخدم جنب الترحيب (null = الزائر أو ما في صورة).
  final String? avatarUrl;
  final Country country;
  final bool hasUnreadNotifications;
  final VoidCallback onCountryTap;
  final VoidCallback onNotificationsTap;
  final VoidCallback onSearchTap;

  /// شارة نوع الحساب تحت الترحيب («حساب بائع / مشتري»، «حساب وكالة · مؤسسة رواسي»): النص وأيقونته.
  final ({String label, String icon})? accountBadge;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final topInset = MediaQuery.paddingOf(context).top;

    return Container(
      padding: EdgeInsets.fromLTRB(AppSizes.screenPadding, topInset + 4, AppSizes.screenPadding, 6),
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const _Logo(),
              const Spacer(),
              _GlassButton(
                onTap: onCountryTap,
                semanticLabel: country.nameAr,
                padding: const EdgeInsetsDirectional.only(start: 10, end: 12),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const AppIcon(AppIcons.mapPin, size: 16, color: AppColors.white),
                    const SizedBox(width: 6),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: Text(
                        country.nameAr,
                        key: ValueKey(country),
                        style: AppTextStyles.bodySm.copyWith(color: AppColors.white),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const AppIcon(AppIcons.chevronDown, size: 14, color: AppColors.white),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              _GlassButton(
                onTap: onNotificationsTap,
                semanticLabel: l10n.notifications,
                width: 40,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const AppIcon(AppIcons.bell, size: 20, color: AppColors.white),
                    if (hasUnreadNotifications)
                      PositionedDirectional(
                        top: -2,
                        start: -4,
                        child: Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: AppColors.secondary,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.primary, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // الترحيب بلهجة سعودية + صورة المستخدم ونوع حسابه
          Row(
            children: [
              _UserAvatar(url: avatarUrl),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName == null ? l10n.homeGreetingGuest : l10n.homeGreeting(userName!),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.h2.copyWith(color: AppColors.white, height: 1.2),
                    ),
                    if (accountBadge case final badge?) ...[
                      const SizedBox(height: 6),
                      _AccountBadge(label: badge.label, icon: badge.icon),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            l10n.homeSubtitle,
            style: AppTextStyles.bodySm.copyWith(color: AppColors.white.withValues(alpha: 0.75), height: 1.2),
          ),
          const SizedBox(height: 18),
          HomeSearchBar(onTap: onSearchTap),
        ],
      ),
    );
  }
}

/// صورة المستخدم الدائرية (52) بإطار أبيض، أو أيقونة شخص للزائر.
class _UserAvatar extends StatelessWidget {
  const _UserAvatar({this.url});

  final String? url;

  static const double _size = 52;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _size,
      height: _size,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.white.withValues(alpha: 0.16),
        border: Border.all(color: AppColors.white, width: 2),
      ),
      child: ClipOval(
        child: url == null
            ? const Center(child: AppIcon(AppIcons.user, color: AppColors.white))
            : EtmamImage(url, placeholderIcon: AppIcons.user),
      ),
    );
  }
}

/// «حساب بائع / مشتري» أو «حساب وكالة · مؤسسة رواسي للتجارة»: أبيض 16% بحدود 30%، زوايا 12، أيقونة برتقالية 14.
class _AccountBadge extends StatelessWidget {
  const _AccountBadge({required this.label, required this.icon});

  final String label;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(icon, size: 14, color: AppColors.secondaryLight),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.white, height: 1.2),
            ),
          ),
        ],
      ),
    );
  }
}

/// شعار إتمام الصغير (العلامة 32 + الكلمة 18 بولد).
class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(AppIcons.logoMarkWhite, width: 32, height: 32),
        const SizedBox(width: 10),
        Text(context.l10n.appName, style: AppTextStyles.h3.copyWith(color: AppColors.white, height: 1.2)),
      ],
    );
  }
}

/// زر شفاف (أبيض 14%) 40 طول بزوايا 14.
class _GlassButton extends StatelessWidget {
  const _GlassButton({
    required this.onTap,
    required this.child,
    required this.semanticLabel,
    this.width,
    this.padding = EdgeInsets.zero,
  });

  final VoidCallback onTap;
  final Widget child;
  final String semanticLabel;
  final double? width;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: AppColors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(width: width, height: 40, padding: padding, alignment: Alignment.center, child: child),
        ),
      ),
    );
  }
}

/// شريط البحث الأبيض (342×56، زوايا 16، ظل بنفسجي). بيفتح شاشة البحث.
class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({required this.onTap, super.key});

  final VoidCallback onTap;

  static const StrutStyle _hintStrut = StrutStyle(
    fontSize: 13,
    height: 1.2,
    leadingDistribution: TextLeadingDistribution.even,
    forceStrutHeight: true,
  );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: context.l10n.homeSearchHint,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: AppColors.primary.withValues(alpha: 0.18), blurRadius: 24, offset: const Offset(0, 10)),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
              child: Row(
                children: [
                  // سطر بارتفاع ثابت (strut) عشان النص يضل بنص الحقل حتى لو الخط الاحتياطي اشتغل
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        context.l10n.homeSearchHint,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        strutStyle: _hintStrut,
                        textHeightBehavior: const TextHeightBehavior(
                          applyHeightToFirstAscent: false,
                          applyHeightToLastDescent: false,
                        ),
                        style: AppTextStyles.bodySm.copyWith(color: AppColors.textTertiary),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
                    child: const AppIcon(AppIcons.search, size: 20, color: AppColors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
