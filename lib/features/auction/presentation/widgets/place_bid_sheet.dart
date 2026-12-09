import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/utils/thousands_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/auction/presentation/cubit/place_bid_cubit.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// SB01–SB03 · «قدّم سومك». بيرجع السوم بعد ما انضاف السوم، أو null إذا سكّرها.
Future<AuctionInfo?> showPlaceBidSheet(
  BuildContext context, {
  required String auctionId,
  required ProjectDetails project,
  required AuctionInfo auction,
}) {
  return showModalBottomSheet<AuctionInfo>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.white,
    barrierColor: AppColors.shade.withValues(alpha: 0.55),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    sheetAnimationStyle: const AnimationStyle(duration: Duration(milliseconds: 320), curve: Curves.easeOutCubic),
    builder: (_) => BlocProvider(
      create: (_) => getIt<PlaceBidCubit>(param1: auctionId, param2: auction),
      child: _PlaceBidSheet(project: project),
    ),
  );
}

class _PlaceBidSheet extends StatefulWidget {
  const _PlaceBidSheet({required this.project});

  final ProjectDetails project;

  @override
  State<_PlaceBidSheet> createState() => _PlaceBidSheetState();
}

class _PlaceBidSheetState extends State<_PlaceBidSheet> {
  late final PlaceBidCubit _cubit = context.read<PlaceBidCubit>();
  late final TextEditingController _amount = TextEditingController(
    text: ThousandsFormatter.format(_cubit.state.auction.minNextBid),
  );

  Country get _country => widget.project.country;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _quickAdd(num step) {
    unawaited(HapticFeedback.selectionClick());
    _cubit.add(step);
    final amount = _cubit.state.amount;
    _amount.text = amount == null ? '' : ThousandsFormatter.format(amount);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final project = widget.project;
    String money(num value) => CurrencyFormatter.format(value, _country);

    return BlocConsumer<PlaceBidCubit, PlaceBidState>(
      listenWhen: (previous, current) =>
          previous.placed != current.placed || (current.errorMessage != null && !current.submitting),
      listener: (context, state) {
        final placed = state.placed;
        if (placed != null) {
          Navigator.of(context).pop(placed);
        } else if (state.errorMessage != null) {
          context.showSnack(state.errorMessage!, isError: true);
        }
      },
      builder: (context, state) {
        final auction = state.auction;
        return Padding(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 24 + MediaQuery.viewInsetsOf(context).bottom),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(color: AppColors.borderSubtle, borderRadius: BorderRadius.circular(2)),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
                      child: const AppIcon(AppIcons.gavel, size: 16, color: AppColors.white),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(l10n.placeBid, style: AppTextStyles.h2.copyWith(color: AppColors.ink, height: 1.2)),
                    ),
                    Semantics(
                      button: true,
                      label: l10n.close,
                      child: Material(
                        color: AppColors.surfaceSoft,
                        shape: const CircleBorder(),
                        child: InkWell(
                          onTap: () => Navigator.of(context).pop(),
                          customBorder: const CircleBorder(),
                          child: const SizedBox.square(
                            dimension: 36,
                            child: Center(child: AppIcon(AppIcons.x, size: 16, color: AppColors.ink)),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text('${project.title} · #${project.number}', style: _muted(13)),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    children: [
                      _InfoRow(label: l10n.currentBidTop, value: money(auction.currentBid), color: AppColors.primary),
                      const SizedBox(height: 10),
                      _InfoRow(
                        label: l10n.minAllowedIncrement,
                        value: money(auction.minIncrement),
                        color: AppColors.ink,
                      ),
                      const SizedBox(height: 10),
                      _InfoRow(
                        label: l10n.minAllowedBid,
                        value: money(auction.minNextBid),
                        color: AppColors.primaryVivid,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.yourBidAmount,
                  style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.2),
                ),
                const SizedBox(height: 14),
                _AmountInput(controller: _amount, validity: state.validity, currency: _country.currencySymbol),
                const SizedBox(height: 14),
                _ValidationMessage(
                  validity: state.validity,
                  hint: l10n.bidHint(money(auction.minIncrement)),
                  error: l10n.bidTooLow(money(auction.minNextBid)),
                  ok: l10n.bidValid,
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    for (final (index, step) in _cubit.quickSteps.indexed) ...[
                      if (index > 0) const SizedBox(width: 8),
                      Expanded(
                        child: _QuickChip(
                          label: '+${CurrencyFormatter.digits(step, _country)}',
                          onTap: () => _quickAdd(step),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 14),
                _ConfirmButton(enabled: state.canSubmit, loading: state.submitting, onTap: _cubit.submit),
                const SizedBox(height: 14),
                Text(l10n.bidCommitment, textAlign: TextAlign.center, style: _muted(11.5)),
              ],
            ),
          ),
        );
      },
    );
  }

  static TextStyle _muted(double size) => AppTextStyles.caption.copyWith(
    fontSize: size,
    fontWeight: FontWeight.w500,
    color: AppColors.textMuted,
    height: 1.2,
  );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(label, style: AppTextStyles.labelMd.copyWith(color: AppColors.textMuted, height: 1.2)),
        ),
        Text(
          value,
          style: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w700, color: color, height: 1.2),
        ),
      ],
    );
  }
}

