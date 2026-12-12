import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/business_catalog.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/widgets/etmam_chip.dart';
import 'package:etmam/core/widgets/etmam_field_shell.dart';
import 'package:etmam/core/widgets/etmam_section_header.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:etmam/features/profile/presentation/business_profile/business_flow_config.dart';
import 'package:etmam/features/profile/presentation/business_profile/business_form_controllers.dart';
import 'package:etmam/features/profile/presentation/business_profile/cubit/business_profile_cubit.dart';
import 'package:etmam/features/profile/presentation/business_profile/widgets/logo_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// الخطوة 3 للموزّع: القدرة التشغيلية (فيجما A03B · 931:2).
class OperationsStep extends StatelessWidget {
  const OperationsStep({required this.number, required this.controllers, super.key});

  final int number;
  final BusinessFormControllers controllers;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<BusinessProfileCubit>();
    final config = cubit.config;
    final state = context.watch<BusinessProfileCubit>().state;

    String? numberValidator(String? value) => (int.tryParse(value ?? '') ?? 0) <= 0 ? l10n.numberRequired : null;
    final digits = [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EtmamSectionHeader(
          number: number,
          title: config.sectionTitle(BusinessStep.operations, l10n),
          subtitle: config.sectionSubtitle(BusinessStep.operations, l10n),
        ),
        const SizedBox(height: 14),
        EtmamTextField(
          label: l10n.fleetSize,
          controller: controllers.fleetSize,
          hint: l10n.fleetSizeHint,
          iconAsset: AppIcons.truck,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          inputFormatters: digits,
          validator: numberValidator,
        ),
        const SizedBox(height: 14),
        EtmamTextField(
          label: l10n.pointsOfSale,
          controller: controllers.pointsOfSale,
          hint: l10n.pointsOfSaleHint,
          iconAsset: AppIcons.store,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          inputFormatters: digits,
          validator: numberValidator,
        ),
        const SizedBox(height: 14),
        EtmamFieldShell(
          label: l10n.channels,
          helper: l10n.channelsHelper,
          validate: () => state.channelIds.isEmpty ? l10n.channelsRequired : null,
          child: EtmamChoiceChips<CatalogItem>(
            options: BusinessCatalog.distributionChannels,
            selected: {
              for (final id in state.channelIds) ?BusinessCatalog.byId(BusinessCatalog.distributionChannels, id),
            },
            labelOf: (channel) => channel.label,
            onToggle: (channel) => cubit.toggleChannel(channel.id),
          ),
        ),
        if (config.logoStep == BusinessStep.operations) ...[
          const SizedBox(height: 14),
          LogoField(config: config, logo: state.logo),
        ],
      ],
    );
  }
}
