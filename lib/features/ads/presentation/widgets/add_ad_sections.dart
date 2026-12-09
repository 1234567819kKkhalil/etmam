import 'dart:io';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/dashed_border.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';
import 'package:etmam/features/ads/domain/entities/ad_form_spec.dart';
import 'package:etmam/features/ads/presentation/add_ad_ui.dart';
import 'package:etmam/features/ads/presentation/cubit/add_ad_form_cubit.dart';
import 'package:etmam/features/ads/presentation/widgets/add_ad_form_widgets.dart';
import 'package:etmam/features/ads/presentation/widgets/add_ad_sheets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ---------------------------------------------------------------------------
// صور المشروع / العقار
// ---------------------------------------------------------------------------

/// «صور المشروع · حتى 10 صور»: مربع «أضف صور» والصور بعده، بتنسحب لترتيبها.
class AddAdPhotosCard extends StatelessWidget {
  const AddAdPhotosCard({required this.title, required this.hint, required this.max, super.key});

  final String title;
  final String hint;
  final int max;

  static const double _tile = 98;

  Future<void> _pick(BuildContext context) async {
    final cubit = context.read<AddAdFormCubit>();
    final file = await getIt<MediaPicker>().pickImage();
    if (file == null) return;
    cubit.addPhotos([file.path], max: max);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final photos = context.selectAddAd((state) => state.draft?.photos ?? const <String>[]);
    final cubit = context.read<AddAdFormCubit>();
    return AddAdCard(
      title: title,
      hint: hint,
      children: [
        SizedBox(
          height: _tile,
          child: ReorderableListView.builder(
            scrollDirection: Axis.horizontal,
            buildDefaultDragHandles: false,
            proxyDecorator: (child, _, _) => Material(type: MaterialType.transparency, child: child),
            header: photos.length < max
                ? Padding(
                    padding: const EdgeInsetsDirectional.only(end: 10),
                    child: _AddPhotoTile(label: l10n.addAdAddPhotos, onTap: () => _pick(context)),
                  )
                : null,
            itemCount: photos.length,
            onReorderItem: cubit.movePhoto,
            itemBuilder: (context, index) => ReorderableDelayedDragStartListener(
              key: ValueKey(photos[index]),
              index: index,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(end: 10),
                child: _PhotoTile(
                  path: photos[index],
                  cover: index == 0,
                  onRemove: () => cubit.removePhoto(photos[index]),
                ),
              ),
            ),
          ),
        ),
        Text(l10n.addAdPhotosFooter, style: AddAdStyle.muted),
      ],
    );
  }
}

