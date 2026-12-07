import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/widgets/etmam_action_sheet.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_feedback_cubits.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_common.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_profile_sections.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// «عرض الكل» · كل تقييمات البائع بشيت، وبيحمّل الجاية لما يوصل لآخرها.
class SellerReviewsSheet extends StatelessWidget {
  const SellerReviewsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<SellerReviewsCubit, SellerReviewsState>(
      builder: (context, state) {
        final cubit = context.read<SellerReviewsCubit>();
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EtmamSheetHeader(title: l10n.sellerTabReviews),
            const SizedBox(height: 16),
            switch (state.status) {
              LoadStatus.loading => Column(
                children: [
                  for (var i = 0; i < 3; i++) ...[
                    if (i > 0) const SizedBox(height: 12),
                    const EtmamSkeleton(height: 103, radius: 22),
                  ],
                ],
              ),
              LoadStatus.failure => Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Column(
                  children: [
                    Text(state.errorMessage ?? l10n.genericError, style: SellerText.muted, textAlign: TextAlign.center),
                    TextButton(onPressed: cubit.load, child: Text(l10n.retry)),
                  ],
                ),
              ),
              LoadStatus.ready when state.items.isEmpty => Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Text(l10n.sellerNoReviews, style: SellerText.muted, textAlign: TextAlign.center),
              ),
              LoadStatus.ready => Column(
                children: [
                  for (final (index, review) in state.items.indexed) ...[
                    if (index > 0) const SizedBox(height: 12),
                    SellerReviewCard(review: review),
                  ],
                  if (state.hasMore)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: state.loadingMore
                          ? const Center(child: CircularProgressIndicator(color: AppColors.primary, strokeWidth: 2.4))
                          : TextButton(onPressed: cubit.loadMore, child: Text(l10n.seeAll)),
                    ),
                ],
              ),
            },
          ],
        );
      },
    );
  }
}
