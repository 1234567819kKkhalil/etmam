import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/services/external_launcher.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/utils/phone_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';
import 'package:etmam/features/profile/presentation/cubit/support_cubits.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// ST11 · تواصل معنا: محادثة مباشرة (ST11-1)، واتساب، وإيميل.
class ContactUsPage extends StatelessWidget {
  const ContactUsPage({super.key});

  static Future<void> _launch(BuildContext context, Future<bool> Function(ExternalLauncher launcher) open) async {
    final opened = await open(getIt<ExternalLauncher>());
    if (!opened && context.mounted) context.showSnack(context.l10n.couldNotOpen, isError: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<LoadCubit<SupportContact>, LoadState<SupportContact>>(
      builder: (context, state) {
        final contact = state.data;
        return SettingsScaffold(
          title: l10n.contactUs,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(22)),
              child: Column(
                children: [
                  Text(
                    l10n.supportHeroTitle,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.title.copyWith(fontSize: 17, color: AppColors.white),
                  ),
                  if (contact != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      l10n.supportHours(contact.fromHour, contact.toHour > 12 ? contact.toHour - 12 : contact.toHour),
                      textAlign: TextAlign.center,
                      style: AppTextStyles.caption.copyWith(color: AppColors.white.withValues(alpha: 0.85)),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 14),
            if (contact == null)
              SettingsLoadView(
                status: state.status,
                message: state.errorMessage,
                onRetry: context.read<LoadCubit<SupportContact>>().load,
              )
            else
              EtmamFadeUpIn(
                child: Column(
                  children: [
                    _ChannelCard(
                      icon: AppIcons.chat,
                      title: l10n.liveChat,
                      subtitle: l10n.avgReply(contact.replyMinutes),
                      onTap: () => unawaited(context.push(AppRoutes.chatWith(ChatUser.supportId))),
                    ),
                    const SizedBox(height: 12),
                    _ChannelCard(
                      icon: AppIcons.whatsapp,
                      color: AppColors.whatsapp,
                      title: l10n.channelWhatsapp,
                      subtitle: PhoneFormatter.display(contact.whatsapp),
                      ltrSubtitle: true,
                      onTap: () => unawaited(_launch(context, (launcher) => launcher.whatsApp(contact.whatsapp))),
                    ),
                    const SizedBox(height: 12),
                    _ChannelCard(
                      icon: AppIcons.mail,
                      title: l10n.emailUs,
                      subtitle: contact.email,
                      ltrSubtitle: true,
                      onTap: () => unawaited(_launch(context, (launcher) => launcher.email(contact.email))),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ChannelCard extends StatelessWidget {
  const _ChannelCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.color = AppColors.primary,
    this.ltrSubtitle = false,
  });

  final String icon;
  final String title;
  final String subtitle;
  final Color color;
  final bool ltrSubtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: AppIcon(icon, size: 20, color: color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      textDirection: ltrSubtitle ? TextDirection.ltr : null,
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
    );
  }
}

/// ST12 · الشروط والأحكام (أو سياسة الخصوصية).
class LegalPage extends StatelessWidget {
  const LegalPage({required this.type, super.key});

  final LegalDocumentType type;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<LoadCubit<LegalDocument>, LoadState<LegalDocument>>(
      builder: (context, state) {
        final document = state.data;
        return SettingsScaffold(
          title: type == LegalDocumentType.terms ? l10n.termsAndConditions : l10n.privacyPolicy,
          children: [
            if (document == null || state.status != LoadStatus.ready)
              SettingsLoadView(
                status: state.status,
                message: state.errorMessage,
                onRetry: context.read<LoadCubit<LegalDocument>>().load,
                height: 400,
              )
            else
              EtmamFadeUpIn(
                child: SettingsCard(
                  children: [
                    Text(
                      l10n.lastUpdated(ArabicDate.long(document.updatedAt)),
                      style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted),
                    ),
                    for (final (index, section) in document.sections.indexed) ...[
                      const SizedBox(height: 14),
                      Text(
                        '${index + 1}. ${section.title}',
                        style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.ink),
                      ),
                      const SizedBox(height: 6),
                      Text(section.body, style: AppTextStyles.bodySm.copyWith(color: AppColors.textMuted, height: 1.8)),
                    ],
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
