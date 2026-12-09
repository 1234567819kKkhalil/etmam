import 'dart:async';

import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/ads/presentation/cubit/my_ads_cubit.dart';
import 'package:etmam/features/ads/presentation/widgets/business_ads_tab.dart';
import 'package:etmam/features/ads/presentation/widgets/my_ads_tab.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';
import 'package:etmam/features/auction/presentation/cubit/deals_cubits.dart';
import 'package:etmam/features/auction/presentation/widgets/deals_widgets.dart';
import 'package:etmam/features/auction/presentation/widgets/my_bids_tab.dart';
import 'package:etmam/features/auction/presentation/widgets/received_bids_tab.dart';
import 'package:etmam/features/auth/presentation/account_type_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// DL01 / DL02 / DL03 / DL04 · «صفقاتي»: الهيدر والأرقام، التابات الثلاثة، ومحتوى كل تاب.
/// الحسابات التجارية (DL00): تاب رابع بالأول «إعلانات الوكالة / الموزّع / المصنع».
class DealsPage extends StatelessWidget {
  const DealsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final business = getIt<SessionManager>().businessAccount;
    return MultiBlocListener(
      listeners: [
        // أي تغيير بالسومات أو الإعلانات بيحدّث الأرقام فوق
        BlocListener<MyAdsCubit, MyAdsState>(
          listenWhen: (previous, current) => previous.counts != current.counts,
          listener: (context, _) => unawaited(context.read<DealsCubit>().loadSummary()),
        ),
        BlocListener<MyAuctionsCubit, PhasedState<MyAuction>>(
          listenWhen: (previous, current) => previous.live != current.live || previous.ended != current.ended,
          listener: (context, _) => unawaited(context.read<DealsCubit>().loadSummary()),
        ),
      ],
      child: BlocBuilder<DealsCubit, DealsState>(
        builder: (context, state) {
          final summary = state.summary;
          return Scaffold(
            backgroundColor: AppColors.scaffold,
            body: Column(
              children: [
                DealsHeader(
                  summary: summary,
                  subtitle: summary != null && summary.myAds == 0 && summary.myBids == 0
                      ? l10n.dealsSubtitleEmpty
                      : l10n.dealsSubtitle,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: DealsTabs(
                    selected: state.tab,
                    onSelect: context.read<DealsCubit>().selectTab,
                    businessLabel: business == null ? null : l10n.dealsBusinessTab(business.apiValue),
                  ),
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: KeyedSubtree(
                      key: ValueKey(state.tab),
                      child: switch (state.tab) {
                        DealsTab.business => const BusinessAdsTab(),
                        DealsTab.myBids => const MyBidsTab(),
                        DealsTab.received => const ReceivedBidsTab(),
                        DealsTab.myAds => const MyAdsTab(),
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
