import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/presentation/cubit/notification_settings_cubit.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// ST06 · الإشعارات: الكتم، إشعارات التطبيق، القنوات، وعدم الإزعاج.
class NotificationSettingsPage extends StatelessWidget {
  const NotificationSettingsPage({super.key});

  static Future<void> _toggle(BuildContext context, NotificationSetting setting, {required bool enabled}) async {
    final cubit = context.read<NotificationSettingsCubit>();
    unawaited(HapticFeedback.selectionClick());
    final ok = await cubit.toggle(setting, enabled: enabled);
    if (!context.mounted || ok) return;
    context.showSnack(cubit.state.errorMessage ?? context.l10n.genericError, isError: true);
  }

  static Future<void> _openMuted(BuildContext context) async {
    final cubit = context.read<NotificationSettingsCubit>();
    await context.push<void>(AppRoutes.mutedSellers);
    if (!cubit.isClosed) unawaited(cubit.load(silent: true));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<NotificationSettingsCubit, NotificationSettingsState>(
      builder: (context, state) {
        final cubit = context.read<NotificationSettingsCubit>();
        final settings = state.settings;
        if (state.status != LoadStatus.ready) {
          return SettingsScaffold(
            title: l10n.notifications,
            children: [SettingsLoadView(status: state.status, message: state.errorMessage, onRetry: cubit.load)],
          );
        }

        SettingsSwitchRow row(NotificationSetting setting, String title, {String? body, bool followsMute = true}) {
          return SettingsSwitchRow(
            title: title,
            body: body,
            // «كتم كل الإشعارات» بيعطّل الباقي
            value: settings.isOn(setting) && !(followsMute && state.allMuted),
            onChanged: followsMute && state.allMuted
                ? null
                : (enabled) => unawaited(_toggle(context, setting, enabled: enabled)),
          );
        }

        const divider = Divider(height: 1, color: AppColors.divider);
        return SettingsScaffold(
          title: l10n.notifications,
          children: [
            SettingsCard(
              title: l10n.muteNotificationsTitle,
              children: [
                SettingsSwitchRow(
                  icon: AppIcons.bellOff,
                  title: l10n.muteAllTitle,
                  body: l10n.muteAllBody,
                  value: state.allMuted,
                  onChanged: (enabled) => unawaited(_toggle(context, NotificationSetting.muteAll, enabled: enabled)),
                ),
                divider,
                SettingsSwitchRow(
                  icon: AppIcons.store,
                  title: l10n.muteProjectsTitle,
                  body: l10n.muteProjectsBody,
                  value: settings.isOn(NotificationSetting.muteProjects),
                  onChanged: (enabled) => unawaited(_toggle(context, NotificationSetting.muteProjects, enabled: enabled)),
                ),
                divider,
                InkWell(
                  onTap: () => unawaited(_openMuted(context)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(12)),
                          child: const AppIcon(AppIcons.users, size: 18, color: AppColors.primary),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.muteFollowedTitle,
                                style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                l10n.mutedCount(settings.mutedSellers, settings.followingCount),
                                style: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
                              ),
                            ],
                          ),
                        ),
                        const SettingsChevron(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SettingsCard(
              title: l10n.appNotificationsTitle,
              children: [
                row(NotificationSetting.auction, l10n.notifAuctionTitle, body: l10n.notifAuctionBody),
                divider,
                row(NotificationSetting.messages, l10n.notifMessagesTitle, body: l10n.notifMessagesBody),
                divider,
                row(NotificationSetting.following, l10n.notifFollowingTitle, body: l10n.notifFollowingBody),
                divider,
                row(NotificationSetting.myAds, l10n.notifMyAdsTitle, body: l10n.notifMyAdsBody),
                divider,
                row(NotificationSetting.priceAlerts, l10n.notifPriceTitle, body: l10n.notifPriceBody),
                divider,
                row(NotificationSetting.offers, l10n.notifOffersTitle),
              ],
            ),
            const SizedBox(height: 14),
            SettingsCard(
              title: l10n.channelsTitle,
              children: [
                row(NotificationSetting.sms, l10n.channelSms, followsMute: false),
                divider,
                row(NotificationSetting.whatsapp, l10n.channelWhatsapp, followsMute: false),
              ],
            ),
            const SizedBox(height: 14),
            SettingsCard(
              children: [row(NotificationSetting.doNotDisturb, l10n.dndTitle, body: l10n.dndBody)],
            ),
          ],
        );
      },
    );
  }
}
