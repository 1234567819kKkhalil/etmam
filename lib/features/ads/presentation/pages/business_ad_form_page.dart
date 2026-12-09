import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/business_catalog.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/utils/thousands_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_chip.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/core/widgets/etmam_result_dialog.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/ads/domain/entities/business_ad_draft.dart';
import 'package:etmam/features/ads/presentation/add_ad_ui.dart';
import 'package:etmam/features/ads/presentation/cubit/business_ad_form_cubit.dart';
import 'package:etmam/features/ads/presentation/widgets/add_ad_form_widgets.dart';
import 'package:etmam/features/ads/presentation/widgets/add_ad_sections.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_labels.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/industries/domain/entities/industry.dart';
import 'package:etmam/features/industries/presentation/widgets/industry_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// خطوة 2 من 3 · بيانات إعلان الحساب التجاري:
/// وكالة (AD-AG)، موزّع (AD-DS)، منتجات (AD-PR، نفس كروت الموزّع)، ومصنع (AD-FC).
class BusinessAdFormPage extends StatefulWidget {
  const BusinessAdFormPage({super.key});

  @override
  State<BusinessAdFormPage> createState() => _BusinessAdFormPageState();
}

class _BusinessAdFormPageState extends State<BusinessAdFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future<void> _submit() async {
    final l10n = context.l10n;
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      context.showSnack(l10n.addAdMissingFields, isError: true);
      return;
    }
    final cubit = context.read<BusinessAdFormCubit>();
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
      body: l10n.addAdReviewNote,
      actionLabel: l10n.addAdGoToMyAds,
    );
    if (!mounted) return;
    context.go(AppRoutes.deals);
  }

  Future<void> _saveDraft() async {
    final l10n = context.l10n;
    final cubit = context.read<BusinessAdFormCubit>();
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
    final kind = context.read<BusinessAdFormCubit>().state.draft.kind;
    final busy = context.select<BusinessAdFormCubit, bool>((cubit) => cubit.state.busy);
    final (submitting, saving) = context.select<BusinessAdFormCubit, (bool, bool)>(
      (cubit) => (cubit.state.submitting, cubit.state.saving),
    );
    final cards = switch (kind) {
      BusinessKind.agency => const [_PhotosCard(), _AgencyInfoCard(), _AgencyDataCard()],
      BusinessKind.distributor || BusinessKind.products => const [
        _DistributorInfoCard(),
        _PhotosCard(),
        _DistributionCard(),
        _CoverageCard(),
        _OperationsCard(),
      ],
      BusinessKind.factory => const [_FactoryInfoCard(), _PhotosCard(), _SupplyCard(), _FactoryDescriptionCard()],
    };
    return Scaffold(
      backgroundColor: AddAdStyle.background,
      body: Column(
        children: [
          Expanded(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AddAdHeader(
                      title: l10n.businessAdTitle(kind.apiValue),
                      subtitle: l10n.businessAdSubtitle(kind.apiValue),
                      step: 2,
                      total: 3,
                      progressColor: AppColors.secondary,
                    ),
                    Padding(
                      // الكروت بتبدأ عند 166 بفيجما (16 تحت الهيدر)
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final (index, card) in cards.indexed) ...[
                            if (index > 0) const SizedBox(height: 14),
                            card,
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          AddAdBottomBar(
            label: l10n.addAdContinueToReview,
            loading: submitting,
            saving: saving,
            onContinue: busy ? null : _submit,
            onSaveDraft: _saveDraft,
          ),
        ],
      ),
    );
  }
}

extension on BuildContext {
  BusinessAdFormCubit get form => read<BusinessAdFormCubit>();

  T selectDraft<T>(T Function(BusinessAdDraft draft) selector) =>
      select<BusinessAdFormCubit, T>((cubit) => selector(cubit.state.draft));
}

/// «صورة الوكالة / صورة / صورة المصنع»: صندوق الرفع البرتقالي، وفوقه الصور اللي انختارت.
class _PhotosCard extends StatelessWidget {
  const _PhotosCard();

  Future<void> _pick(BuildContext context) async {
    final cubit = context.form;
    final file = await getIt<MediaPicker>().pickImage();
    if (file == null) return;
    cubit.addPhotos([file.path]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final kind = context.form.state.draft.kind;
    final photos = context.selectDraft((draft) => draft.photos);
    final (title, hint, upload) = switch (kind) {
      BusinessKind.agency => (l10n.businessAdAgencyPhoto, l10n.businessAdAgencyPhotoHint, l10n.businessAdUploadAgency),
      BusinessKind.distributor ||
      BusinessKind.products => (l10n.businessAdPhoto, l10n.businessAdFleetPhotoHint, l10n.businessAdUploadDistributor),
      BusinessKind.factory => (
        l10n.businessAdFactoryPhoto,
        l10n.businessAdFactoryPhotoHint,
        l10n.businessAdUploadFactory,
      ),
    };
    return AddAdCard(
      title: title,
      hint: hint,
      children: [
        if (photos.isNotEmpty)
          SizedBox(
            height: 72,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: photos.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) =>
                  _Thumb(path: photos[index], onRemove: () => context.form.removePhoto(photos[index])),
            ),
          ),
        if (photos.length < BusinessAdDraft.maxPhotos)
          AddAdUploadBox(
            icon: AppIcons.camera,
            title: upload,
            subtitle: l10n.businessAdUploadHint,
            color: AppColors.secondary,
            onTap: () => unawaited(_pick(context)),
          ),
      ],
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.path, required this.onRemove});

  final String path;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 72,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(14), child: EtmamImage(path)),
          PositionedDirectional(
            top: 4,
            end: 4,
            child: Semantics(
              button: true,
              label: context.l10n.deleteAction,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  width: 22,
                  height: 22,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: AppColors.ink.withValues(alpha: 0.55), shape: BoxShape.circle),
                  child: const AppIcon(AppIcons.x, size: 12, color: AppColors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// «وصف مختصر» / «وصف» مع عدّاد 0 / 200.
class _DescriptionField extends StatelessWidget {
  const _DescriptionField({required this.label, required this.hint});

  final String label;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return AddAdTextField(
      label: label,
      hint: hint,
      initialValue: context.form.state.draft.description,
      maxLines: 4,
      maxLength: BusinessAdDraft.maxDescription,
      onChanged: context.form.setDescription,
    );
  }
}

/// الدولة والمدينة (السعودية افتراضياً).
class _LocationRow extends StatelessWidget {
  const _LocationRow();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.form;
    final (country, city) = context.selectDraft((draft) => (draft.country, draft.city));
    return AddAdRow(
      start: AddAdSelectField(
        label: l10n.addAdCountry,
        required: true,
        value: country.nameAr,
        onTap: () async {
          final picked = await showAddAdOptionsSheet<Country>(
            context,
            title: l10n.addAdCountry,
            options: Country.values,
            label: (option) => '${option.flag}  ${option.nameAr}',
            selected: country,
          );
          if (picked != null) cubit.setCountry(picked);
        },
      ),
      end: AddAdSelectField(
        label: l10n.addAdCity,
        required: true,
        value: city,
        hint: l10n.addAdChoose,
        onTap: () async {
          final picked = await showAddAdOptionsSheet<String>(
            context,
            title: l10n.addAdCity,
            options: AddAdLabels.cities(country),
            label: (option) => option,
            selected: city,
          );
          if (picked != null) cubit.setCity(picked);
        },
      ),
    );
  }
}