class _AddPhotoTile extends StatelessWidget {
  const _AddPhotoTile({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DashedBorder(
        color: AddAdStyle.tint(0.45),
        child: Container(
          width: AddAdPhotosCard._tile,
          height: AddAdPhotosCard._tile,
          decoration: BoxDecoration(color: AddAdStyle.tint(0.05), borderRadius: BorderRadius.circular(16)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppIcon(AppIcons.camera, size: 22, color: AppColors.primary),
              const SizedBox(height: 6),
              Text(
                label,
                style: AppTextStyles.tiny.copyWith(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({required this.path, required this.cover, required this.onRemove});

  final String path;
  final bool cover;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox.square(
        dimension: AddAdPhotosCard._tile,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.file(
              File(path),
              fit: BoxFit.cover,
              cacheWidth: 300,
              errorBuilder: (_, _, _) => const ColoredBox(color: AppColors.lavender),
            ),
            PositionedDirectional(
              top: 6,
              end: 6,
              child: Semantics(
                button: true,
                label: l10n.addAdRemove,
                child: GestureDetector(
                  onTap: onRemove,
                  child: Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: AppColors.ink.withValues(alpha: 0.55), shape: BoxShape.circle),
                    child: const AppIcon(AppIcons.x, size: 12, color: AppColors.white),
                  ),
                ),
              ),
            ),
            if (cover)
              PositionedDirectional(
                bottom: 6,
                start: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(gradient: AddAdStyle.gradient, borderRadius: BorderRadius.circular(8)),
                  child: Text(
                    l10n.addAdCover,
                    style: AppTextStyles.tiny.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// الدولة والمدينة
// ---------------------------------------------------------------------------

/// «الدولة*» و«المدينة*» جنب بعض.
class AddAdLocationFields extends StatelessWidget {
  const AddAdLocationFields({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final (country, city) = context.selectAddAd((state) => (state.draft?.country ?? Country.saudi, state.draft?.city));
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

// ---------------------------------------------------------------------------
// السعر ونسبة الحصة
// ---------------------------------------------------------------------------

/// «السعر» (AD-BS و AP): السعر المطلوب، قابل للتفاوض، ونسبة الحصة (مش بالخاص).
class AddAdPriceCard extends StatelessWidget {
  const AddAdPriceCard({required this.hint, super.key, this.withShare = true});

  final String hint;
  final bool withShare;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final draft = context.selectAddAd((state) => state.draft!);
    return AddAdCard(
      title: l10n.addAdPrice,
      children: [
        AddAdTextField(
          label: l10n.addAdAskingPrice,
          required: true,
          initialValue: draft.texts[AdFieldKey.price],
          hint: hint,
          suffix: draft.country.currencySymbol,
          keyboardType: TextInputType.number,
          inputFormatters: AddAdTextField.money,
          onChanged: (value) => cubit.setText(AdFieldKey.price, value),
        ),
        AddAdSwitchRow(
          title: l10n.addAdNegotiable,
          value: draft.negotiable,
          onChanged: (value) => cubit.setNegotiable(value: value),
        ),
        if (withShare) AddAdShareSelector(percent: draft.sharePercent, onChanged: cubit.setShare),
      ],
    );
  }
}

/// «نسبة الحصة المعروضة»: بيع كامل أو حصة جزئية بسلايدر واختصارات.
class AddAdShareSelector extends StatelessWidget {
  const AddAdShareSelector({required this.percent, required this.onChanged, super.key});

  final int percent;
  final ValueChanged<int> onChanged;

  static const List<int> _quick = [75, 50, 40, 25];
  static const int _defaultPartial = 40;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final partial = percent < 100;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AddAdLabel(l10n.addAdShareTitle),
        const SizedBox(height: 6),
        AddAdSegmented<bool>(
          options: [(false, l10n.addAdShareFull), (true, l10n.addAdSharePartial)],
          value: partial,
          onChanged: (value) => onChanged(value ? _defaultPartial : 100),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          alignment: Alignment.topCenter,
          child: !partial
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AddAdStyle.tint(0.05),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AddAdStyle.tint(0.25)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text(l10n.addAdShareQuestion, style: AddAdStyle.label)),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AddAdStyle.tint(0.4), width: 1.5),
                              ),
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '$percent',
                                      style: AppTextStyles.title.copyWith(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                    TextSpan(
                                      text: '%',
                                      style: AppTextStyles.bodyMd.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ],
                                ),
                                textDirection: TextDirection.ltr,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _ShareSlider(value: percent, onChanged: onChanged),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            for (final mark in const [1, 25, 50, 75, 99])
                              Text(
                                '$mark%',
                                textDirection: TextDirection.ltr,
                                style: AppTextStyles.tiny.copyWith(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textMuted,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            for (final (index, value) in _quick.indexed) ...[
                              if (index > 0) const SizedBox(width: 8),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => onChanged(value),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 180),
                                    padding: const EdgeInsets.symmetric(vertical: 6),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      gradient: value == percent ? AddAdStyle.gradient : null,
                                      color: value == percent ? null : AppColors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      border: value == percent ? null : Border.all(color: AppColors.borderInput),
                                    ),
                                    child: Text(
                                      '$value%',
                                      textDirection: TextDirection.ltr,
                                      style: AppTextStyles.caption.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: value == percent ? AppColors.white : AppColors.textMuted,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12)),
                          child: Text(
                            l10n.addAdShareNote(percent, 100 - percent),
                            style: AppTextStyles.captionMedium.copyWith(color: AppColors.primary, height: 1.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}

/// سلايدر 1–99: مسار 8 رمادي، تعبئة متدرّجة، ومقبض 26.
class _ShareSlider extends StatelessWidget {
  const _ShareSlider({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int> onChanged;

  static const double _thumb = 26;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth - _thumb;
        void update(Offset local) {
          var fraction = ((local.dx - _thumb / 2) / width).clamp(0.0, 1.0);
          if (rtl) fraction = 1 - fraction;
          onChanged((1 + fraction * 98).round());
        }

        final fraction = (value - 1) / 98;
        return Semantics(
          slider: true,
          value: '$value%',
          increasedValue: '${(value + 1).clamp(1, 99)}%',
          decreasedValue: '${(value - 1).clamp(1, 99)}%',
          onIncrease: () => onChanged((value + 1).clamp(1, 99)),
          onDecrease: () => onChanged((value - 1).clamp(1, 99)),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: (details) => update(details.localPosition),
            onHorizontalDragUpdate: (details) => update(details.localPosition),
            child: SizedBox(
              height: _thumb,
              child: Stack(
                alignment: AlignmentDirectional.centerStart,
                children: [
                  PositionedDirectional(
                    start: _thumb / 2,
                    end: _thumb / 2,
                    child: Container(
                      height: 8,
                      decoration: BoxDecoration(color: AppColors.borderInput, borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                  PositionedDirectional(
                    start: _thumb / 2,
                    child: Container(
                      width: width * fraction,
                      height: 8,
                      decoration: BoxDecoration(gradient: AddAdStyle.gradient, borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                  PositionedDirectional(
                    start: width * fraction,
                    child: Container(
                      width: _thumb,
                      height: _thumb,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.primary, width: 3),
                        boxShadow: const [BoxShadow(color: Color(0x334A0F8C), blurRadius: 8, offset: Offset(0, 3))],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// إعدادات السوم (AS)
// ---------------------------------------------------------------------------

/// «إعدادات السوم · بتتحدد مرة وحدة»: الافتتاح، أقل زيادة، أقل سعر، المدة، والموعد، ونسبة الحصة.
class AddAdAuctionSettingsCard extends StatelessWidget {
  const AddAdAuctionSettingsCard({required this.openingHint, super.key, this.now});

  final String openingHint;

  /// للتستات.
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final draft = context.selectAddAd((state) => state.draft!);
    final currency = draft.country.currencySymbol;
    final current = now ?? DateTime.now();
    final start = draft.auctionStartsAt ?? current;
    final end = draft.auctionEndsAt ?? start.add(draft.auctionDuration.duration);
    return AddAdCard(
      title: l10n.addAdAuctionSettings,
      hint: l10n.addAdAuctionSettingsHint,
      children: [
        AddAdTextField(
          label: l10n.addAdOpeningPrice,
          required: true,
          initialValue: draft.texts[AdFieldKey.openingPrice],
          hint: openingHint,
          suffix: currency,
          helper: l10n.addAdOpeningPriceHelper,
          keyboardType: TextInputType.number,
          inputFormatters: AddAdTextField.money,
          onChanged: (value) => cubit.setText(AdFieldKey.openingPrice, value),
        ),
        AddAdRow(
          start: AddAdTextField(
            label: l10n.addAdMinIncrement,
            required: true,
            initialValue: draft.texts[AdFieldKey.minIncrement],
            hint: '2,500',
            suffix: currency,
            keyboardType: TextInputType.number,
            inputFormatters: AddAdTextField.money,
            onChanged: (value) => cubit.setText(AdFieldKey.minIncrement, value),
          ),
          end: AddAdTextField(
            label: l10n.addAdReservePrice,
            initialValue: draft.texts[AdFieldKey.reservePrice],
            hint: l10n.addAdReservePriceHint,
            suffix: currency,
            keyboardType: TextInputType.number,
            inputFormatters: AddAdTextField.money,
            onChanged: (value) => cubit.setText(AdFieldKey.reservePrice, value),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AddAdLabel(l10n.addAdAuctionDuration, required: true),
            const SizedBox(height: 6),
            Row(
              children: [
                for (final (index, duration) in AuctionDuration.values.indexed) ...[
                  if (index > 0) const SizedBox(width: 8),
                  Expanded(
                    child: _DurationChip(
                      label: AddAdLabels.auctionDuration(l10n, duration),
                      selected: draft.auctionDuration == duration,
                      onTap: () => cubit.setAuctionDuration(duration),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
        AddAdRow(
          start: AddAdSelectField(
            label: l10n.addAdStartsAt,
            value: AuctionTimeLabel.of(l10n, start, now: current),
            onTap: () async {
              final picked = await showAuctionTimeSheet(
                context,
                initial: start,
                start: start,
                duration: draft.auctionDuration.duration,
                isStart: true,
              );
              if (picked != null) cubit.setAuctionStart(picked);
            },
          ),
          end: AddAdSelectField(
            label: l10n.addAdEndsAt,
            value: AuctionTimeLabel.of(l10n, end, now: current),
            onTap: () async {
              final picked = await showAuctionTimeSheet(
                context,
                initial: end,
                start: start,
                duration: draft.auctionDuration.duration,
                isStart: false,
              );
              if (picked != null) cubit.setAuctionEnd(picked);
            },
          ),
        ),
        AddAdInfoBox(text: l10n.addAdAntiSnipe, warning: true, icon: AppIcons.clock),
        AddAdShareSelector(percent: draft.sharePercent, onChanged: cubit.setShare),
      ],
    );
  }
}

class _DurationChip extends StatelessWidget {
  const _DurationChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: selected ? AddAdStyle.gradient : null,
            color: selected ? null : AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: selected ? null : Border.all(color: AppColors.borderInput),
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.caption.copyWith(
              fontWeight: FontWeight.w700,
              color: selected ? AppColors.white : AppColors.textMuted,
              height: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// بيانات القسم / تفاصيل العقار / شروط الإيجار
// ---------------------------------------------------------------------------

/// خانات من السيرفر، كل اتنين بصف.
class AddAdSpecGrid extends StatelessWidget {
  const AddAdSpecGrid({required this.fields, super.key});

  final List<AdSpecField> fields;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddAdFormCubit>();
    final texts = cubit.state.draft?.texts ?? const <String, String>{};
    Widget field(AdSpecField spec) => AddAdTextField(
      key: ValueKey(spec.key),
      label: spec.label,
      hint: spec.hint,
      initialValue: texts[spec.key],
      onChanged: (value) => cubit.setText(spec.key, value),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var index = 0; index < fields.length; index += 2) ...[
          if (index > 0) const SizedBox(height: 14),
          if (index + 1 < fields.length)
            AddAdRow(start: field(fields[index]), end: field(fields[index + 1]))
          else
            field(fields[index]),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// الملكية والإيجار
// ---------------------------------------------------------------------------

class AddAdOwnershipCard extends StatelessWidget {
  const AddAdOwnershipCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final draft = context.selectAddAd((state) => state.draft!);
    final currency = draft.country.currencySymbol;
    final leaseEnd = draft.leaseEndsAt;

    Widget dateField(String label) => AddAdSelectField(
      label: label,
      value: leaseEnd == null ? null : ArabicDate.long(leaseEnd),
      hint: l10n.addAdPickDate,
      onTap: () async {
        final picked = await showAddAdDateSheet(
          context,
          title: label,
          subtitle: l10n.addAdOwnership,
          initial: leaseEnd,
        );
        if (picked != null) cubit.setLeaseEnd(picked);
      },
    );

    return AddAdCard(
      title: l10n.addAdOwnership,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AddAdLabel(l10n.addAdOwnershipQuestion),
            const SizedBox(height: 6),
            AddAdSegmented<PropertyOwnership>(
              options: [for (final value in PropertyOwnership.values) (value, AddAdLabels.ownership(l10n, value))],
              value: draft.ownership,
              onChanged: cubit.setOwnership,
            ),
          ],
        ),
        ...switch (draft.ownership) {
          PropertyOwnership.owned => [
            AddAdSwitchRow(
              title: l10n.addAdDeedAvailable,
              value: draft.deedAvailable,
              onChanged: (value) => cubit.setDeedAvailable(value: value),
            ),
            AddAdInfoBox(text: l10n.addAdOwnedNote),
          ],
          PropertyOwnership.leased => [
            AddAdRow(
              start: AddAdTextField(
                label: l10n.addAdAnnualRent,
                hint: '120,000',
                suffix: currency,
                initialValue: draft.texts[AdFieldKey.annualRent],
                keyboardType: TextInputType.number,
                inputFormatters: AddAdTextField.money,
                onChanged: (value) => cubit.setText(AdFieldKey.annualRent, value),
              ),
              end: AddAdTextField(
                label: l10n.addAdLeaseRemaining,
                hint: l10n.addAdLeaseRemainingHint,
                initialValue: draft.texts[AdFieldKey.leaseYears],
                onChanged: (value) => cubit.setText(AdFieldKey.leaseYears, value),
              ),
            ),
            dateField(l10n.addAdLeaseEnd),
          ],
          PropertyOwnership.leaseExpired => [
            AddAdTextField(
              label: l10n.addAdLastAnnualRent,
              hint: '120,000',
              suffix: currency,
              initialValue: draft.texts[AdFieldKey.annualRent],
              keyboardType: TextInputType.number,
              inputFormatters: AddAdTextField.money,
              onChanged: (value) => cubit.setText(AdFieldKey.annualRent, value),
            ),
            dateField(l10n.addAdContractEnd),
            AddAdInfoBox(text: l10n.addAdExpiredNote, warning: true),
          ],
        },
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// يشمل البيع / المرافق والمزايا
// ---------------------------------------------------------------------------

class AddAdOptionsCard extends StatelessWidget {
  const AddAdOptionsCard({required this.title, required this.hint, required this.addLabel, super.key});

  final String title;
  final String hint;
  final String addLabel;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddAdFormCubit>();
    final options = context.selectAddAd((state) => state.options);
    final selected = context.selectAddAd((state) => state.draft?.includes ?? const <String>{});
    return AddAdCard(
      title: title,
      hint: hint,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final option in options)
              AddAdChip(label: option, selected: selected.contains(option), onTap: () => cubit.toggleOption(option)),
            AddAdAddChip(
              label: addLabel,
              onTap: () async {
                final value = await showAddAdTextSheet(context, title: addLabel);
                if (value != null) cubit.addCustomOption(value);
              },
            ),
          ],
        ),
      ],
    );
  }
}

/// شيت نص قصير («أضف عنصر»). بيرجع النص أو null.
Future<String?> showAddAdTextSheet(BuildContext context, {required String title}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.white,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    builder: (context) => _TextSheet(title: title),
  );
}

class _TextSheet extends StatefulWidget {
  const _TextSheet({required this.title});

  final String title;

  @override
  State<_TextSheet> createState() => _TextSheetState();
}

class _TextSheetState extends State<_TextSheet> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final value = _controller.text.trim();
    if (value.isNotEmpty) Navigator.of(context).pop(value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 12, 20, 24 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(color: AppColors.borderInput, borderRadius: BorderRadius.circular(3)),
            ),
          ),
          const SizedBox(height: 16),
          Text(widget.title, style: AppTextStyles.title.copyWith(color: AppColors.ink, height: 1.2)),
          const SizedBox(height: 14),
          ListenableBuilder(
            listenable: _controller,
            builder: (context, _) => TextField(
              controller: _controller,
              autofocus: true,
              maxLength: 40,
              style: AddAdStyle.input,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              decoration: addAdInputDecoration(hint: l10n.addAdOptionHint),
            ),
          ),
          const SizedBox(height: 16),
          ListenableBuilder(
            listenable: _controller,
            builder: (context, _) => EtmamPillButton(
              label: l10n.addAdAddAction,
              iconAsset: AppIcons.plus,
              onPressed: _controller.text.trim().isEmpty ? null : _submit,
              labelStyle: AppTextStyles.title.copyWith(fontSize: 15.5, height: 1.2),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// التراخيص والمستندات
// ---------------------------------------------------------------------------

class AddAdLicensesCard extends StatelessWidget {
  const AddAdLicensesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final licenses = context.selectAddAd((state) => state.draft?.licenses ?? const <AdLicense>[]);
    return AddAdCard(
      title: l10n.addAdLicenses,
      hint: l10n.addAdLicensesHint,
      children: [
        for (final license in licenses)
          _LicenseRow(
            license: license,
            name: AddAdLabels.license(l10n, license.key),
            onToggle: (value) => cubit.toggleLicense(license.key, active: value),
            onPickDate: () async {
              final picked = await showAddAdDateSheet(
                context,
                title: l10n.addAdLicenseExpiry,
                subtitle: AddAdLabels.license(l10n, license.key),
                initial: license.expiresAt,
                quickPicks: true,
              );
              if (picked != null) cubit.setLicenseExpiry(license.key, picked);
            },
          ),
      ],
    );
  }
}

class _LicenseRow extends StatelessWidget {
  const _LicenseRow({required this.license, required this.name, required this.onToggle, required this.onPickDate});

  final AdLicense license;
  final String name;
  final ValueChanged<bool> onToggle;
  final VoidCallback onPickDate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final expiresAt = license.expiresAt;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AddAdStyle.label.copyWith(height: 1.2)),
                const SizedBox(height: 3),
                if (license.active)
                  GestureDetector(
                    onTap: onPickDate,
                    behavior: HitTestBehavior.opaque,
                    child: Text(
                      expiresAt == null ? l10n.addAdPickExpiry : l10n.addAdExpiresOn(ArabicDate.long(expiresAt)),
                      style: AppTextStyles.tinyMedium.copyWith(color: AppColors.primary, height: 1.2),
                    ),
                  )
                else
                  Text(l10n.addAdNotValid, style: AddAdStyle.muted),
              ],
            ),
          ),
          const SizedBox(width: 10),
          AddAdSwitch(value: license.active, onChanged: onToggle, semanticLabel: name),
        ],
      ),
    );
  }
}

class AddAdDocumentsCard extends StatelessWidget {
  const AddAdDocumentsCard({required this.hint, super.key});

  final String hint;

  Future<void> _pick(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final file = await getIt<MediaPicker>().pickDocument();
    if (file == null || !context.mounted) return;
    if (file.sizeBytes > MediaPicker.maxDocumentBytes) {
      context.showSnack(l10n.addAdFileTooLarge, isError: true);
      return;
    }
    cubit.addDocument(file.path);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final documents = context.selectAddAd((state) => state.draft?.documents ?? const <String>[]);
    return AddAdCard(
      title: l10n.addAdDocuments,
      hint: hint,
      children: [
        for (final path in documents)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
            child: Row(
              children: [
                const AppIcon(AppIcons.file, size: 18, color: AppColors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    path.split(RegExp(r'[\\/]')).last,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AddAdStyle.label,
                  ),
                ),
                IconButton(
                  onPressed: () => cubit.removeDocument(path),
                  tooltip: l10n.addAdRemove,
                  visualDensity: VisualDensity.compact,
                  icon: const AppIcon(AppIcons.x, size: 14, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        AddAdUploadBox(
          icon: AppIcons.file,
          title: l10n.addAdDocumentsTitle,
          subtitle: l10n.addAdDocumentsSubtitle,
          onTap: () => _pick(context),
        ),
      ],
    );
  }
}

/// مربع رفع منقّط (المستندات، صورة الغلاف).
class AddAdUploadBox extends StatelessWidget {
  const AddAdUploadBox({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
    this.color = AppColors.primary,
  });

  final String icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  /// بنفسجي افتراضياً، وبرتقالي بصور إعلانات الحسابات التجارية.
  final Color color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DashedBorder(
        color: color == AppColors.primary ? AddAdStyle.tint(0.4) : color.withValues(alpha: 0.5),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
          decoration: BoxDecoration(
            color: color == AppColors.primary ? AddAdStyle.tint(0.04) : color.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              AppIcon(icon, color: color),
              const SizedBox(height: 6),
              Text(
                title,
                textAlign: TextAlign.center,
                style: AddAdStyle.label.copyWith(color: color, height: 1.2),
              ),
              const SizedBox(height: 6),
              Text(subtitle, textAlign: TextAlign.center, style: AddAdStyle.muted),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// الخريطة
// ---------------------------------------------------------------------------

/// «الموقع على الخريطة»: خريطة مبسّطة ودبوس بالنص.
class AddAdMapCard extends StatelessWidget {
  const AddAdMapCard({required this.caption, super.key});

  final String caption;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AddAdCard(
      title: l10n.addAdMapTitle,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            height: 140,
            child: Stack(
              fit: StackFit.expand,
              children: [
                const CustomPaint(painter: _MapPainter()),
                Center(
                  child: Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      gradient: AddAdStyle.gradient,
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: Color(0x404A0F8C), blurRadius: 12, offset: Offset(0, 6))],
                    ),
                    child: const AppIcon(AppIcons.mapPin, size: 20, color: AppColors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
        Row(
          children: [
            const AppIcon(AppIcons.mapPin, size: 14, color: AppColors.primary),
            const SizedBox(width: 6),
            Expanded(
              child: Text(caption, style: AppTextStyles.captionMedium.copyWith(color: AppColors.primary, height: 1.2)),
            ),
          ],
        ),
      ],
    );
  }
}

class _MapPainter extends CustomPainter {
  const _MapPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFFEDEBF5));
    final road = Paint()
      ..color = AppColors.white
      ..strokeCap = StrokeCap.round;
    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2)
      ..rotate(-0.35);
    for (final (offset, width) in const [(-70.0, 14.0), (10.0, 9.0), (80.0, 6.0)]) {
      road.strokeWidth = width;
      canvas.drawLine(Offset(-size.width, offset), Offset(size.width, offset), road);
    }
    for (final (offset, width) in const [(-120.0, 7.0), (-10.0, 12.0), (110.0, 8.0)]) {
      road.strokeWidth = width;
      canvas.drawLine(Offset(offset, -size.height), Offset(offset, size.height), road);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ---------------------------------------------------------------------------
// الإيجار: مدد الإيجار والأسعار
// ---------------------------------------------------------------------------

class AddAdRentPeriodsCard extends StatelessWidget {
  const AddAdRentPeriodsCard({required this.spec, super.key});

  final RentFormSpec spec;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final draft = context.selectAddAd((state) => state.draft!);
    return FormField<Set<RentPeriod>>(
      key: ValueKey(draft.periods),
      initialValue: draft.periods,
      validator: (value) => (value ?? const {}).isEmpty ? l10n.addAdPeriodRequired : null,
      builder: (field) => AddAdCard(
        title: l10n.addAdRentPeriods,
        hint: l10n.addAdRentPeriodsHint,
        children: [
          for (final period in RentPeriod.values)
            _PeriodRow(
              period: period,
              enabled: draft.periods.contains(period),
              hint: spec.periodHints[period] ?? '',
              currency: draft.country.currencySymbol,
              initialValue: draft.texts[AdFieldKey.period(period)],
              onToggle: () => cubit.togglePeriod(period),
              onChanged: (value) => cubit.setText(AdFieldKey.period(period), value),
            ),
          if (field.errorText case final error?)
            Text(error, style: AppTextStyles.tinyMedium.copyWith(color: AppColors.error, height: 1.2)),
        ],
      ),
    );
  }
}

class _PeriodRow extends StatelessWidget {
  const _PeriodRow({
    required this.period,
    required this.enabled,
    required this.hint,
    required this.currency,
    required this.initialValue,
    required this.onToggle,
    required this.onChanged,
  });

  final RentPeriod period;
  final bool enabled;
  final String hint;
  final String currency;
  final String? initialValue;
  final VoidCallback onToggle;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final title = AddAdLabels.rentPeriod(l10n, period);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: enabled ? AddAdStyle.tint(0.05) : AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: enabled ? AddAdStyle.tint(0.35) : AppColors.borderInput),
      ),
      child: AnimatedSize(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        alignment: Alignment.topCenter,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.bodyMd.copyWith(
                      fontWeight: FontWeight.w700,
                      color: enabled ? AppColors.primary : AppColors.ink,
                      height: 1.2,
                    ),
                  ),
                ),
                AddAdSwitch(value: enabled, onChanged: (_) => onToggle(), semanticLabel: title),
              ],
            ),
            if (enabled) ...[
              const SizedBox(height: 10),
              AddAdTextField(
                label: AddAdLabels.periodPriceLabel(l10n, period),
                required: true,
                hint: hint,
                initialValue: initialValue,
                suffix: '$currency / ${AddAdLabels.periodUnit(l10n, period)}',
                keyboardType: TextInputType.number,
                inputFormatters: AddAdTextField.money,
                onChanged: onChanged,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// المشروع الخاص
// ---------------------------------------------------------------------------

/// «إعلان سرّي» فوق بيانات المشروع الخاص.
class AddAdPrivateBanner extends StatelessWidget {
  const AddAdPrivateBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AddAdStyle.tint(0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AddAdStyle.tint(0.25)),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(gradient: AddAdStyle.gradient, borderRadius: BorderRadius.circular(14)),
            child: const AppIcon(AppIcons.shield, size: 20, color: AppColors.white),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.addAdPrivateBannerTitle,
                  style: AppTextStyles.bodyMd.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  l10n.addAdPrivateBannerBody,
                  style: AppTextStyles.captionMedium.copyWith(color: AppColors.textMuted, height: 1.2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// «طريقة التواصل · اختار وحدة على الأقل»: شات داخل التطبيق، وواتساب برقمه.
class AddAdContactCard extends StatelessWidget {
  const AddAdContactCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final draft = context.selectAddAd((state) => state.draft!);
    return FormField<bool>(
      key: ValueKey((draft.contactChat, draft.contactWhatsapp)),
      initialValue: draft.contactChat || draft.contactWhatsapp,
      validator: (value) => value ?? false ? null : l10n.addAdContactRequired,
      builder: (field) => AddAdCard(
        title: l10n.addAdContact,
        hint: l10n.addAdContactHint,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
            child: AddAdSwitchRow(
              title: l10n.addAdContactChat,
              subtitle: l10n.addAdContactChatHint,
              icon: AppIcons.chat,
              boxed: true,
              value: draft.contactChat,
              onChanged: (value) => cubit.setContactChat(value: value),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AddAdSwitchRow(
                    title: l10n.addAdContactWhatsapp,
                    icon: AppIcons.whatsapp,
                    boxed: true,
                    value: draft.contactWhatsapp,
                    onChanged: (value) => cubit.setContactWhatsapp(value: value),
                  ),
                  if (draft.contactWhatsapp) ...[
                    const SizedBox(height: 10),
                    AddAdTextField(
                      label: l10n.addAdWhatsappNumber,
                      required: true,
                      hint: '${draft.country.dialCode} ${draft.country.phoneHint}',
                      initialValue: draft.texts[AdFieldKey.whatsapp],
                      keyboardType: TextInputType.phone,
                      textDirection: TextDirection.ltr,
                      validator: (value) {
                        final digits = (value ?? '').replaceAll(RegExp('[^0-9]'), '');
                        if (digits.isEmpty) return l10n.addAdRequired;
                        return digits.length < draft.country.phoneLength ? l10n.addAdInvalidPhone : null;
                      },
                      onChanged: (value) => cubit.setText(AdFieldKey.whatsapp, value),
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (field.errorText case final error?)
            Text(error, style: AppTextStyles.tinyMedium.copyWith(color: AppColors.error, height: 1.2)),
        ],
      ),
    );
  }
}

/// «صورة الغلاف · اختياري · بتظهر مموّهة».
class AddAdCoverCard extends StatelessWidget {
  const AddAdCoverCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AddAdFormCubit>();
    final cover = context.selectAddAd((state) => state.draft?.coverPhoto);
    Future<void> pick() async {
      final file = await getIt<MediaPicker>().pickImage();
      if (file != null) cubit.setCover(file.path);
    }

    return AddAdCard(
      title: l10n.addAdCoverTitle,
      hint: l10n.addAdCoverHint,
      children: [
        if (cover == null)
          AddAdUploadBox(
            icon: AppIcons.camera,
            title: l10n.addAdCoverUpload,
            subtitle: l10n.addAdCoverUploadHint,
            onTap: pick,
          )
        else
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: 140,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.file(
                    File(cover),
                    fit: BoxFit.cover,
                    cacheWidth: 600,
                    errorBuilder: (_, _, _) => const ColoredBox(color: AppColors.lavender),
                  ),
                  PositionedDirectional(
                    top: 8,
                    end: 8,
                    child: Row(
                      children: [
                        _CoverAction(icon: AppIcons.edit, label: l10n.addAdChange, onTap: pick),
                        const SizedBox(width: 6),
                        _CoverAction(icon: AppIcons.trash, label: l10n.addAdRemove, onTap: () => cubit.setCover(null)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _CoverAction extends StatelessWidget {
  const _CoverAction({required this.icon, required this.label, required this.onTap});

  final String icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: AppColors.ink.withValues(alpha: 0.55), shape: BoxShape.circle),
          child: AppIcon(icon, size: 15, color: AppColors.white),
        ),
      ),
    );
  }
}
