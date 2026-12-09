import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/presentation/account_actions.dart';
import 'package:etmam/features/profile/presentation/cubit/account_cubit.dart';
import 'package:etmam/features/profile/presentation/settings_ui.dart';
import 'package:etmam/features/profile/presentation/widgets/account_header.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// ST01 · حسابي (تاب الحساب بالبوتم نفيجيشن).
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  /// صفحة فرعية: لما يرجع بنحدّث الأرقام والبيانات.
  static Future<void> _open(BuildContext context, String route, {Object? extra}) async {
    final cubit = context.read<AccountCubit>();
    await context.push<void>(route, extra: extra);
    if (!cubit.isClosed) unawaited(cubit.load(silent: true));
  }

  static void _soon(BuildContext context) =>
      showEtmamToast(context, title: context.l10n.comingSoon, icon: AppIcons.info);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final session = getIt<SessionManager>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: BlocBuilder<AccountCubit, AccountState>(
        builder: (context, state) {
          final account = state.account;
          final cubit = context.read<AccountCubit>();
          return Scaffold(
            backgroundColor: AppColors.scaffold,
            body: RefreshIndicator(
              onRefresh: () => cubit.load(silent: true),
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  AccountHeader(
                    account: account,
                    onShare: () => unawaited(AccountActions.shareApp(context)),
                    onEdit: () {
                      if (account != null) unawaited(_open(context, AppRoutes.personalInfo, extra: account));
                    },
                  ),
                  if (account == null && state.errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: SettingsLoadView(status: state.status, message: state.errorMessage, onRetry: cubit.load),
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    child: EtmamFadeUpIn(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          BecomeSellerBanner(onTap: () => unawaited(context.push(AppRoutes.addListing))),
                          const SizedBox(height: 16),
                          SettingsGroup(
                            label: l10n.groupAccount,
                            rows: [
                              SettingsRow(
                                icon: AppIcons.user,
                                title: l10n.personalInfo,
                                onTap: () {
                                  if (account != null) {
                                    unawaited(_open(context, AppRoutes.personalInfo, extra: account));
                                  }
                                },
                              ),
                              SettingsRow(
                                icon: AppIcons.phone,
                                title: l10n.phoneNumber,
                                value: account == null ? null : SettingsLabels.phoneShort(account.phone),
                                onTap: () {
                                  if (account != null) unawaited(_open(context, AppRoutes.changePhone, extra: account));
                                },
                              ),
                              SettingsRow(
                                icon: AppIcons.lock,
                                title: l10n.securitySettings,
                                onTap: () => unawaited(_open(context, AppRoutes.security)),
                              ),
                              SettingsRow(
                                icon: AppIcons.shield,
                                title: l10n.accountVerification,
                                value: account?.verification.label(l10n),
                                valueColor: account?.verification.isVerified ?? false ? AppColors.verifiedBadge : null,
                                onTap: () => unawaited(
                                  _open(
                                    context,
                                    AppRoutes.verification,
                                    extra: account?.verification ?? const AccountVerification(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SettingsGroup(
                            label: l10n.groupActivity,
                            rows: [
                              SettingsRow(
                                icon: AppIcons.gavel,
                                tint: SettingsTint.warm,
                                title: l10n.statMyBidsShort,
                                value: account == null ? null : '${account.myBidsCount}',
                                onTap: () => context.go(AppRoutes.deals),
                              ),
                              SettingsRow(
                                icon: AppIcons.users,
                                title: l10n.followingRow,
                                value: account == null ? null : '${account.followingCount}',
                                onTap: () => unawaited(_open(context, AppRoutes.following)),
                              ),
                              SettingsRow(
                                icon: AppIcons.heart,
                                tint: SettingsTint.warm,
                                title: l10n.statFavorites,
                                value: account == null ? null : '${account.favoritesCount}',
                                onTap: () => _soon(context),
                              ),
                              SettingsRow(
                                icon: AppIcons.chat,
                                title: l10n.messages,
                                onTap: () => context.go(AppRoutes.messages),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          ListenableBuilder(
                            listenable: session,
                            builder: (context, _) => SettingsGroup(
                              label: l10n.groupPreferences,
                              rows: [
                                SettingsRow(
                                  icon: AppIcons.bell,
                                  title: l10n.notifications,
                                  onTap: () => unawaited(_open(context, AppRoutes.notificationSettings)),
                                ),
                                SettingsRow(
                                  icon: AppIcons.globe,
                                  title: l10n.settingsLanguage,
                                  value: SettingsLabels.language(l10n, session.languageCode),
                                  onTap: () => unawaited(context.push(AppRoutes.languageSettings)),
                                ),
                                SettingsRow(
                                  icon: AppIcons.coins,
                                  title: l10n.countryAndCurrency,
                                  value: '${session.country.nameAr} · ${session.country.currencySymbol}',
                                  onTap: () => unawaited(context.push(AppRoutes.countrySettings)),
                                ),
                                SettingsRow(
                                  icon: AppIcons.moon,
                                  title: l10n.appearanceSetting,
                                  value: session.appearance.label(l10n),
                                  onTap: () => unawaited(context.push(AppRoutes.appearanceSettings)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          SettingsGroup(
                            label: l10n.groupSupport,
                            rows: [
                              SettingsRow(
                                icon: AppIcons.helpCircle,
                                title: l10n.helpCenter,
                                onTap: () => unawaited(context.push(AppRoutes.helpCenter)),
                              ),
                              SettingsRow(
                                icon: AppIcons.message,
                                title: l10n.contactUs,
                                onTap: () => unawaited(context.push(AppRoutes.contactUs)),
                              ),
                              SettingsRow(
                                icon: AppIcons.flag,
                                title: l10n.myReports,
                                onTap: () => unawaited(context.push(AppRoutes.myReports)),
                              ),
                              SettingsRow(
                                icon: AppIcons.file,
                                title: l10n.termsAndConditions,
                                onTap: () => unawaited(context.push(AppRoutes.legalTerms)),
                              ),
                              SettingsRow(
                                icon: AppIcons.shield,
                                title: l10n.privacyPolicy,
                                onTap: () => unawaited(context.push(AppRoutes.legalPrivacy)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SettingsGroup(
                            rows: [
                              SettingsRow(
                                icon: AppIcons.logOut,
                                tint: SettingsTint.danger,
                                title: l10n.logoutAction,
                                onTap: () => unawaited(AccountActions.logout(context)),
                              ),
                              SettingsRow(
                                icon: AppIcons.trash,
                                tint: SettingsTint.danger,
                                title: l10n.deleteAccountAction,
                                onTap: () => unawaited(AccountActions.deleteAccount(context)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            l10n.appVersion(SettingsLabels.version),
                            textAlign: TextAlign.center,
                            style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