/// «قسم الوكالة» / «القطاع».
class _CategoryField extends StatelessWidget {
  const _CategoryField({required this.label, required this.options});

  final String label;
  final List<TradeCategory> options;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final category = context.selectDraft((draft) => draft.category);
    return AddAdSelectField(
      label: label,
      required: true,
      value: category?.label(l10n),
      hint: l10n.addAdChoose,
      onTap: () async {
        final picked = await showAddAdOptionsSheet<TradeCategory>(
          context,
          title: label,
          options: options,
          label: (option) => option.label(l10n),
          selected: category,
        );
        if (picked != null && context.mounted) context.form.setCategory(picked);
      },
    );
  }
}

// ---------------------------------------------------------------- وكالة (AD-AG)

class _AgencyInfoCard extends StatelessWidget {
  const _AgencyInfoCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.form;
    final agencyType = context.selectDraft((draft) => draft.agencyType);
    return AddAdCard(
      title: l10n.businessAdAgencyInfo,
      children: [
        AddAdTextField(
          label: l10n.tradeAgencyName,
          hint: l10n.businessAdAgencyNameHint,
          required: true,
          initialValue: cubit.state.draft.name,
          onChanged: cubit.setName,
        ),
        AddAdTextField(
          label: l10n.businessAdCompanyName,
          required: true,
          initialValue: cubit.state.draft.company,
          helper: l10n.businessAdFromAccount,
          onChanged: cubit.setCompany,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AddAdLabel(l10n.tradeAgencyType, required: true),
            const SizedBox(height: 8),
            AddAdSegmented<AgencyType>(
              options: [for (final type in AgencyType.values) (type, type.label(l10n))],
              value: agencyType,
              onChanged: cubit.setAgencyType,
            ),
          ],
        ),
        _DescriptionField(label: l10n.tradeShortDescription, hint: l10n.businessAdAgencyDescriptionHint),
      ],
    );
  }
}

