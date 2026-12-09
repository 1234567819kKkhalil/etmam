import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_result_dialog.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';
import 'package:etmam/features/ads/domain/entities/ad_form_spec.dart';
import 'package:etmam/features/ads/presentation/add_ad_ui.dart';
import 'package:etmam/features/ads/presentation/cubit/add_ad_form_cubit.dart';
import 'package:etmam/features/ads/presentation/widgets/add_ad_form_widgets.dart';
import 'package:etmam/features/ads/presentation/widgets/add_ad_sections.dart';
import 'package:etmam/features/ads/presentation/widgets/add_ad_sheets.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/presentation/widgets/project_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// خطوة 3 · بيانات الإعلان:
/// بيع وتقبيل (AD-BS01–31)، سوم (AS02–32)، مشروع خاص (AP02–32)، وإيجار (AR02–07).
class AddAdFormPage extends StatefulWidget {
  const AddAdFormPage({super.key});

  @override
  State<AddAdFormPage> createState() => _AddAdFormPageState();
}

class _AddAdFormPageState extends State<AddAdFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String _title(AdTarget target) {
    final l10n = context.l10n;
    if (target.rentType case final type?) return l10n.addAdRentHeader(AddAdLabels.rentType(l10n, type));
    final category = AddAdLabels.category(l10n, target.category!);
    return switch (target.type) {
      AdType.sale => l10n.addAdSaleHeader(category),
      AdType.auction => l10n.addAdAuctionHeader(category),
      AdType.privateProject => l10n.addAdPrivateHeader(category),
      AdType.rent => l10n.addAdRentHeader(category),
    };
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      context.showSnack(l10n.addAdMissingFields, isError: true);
      return;
    }
    final cubit = context.read<AddAdFormCubit>();
    final ad = await cubit.submit();
    if (!mounted) return;
    if (ad == null) {
      context.showSnack(cubit.state.errorMessage ?? l10n.addAdSubmitFailed, isError: true);
      return;
    }
    await showEtmamResultDialog<void>(
      context,
      icon: AppIcons.check,
      title: l10n.addAdSubmittedTitle,
      body: l10n.addAdSubmittedBody(ad.number),
      actionLabel: l10n.addAdGoToMyAds,
    );
    if (!mounted) return;
    context.go(AppRoutes.deals);
  }

  Future<void> _saveDraft() async {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final saved = await cubit.saveDraft();
    if (!mounted) return;
    if (saved) {
      showEtmamToast(context, title: l10n.addAdDraftSaved, subtitle: l10n.addAdDraftSavedHint);
    } else {
      context.showSnack(cubit.state.errorMessage ?? l10n.addAdSubmitFailed, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final top = MediaQuery.paddingOf(context).top;
    return BlocBuilder<AddAdFormCubit, AddAdFormState>(
      buildWhen: (previous, current) =>
          previous.status != current.status ||
          previous.target != current.target ||
          previous.busy != current.busy ||
          previous.categorySpec != current.categorySpec ||
          previous.rentSpec != current.rentSpec,
      builder: (context, state) {
        final type = state.target.type;
        final ready = state.status == LoadStatus.ready && state.draft != null;
        // المشروع الخاص بيبدأ تحت الهيدر (166)، والباقي فوقه (128)
        final bodyTop = (type == AdType.privateProject ? 166.0 : 128.0) - 44 + top;
        return Scaffold(
          backgroundColor: AddAdStyle.background,
          body: Column(
            children: [
              Expanded(
                child: Form(
                  key: _formKey,
                  child: SingleChildScrollView(
                    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Stack(
                      children: [
                        AddAdHeader(title: _title(state.target), step: 3),
                        Padding(
                          padding: EdgeInsets.fromLTRB(16, bodyTop, 16, 20),
                          child: switch (state.status) {
                            LoadStatus.loading => const _Loading(),
                            LoadStatus.failure => _Failure(
                              message: state.errorMessage ?? l10n.addAdSubmitFailed,
                              onRetry: () => unawaited(context.read<AddAdFormCubit>().load()),
                            ),
                            LoadStatus.ready when ready => _Body(key: ValueKey(state.target), state: state),
                            LoadStatus.ready => const _Loading(),
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              AddAdBottomBar(
                label: l10n.addAdContinueToReview,
                loading: state.submitting,
                saving: state.saving,
                onContinue: ready && !state.busy ? _submit : null,
                onSaveDraft: ready ? _saveDraft : null,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.state, super.key});

  final AddAdFormState state;

  @override
  Widget build(BuildContext context) {
    final children = switch (state.target.type) {
      AdType.sale || AdType.auction => _projectCards(context, state.categorySpec!),
      AdType.privateProject => _privateCards(context, state.categorySpec!),
      AdType.rent => _rentCards(context, state.rentSpec!),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, child) in children.indexed) ...[if (index > 0) const SizedBox(height: 14), child],
      ],
    );
  }

  List<Widget> _projectCards(BuildContext context, CategoryFormSpec spec) {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final draft = state.draft!;
    final auction = state.target.type == AdType.auction;
    return [
      AddAdPhotosCard(title: l10n.addAdProjectPhotos, hint: l10n.addAdPhotosLimit(10), max: 10),
      AddAdCard(
        title: l10n.addAdBasicInfo,
        children: [
          AddAdTextField(
            label: l10n.addAdAdTitle,
            required: true,
            hint: l10n.addAdExample(spec.titleHint),
            initialValue: draft.texts[AdFieldKey.title],
            onChanged: (value) => cubit.setText(AdFieldKey.title, value),
          ),
          AddAdTextField(
            label: l10n.addAdShortDescription,
            hint: l10n.addAdExample(spec.summaryHint),
            initialValue: draft.texts[AdFieldKey.summary],
            onChanged: (value) => cubit.setText(AdFieldKey.summary, value),
          ),
          const AddAdLocationFields(),
          AddAdTextField(
            label: l10n.addAdAddress,
            required: true,
            hint: l10n.addAdExample(spec.addressHint),
            initialValue: draft.texts[AdFieldKey.address],
            onChanged: (value) => cubit.setText(AdFieldKey.address, value),
          ),
        ],
      ),
      if (auction) AddAdAuctionSettingsCard(openingHint: spec.priceHint) else AddAdPriceCard(hint: spec.priceHint),
      AddAdCard(
        title: spec.cardTitle,
        hint: l10n.addAdCategoryData,
        children: [AddAdSpecGrid(fields: spec.fields)],
      ),
      const _StageCard(),
      if (spec.hasOwnership) const AddAdOwnershipCard(),
      _DescriptionCard(
        label: l10n.addAdFullDescriptionProject,
        hint: auction ? l10n.addAdDescriptionHintAuction : l10n.addAdDescriptionHintSale,
      ),
      AddAdOptionsCard(title: l10n.addAdIncludes, hint: l10n.addAdIncludesHint, addLabel: l10n.addAdAddItem),
      AddAdCard(
        title: l10n.addAdSaleReason,
        children: [
          AddAdTextField(
            label: l10n.addAdSaleReasonQuestion,
            hint: l10n.addAdExample(spec.reasonHint),
            initialValue: draft.texts[AdFieldKey.reason],
            onChanged: (value) => cubit.setText(AdFieldKey.reason, value),
          ),
        ],
      ),
      const AddAdLicensesCard(),
      AddAdDocumentsCard(hint: auction ? l10n.addAdDocumentsHintAuction : l10n.addAdDocumentsHintSale),
      AddAdMapCard(caption: l10n.addAdMapCaptionProject),
    ];
  }

  List<Widget> _privateCards(BuildContext context, CategoryFormSpec spec) {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final draft = state.draft!;
    final category = state.target.category!;
    return [
      const AddAdPrivateBanner(),
      AddAdCard(
        title: l10n.addAdProjectData,
        children: [
          AddAdTextField(
            label: l10n.addAdProjectName,
            required: true,
            hint: l10n.addAdExample(spec.titleHint),
            initialValue: draft.texts[AdFieldKey.title],
            onChanged: (value) => cubit.setText(AdFieldKey.title, value),
          ),
          AddAdSelectField(
            label: l10n.addAdCategory,
            required: true,
            value: category.shortLabel(l10n),
            onTap: () async {
              final picked = await showAddAdOptionsSheet<ProjectCategory>(
                context,
                title: l10n.addAdCategory,
                options: AddAdLabels.categories,
                label: (option) => option.shortLabel(l10n),
                selected: category,
              );
              if (picked != null) await cubit.changeCategory(picked);
            },
          ),
          AddAdTextField(
            label: l10n.addAdShortDescription,
            required: true,
            hint: l10n.addAdExample(spec.privateSummaryHint),
            initialValue: draft.texts[AdFieldKey.summary],
            maxLines: 4,
            maxLength: 200,
            onChanged: (value) => cubit.setText(AdFieldKey.summary, value),
          ),
        ],
      ),
      AddAdPriceCard(hint: spec.priceHint, withShare: false),
      AddAdCard(title: l10n.addAdLocation, hint: l10n.addAdLocationCityOnly, children: const [AddAdLocationFields()]),
      const AddAdContactCard(),
      const AddAdCoverCard(),
    ];
  }

  List<Widget> _rentCards(BuildContext context, RentFormSpec spec) {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final draft = state.draft!;
    return [
      AddAdPhotosCard(title: l10n.addAdPropertyPhotos, hint: l10n.addAdPhotosLimit(15), max: 15),
      AddAdCard(
        title: l10n.addAdBasicInfo,
        children: [
          AddAdTextField(
            label: l10n.addAdAdTitle,
            required: true,
            hint: l10n.addAdExample(spec.titleHint),
            initialValue: draft.texts[AdFieldKey.title],
            onChanged: (value) => cubit.setText(AdFieldKey.title, value),
          ),
          AddAdTextField(
            label: l10n.addAdShortDescription,
            hint: l10n.addAdExample(spec.summaryHint),
            initialValue: draft.texts[AdFieldKey.summary],
            onChanged: (value) => cubit.setText(AdFieldKey.summary, value),
          ),
          const AddAdLocationFields(),
          AddAdTextField(
            label: l10n.addAdDistrict,
            required: true,
            hint: l10n.addAdExample(spec.districtHint),
            initialValue: draft.texts[AdFieldKey.address],
            onChanged: (value) => cubit.setText(AdFieldKey.address, value),
          ),
          _Availability(rentType: state.target.rentType!),
        ],
      ),
      AddAdRentPeriodsCard(spec: spec),
      AddAdCard(
        title: spec.detailsTitle,
        hint: l10n.addAdTypeData,
        children: [AddAdSpecGrid(fields: spec.details)],
      ),
      AddAdOptionsCard(title: l10n.addAdAmenities, hint: l10n.addAdAmenitiesHint, addLabel: l10n.addAdAddFeature),
      _DescriptionCard(label: l10n.addAdFullDescription, hint: l10n.addAdDescriptionHintRent),
      AddAdCard(
        title: l10n.addAdRentTerms,
        children: [AddAdSpecGrid(fields: spec.terms)],
      ),
      AddAdMapCard(caption: l10n.addAdMapCaptionProperty),
    ];
  }
}

/// «حالة المشروع»: واقف / تشغيل جزئي / تشغيل فعلي.
class _StageCard extends StatelessWidget {
  const _StageCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final stage = context.selectAddAd((state) => state.draft?.stage ?? ProjectStage.operating);
    return AddAdCard(
      title: l10n.addAdProjectStatus,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AddAdLabel(l10n.addAdProjectStage),
            const SizedBox(height: 6),
            AddAdSegmented<ProjectStage>(
              options: [
                (ProjectStage.stopped, l10n.stageStopped),
                (ProjectStage.partial, l10n.stagePartial),
                (ProjectStage.operating, l10n.stageOperating),
              ],
              value: stage,
              onChanged: context.read<AddAdFormCubit>().setStage,
            ),
          ],
        ),
      ],
    );
  }
}

class _DescriptionCard extends StatelessWidget {
  const _DescriptionCard({required this.label, required this.hint});

  final String label;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddAdFormCubit>();
    return AddAdCard(
      title: context.l10n.addAdFullDescriptionTitle,
      children: [
        AddAdTextField(
          label: label,
          hint: hint,
          initialValue: cubit.state.draft?.texts[AdFieldKey.description],
          maxLines: 5,
          maxLength: 1000,
          onChanged: (value) => cubit.setText(AdFieldKey.description, value),
        ),
      ],
    );
  }
}

/// «متى متاح؟»: فوراً أو من تاريخ محدد.
class _Availability extends StatelessWidget {
  const _Availability({required this.rentType});

  final RentPropertyType rentType;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final (now, from) = context.selectAddAd((state) => (state.draft?.availableNow ?? true, state.draft?.availableFrom));
    Future<void> pick() async {
      final picked = await showAddAdDateSheet(
        context,
        title: l10n.addAdAvailableFrom,
        subtitle: AddAdLabels.rentType(l10n, rentType),
        initial: from ?? DateTime.now().add(const Duration(days: 7)),
      );
      if (picked != null) cubit.setAvailableFrom(picked);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AddAdLabel(l10n.addAdAvailability),
        const SizedBox(height: 6),
        AddAdSegmented<bool>(
          options: [(true, l10n.addAdAvailableNow(rentType.apiValue)), (false, l10n.addAdAvailableFrom)],
          value: now,
          onChanged: (value) async {
            if (value) {
              cubit.setAvailableNow(value: true);
            } else {
              await pick();
            }
          },
        ),
        if (!now && from != null) ...[
          const SizedBox(height: 10),
          AddAdSelectField(label: l10n.addAdAvailableDate, value: ArabicDate.long(from), onTap: pick),
        ],
      ],
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final height in const [150.0, 260.0, 180.0]) ...[
          Container(
            height: height,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: AddAdStyle.cardShadow,
            ),
            alignment: Alignment.center,
            child: height == 150
                ? const SizedBox.square(
                    dimension: 24,
                    child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.primary),
                  )
                : null,
          ),
          const SizedBox(height: 14),
        ],
      ],
    );
  }
}

class _Failure extends StatelessWidget {
  const _Failure({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return AddAdCard(
      title: context.l10n.addAdLoadFailed,
      children: [
        Text(message, style: AppTextStyles.bodySm.copyWith(color: AppColors.textMuted)),
        EtmamPillButton(label: context.l10n.retry, onPressed: onRetry),
      ],
    );
  }
}