/// حقل المبلغ: أبيض بحد بنفسجي (SB01)، أحمر فاتح بـ ✕ (SB02)، بنفسجي فاتح بـ ✓ (SB03).
class _AmountInput extends StatelessWidget {
  const _AmountInput({required this.controller, required this.validity, required this.currency});

  final TextEditingController controller;
  final BidValidity validity;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final (background, border, width, textColor) = switch (validity) {
      BidValidity.untouched => (AppColors.white, AppColors.primary, 1.5, AppColors.ink),
      BidValidity.tooLow => (AppColors.expiredSoft, AppColors.expired, 2.0, AppColors.expired),
      BidValidity.valid => (AppColors.lilac, AppColors.primaryVivid, 2.0, AppColors.ink),
    };
    final cubit = context.read<PlaceBidCubit>();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border, width: width),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              inputFormatters: [ThousandsFormatter()],
              onChanged: (text) => cubit.setAmount(ThousandsFormatter.parse(text)),
              style: AppTextStyles.h2.copyWith(fontSize: 24, color: textColor, height: 1.2),
              decoration: InputDecoration(
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isCollapsed: true,
                hintText: '0',
                hintStyle: AppTextStyles.h2.copyWith(fontSize: 24, color: AppColors.borderStrong, height: 1.2),
              ),
            ),
          ),
          Text(
            currency,
            style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.textMuted, height: 1.2),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            child: validity == BidValidity.untouched
                ? const SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsetsDirectional.only(start: 8),
                    child: Container(
                      width: 22,
                      height: 22,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: border, shape: BoxShape.circle),
                      child: AppIcon(
                        validity == BidValidity.valid ? AppIcons.check : AppIcons.x,
                        size: 12,
                        color: AppColors.white,
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _ValidationMessage extends StatelessWidget {
  const _ValidationMessage({required this.validity, required this.hint, required this.error, required this.ok});

  final BidValidity validity;
  final String hint;
  final String error;
  final String ok;

  @override
  Widget build(BuildContext context) {
    final (text, icon, color) = switch (validity) {
      BidValidity.untouched => (hint, AppIcons.info, AppColors.textMuted),
      BidValidity.tooLow => (error, AppIcons.info, AppColors.expired),
      BidValidity.valid => (ok, AppIcons.check, AppColors.primaryVivid),
    };
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: Row(
        key: ValueKey(validity),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: AppIcon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.caption.copyWith(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: color,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickChip extends StatelessWidget {
  const _QuickChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceSoft,
      shape: const StadiumBorder(side: BorderSide(color: AppColors.borderSubtle)),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: SizedBox(
          height: 38,
          child: Center(
            child: Text(
              label,
              textDirection: TextDirection.ltr,
              style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary, height: 1.2),
            ),
          ),
        ),
      ),
    );
  }
}

/// «تأكيد السوم»: برتقالي بدائرة سهم، ورمادي لما المبلغ أقل من المسموح.
class _ConfirmButton extends StatelessWidget {
  const _ConfirmButton({required this.enabled, required this.loading, required this.onTap});

  final bool enabled;
  final bool loading;
  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      height: 58,
      decoration: BoxDecoration(
        color: enabled || loading ? AppColors.secondary : AppColors.surfaceSunken,
        borderRadius: BorderRadius.circular(29),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(29),
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: 24, end: 8),
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (!enabled && !loading) ...[
                        const AppIcon(AppIcons.gavel, size: 18, color: AppColors.textMuted),
                        const SizedBox(width: 8),
                      ],
                      Text(
                        l10n.confirmBid,
                        style: AppTextStyles.title.copyWith(
                          color: enabled || loading ? AppColors.white : AppColors.textMuted,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: enabled || loading ? 1 : 0,
                  child: Container(
                    width: 42,
                    height: 42,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: AppColors.white.withValues(alpha: 0.18), shape: BoxShape.circle),
                    child: loading
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.white),
                          )
                        : Text('←', style: AppTextStyles.title.copyWith(color: AppColors.white, height: 1)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