class _AgencyDataCard extends StatelessWidget {
  const _AgencyDataCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.form;
    final (country, negotiable) = context.selectDraft((draft) => (draft.country, draft.negotiable));
    return AddAdCard(
      title: l10n.tradeAgencyInfo,
      children: [
        _CategoryField(label: l10n.tradeAgencyCategory, options: TradeCategory.agencies),
        const _LocationRow(),
        AddAdTextField(
          label: l10n.tradeRequiredCoverage,
          hint: l10n.businessAdCoverageHint,
          required: true,
          initialValue: cubit.state.draft.coverage,
          onChanged: cubit.setCoverage,
        ),
        AddAdTextField(
          key: ValueKey('capital-$negotiable'),
          label: l10n.tradeRequiredCapital,
          required: !negotiable,
          suffix: country.currencySymbol,
          keyboardType: TextInputType.number,
          inputFormatters: AddAdTextField.money,
          initialValue: switch (cubit.state.draft.capital) {
            final num capital => ThousandsFormatter.format(capital),
            null => null,
          },
          onChanged: (value) => cubit.setCapital(ThousandsFormatter.parse(value)),
        ),
        AddAdSwitchRow(
          title: l10n.negotiable,
          value: negotiable,
          onChanged: (value) => cubit.setNegotiable(value: value),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------- موزّع / منتجات (AD-DS / AD-PR)

class _DistributorInfoCard extends StatelessWidget {
  const _DistributorInfoCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.form;
    return AddAdCard(
      title: l10n.businessAdDistributorInfo,
      children: [
        AddAdTextField(
          label: l10n.tradeDistributorName,
          hint: l10n.businessAdDistributorNameHint,
          required: true,
          initialValue: cubit.state.draft.name,
          onChanged: cubit.setName,
        ),
        _DescriptionField(label: l10n.businessAdDescription, hint: l10n.businessAdDistributorDescriptionHint),
      ],
    );
  }
}

class _DistributionCard extends StatelessWidget {
  const _DistributionCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.form;
    final type = context.selectDraft((draft) => draft.distributionType);
    return AddAdCard(
      title: l10n.businessAdDistributionData,
      children: [
        AddAdTextField(
          label: l10n.tradeCompanyOwner,
          required: true,
          initialValue: cubit.state.draft.company,
          onChanged: cubit.setCompany,
        ),
        _ChipsField(
          label: l10n.tradeDistributionType,
          error: type == null ? l10n.businessAdTypeRequired : null,
          children: [
            for (final option in DistributionType.values)
              EtmamChip(
                label: option.label(l10n),
                selected: option == type,
                onTap: () => cubit.setDistributionType(option),
              ),
          ],
        ),
        _CategoryField(label: l10n.businessAdSector, options: TradeCategory.distribution),
      ],
    );
  }
}

class _CoverageCard extends StatefulWidget {
  const _CoverageCard();

  @override
  State<_CoverageCard> createState() => _CoverageCardState();
}

class _CoverageCardState extends State<_CoverageCard> {
  /// فيجما بيعرض 6 مناطق و«+ المزيد».
  static const int _collapsed = 6;
  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.form;
    final (country, regions) = context.selectDraft((draft) => (draft.country, draft.regions));
    final options = country == Country.saudi
        ? [for (final region in BusinessCatalog.saudiRegions) region.label]
        : AddAdLabels.cities(country);
    final collapsible = options.length > _collapsed;
    final visible = collapsible && !_showAll ? options.take(_collapsed) : options;
    return AddAdCard(
      title: l10n.businessAdLocationCoverage,
      children: [
        const _LocationRow(),
        _ChipsField(
          label: l10n.tradeCoverageAreas,
          helper: l10n.businessAdRegionsHelper,
          error: regions.isEmpty ? l10n.coverageRequired : null,
          children: [
            for (final region in visible)
              EtmamChip(label: region, selected: regions.contains(region), onTap: () => cubit.toggleRegion(region)),
            if (collapsible)
              EtmamChip(
                label: _showAll ? l10n.showLess : l10n.showMore,
                onTap: () => setState(() => _showAll = !_showAll),
              ),
          ],
        ),
      ],
    );
  }
}

class _OperationsCard extends StatelessWidget {
  const _OperationsCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.form;
    final draft = cubit.state.draft;
    final year = context.selectDraft((draft) => draft.foundedYear);
    final digits = [FilteringTextInputFormatter.digitsOnly];
    return AddAdCard(
      title: l10n.stepOperations,
      children: [
        AddAdRow(
          start: AddAdTextField(
            label: l10n.businessAdFleetCount,
            required: true,
            suffix: l10n.businessAdCarUnit,
            keyboardType: TextInputType.number,
            inputFormatters: digits,
            initialValue: draft.fleet?.toString(),
            onChanged: (value) => cubit.setFleet(int.tryParse(value)),
          ),
          end: AddAdTextField(
            label: l10n.businessAdSalesPointsCount,
            required: true,
            suffix: l10n.businessAdPointUnit,
            keyboardType: TextInputType.number,
            inputFormatters: digits,
            initialValue: draft.salesPoints?.toString(),
            onChanged: (value) => cubit.setSalesPoints(int.tryParse(value)),
          ),
        ),
        AddAdSelectField(
          label: l10n.tradeFoundedYear,
          required: true,
          value: year?.toString(),
          hint: l10n.addAdChoose,
          onTap: () async {
            final now = DateTime.now().year;
            final picked = await showAddAdOptionsSheet<int>(
              context,
              title: l10n.tradeFoundedYear,
              options: [for (var value = now; value >= 1970; value--) value],
              label: (option) => '$option',
              selected: year,
            );
            if (picked != null) cubit.setFoundedYear(picked);
          },
        ),
      ],
    );
  }
}

