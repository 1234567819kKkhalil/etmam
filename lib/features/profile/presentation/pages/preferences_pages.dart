import 'dart:async';

import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/country_flag_badge.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/profile/presentation/settings_ui.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

/// ST07 · اللغة: الاختيار بيتطبّق على كل التطبيق بعد «حفظ».
class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  final SessionManager _session = getIt<SessionManager>();
  late String _code = _session.languageCode;

  Future<void> _save() async {
    if (_code != _session.languageCode) await _session.setLanguage(_code);
    if (!mounted) return;
    unawaited(HapticFeedback.lightImpact());
    showEtmamToast(context, title: context.l10n.preferenceSaved);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SettingsScaffold(
      title: l10n.settingsLanguage,
      children: [
        SettingsCard(
          padding: const EdgeInsets.all(8),
          children: [
            SettingsOption(
              title: l10n.arabicName,
              subtitle: 'Arabic',
              selected: _code == 'ar',
              onTap: () => setState(() => _code = 'ar'),
            ),
            const SizedBox(height: 6),
            SettingsOption(
              title: 'English',
              subtitle: 'الإنجليزية',
              selected: _code == 'en',
              onTap: () => setState(() => _code = 'en'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        EtmamPillButton(label: l10n.saveAction, onPressed: _save),
      ],
    );
  }
}

/// ST08 · الدولة والعملة: بتغيّر الأسعار والمشاريع بكل التطبيق.
class CountrySettingsPage extends StatefulWidget {
  const CountrySettingsPage({super.key});

  @override
  State<CountrySettingsPage> createState() => _CountrySettingsPageState();
}

class _CountrySettingsPageState extends State<CountrySettingsPage> {
  final SessionManager _session = getIt<SessionManager>();
  late Country _country = _session.country;

  Future<void> _save() async {
    if (_country != _session.country) await _session.setCountry(_country);
    if (!mounted) return;
    unawaited(HapticFeedback.lightImpact());
    showEtmamToast(context, title: context.l10n.preferenceSaved);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SettingsScaffold(
      title: l10n.countryAndCurrency,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
          child: Text(
            l10n.countryLabel,
            style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.textMuted),
          ),
        ),
        SettingsCard(
          padding: const EdgeInsets.all(8),
          children: [
            for (final (index, country) in Country.values.indexed) ...[
              if (index > 0) const SizedBox(height: 6),
              SettingsOption(
                leading: CountryFlagBadge(country: country, size: 30),
                title: country.nameAr,
                subtitle: l10n.currencyOf(country.currencyNameAr, country.currencySymbol),
                selected: country == _country,
                onTap: () => setState(() => _country = country),
              ),
            ],
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(14)),
          child: Text(l10n.countryNote, style: AppTextStyles.caption.copyWith(color: AppColors.primary)),
        ),
        const SizedBox(height: 16),
        EtmamPillButton(label: l10n.saveAction, onPressed: _save),
      ],
    );
  }
}

/// ST09 · المظهر: فاتح / داكن / تلقائي (بيتحفظ فوراً).
class AppearancePage extends StatefulWidget {
  const AppearancePage({super.key});

  @override
  State<AppearancePage> createState() => _AppearancePageState();
}

class _AppearancePageState extends State<AppearancePage> {
  final SessionManager _session = getIt<SessionManager>();
  late AppearanceMode _mode = _session.appearance;

  void _select(AppearanceMode mode) {
    if (mode == _mode) return;
    unawaited(HapticFeedback.selectionClick());
    setState(() => _mode = mode);
    unawaited(_session.setAppearance(mode));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SettingsScaffold(
      title: l10n.appearanceSetting,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (index, mode) in AppearanceMode.values.indexed) ...[
              if (index > 0) const SizedBox(width: 10),
              Expanded(
                child: _ThemeCard(
                  mode: mode,
                  label: mode.label(l10n),
                  selected: mode == _mode,
                  onTap: () => _select(mode),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

/// كرت المظهر: معاينة صغيرة للشاشة واسم المظهر تحتها.
class _ThemeCard extends StatelessWidget {
  const _ThemeCard({required this.mode, required this.label, required this.selected, required this.onTap});

  final AppearanceMode mode;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (screen, bar, line) = switch (mode) {
      AppearanceMode.light => (AppColors.white, AppColors.primary, AppColors.lavender),
      AppearanceMode.dark => (AppColors.shade, AppColors.toast, AppColors.primaryDark),
      AppearanceMode.system => (AppColors.lavender, AppColors.primary, AppColors.lilac),
    };
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.white.withValues(alpha: 0),
              width: 1.6,
            ),
            boxShadow: const [BoxShadow(color: AppColors.softShadow, blurRadius: 12, offset: Offset(0, 4))],
          ),
          child: Column(
            children: [
              AspectRatio(
                aspectRatio: 0.72,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: screen,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 18,
                        decoration: BoxDecoration(color: bar, borderRadius: BorderRadius.circular(4)),
                      ),
                      const SizedBox(height: 14),
                      for (var index = 0; index < 2; index++) ...[
                        Container(
                          height: 8,
                          decoration: BoxDecoration(color: line, borderRadius: BorderRadius.circular(3)),
                        ),
                        const SizedBox(height: 6),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppIcon(mode.icon, size: 14, color: selected ? AppColors.primary : AppColors.textMuted),
                  const SizedBox(width: 4),
                  Text(
                    label,
                    style: AppTextStyles.caption.copyWith(
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: selected ? AppColors.primary : AppColors.ink,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