/// تسمية + شيبس + سطر مساعد، مع رسالة «مطلوب» وقت «متابعة للمراجعة».
class _ChipsField extends StatelessWidget {
  const _ChipsField({required this.label, required this.children, this.helper, this.error});

  final String label;
  final String? helper;

  /// null = تمام.
  final String? error;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return FormField<void>(
      key: ValueKey(error),
      validator: (_) => error,
      builder: (field) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AddAdLabel(label, required: true),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: children),
          if (field.errorText case final error?) ...[
            const SizedBox(height: 6),
            Text(error, style: AddAdStyle.muted.copyWith(color: AppColors.error)),
          ] else if (helper case final helper?) ...[
            const SizedBox(height: 8),
            Text(helper, style: AddAdStyle.muted),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- مصنع (AD-FC)

class _FactoryInfoCard extends StatelessWidget {
  const _FactoryInfoCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.form;
    final industry = context.selectDraft((draft) => draft.industry);
    return AddAdCard(
      title: l10n.industryInfo,
      children: [
        AddAdTextField(
          label: l10n.industryFactoryName,
          hint: l10n.businessAdFactoryNameHint,
          required: true,
          initialValue: cubit.state.draft.name,
          onChanged: cubit.setName,
        ),
        AddAdSelectField(
          label: l10n.industryType,
          required: true,
          value: industry?.label(l10n),
          hint: l10n.addAdChoose,
          onTap: () async {
            final picked = await showAddAdOptionsSheet<Industry>(
              context,
              title: l10n.industryType,
              options: Industry.values,
              label: (option) => option.label(l10n),
              selected: industry,
            );
            if (picked != null) cubit.setIndustry(picked);
          },
        ),
        const _LocationRow(),
        AddAdTextField(
          label: l10n.industrySells,
          hint: l10n.businessAdSellsHint,
          required: true,
          initialValue: cubit.state.draft.sells,
          onChanged: cubit.setSells,
        ),
      ],
    );
  }
}

class _SupplyCard extends StatelessWidget {
  const _SupplyCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final leadTime = context.selectDraft((draft) => draft.leadTime);
    return AddAdCard(
      title: l10n.businessAdSupplyKuwait,
      children: [
        AddAdSelectField(
          label: l10n.industryLeadTime,
          required: true,
          value: leadTime,
          hint: l10n.addAdChoose,
          onTap: () async {
            final picked = await showAddAdOptionsSheet<String>(
              context,
              title: l10n.industryLeadTime,
              options: BusinessCatalog.leadTimes,
              label: (option) => option,
              selected: leadTime,
            );
            if (picked != null && context.mounted) context.form.setLeadTime(picked);
          },
        ),
      ],
    );
  }
}

class _FactoryDescriptionCard extends StatelessWidget {
  const _FactoryDescriptionCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AddAdCard(
      title: l10n.industryAbout,
      children: [_DescriptionField(label: l10n.businessAdDescription, hint: l10n.businessAdFactoryDescriptionHint)],
    );
  }
}
