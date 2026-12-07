import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/features/home/presentation/cubit/home_cubit.dart';
import 'package:etmam/features/home/presentation/cubit/home_state.dart';
import 'package:etmam/features/shell/presentation/widgets/etmam_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// الهيكل اللي بيحمل التابات الأربعة والبوتم نفيجيشن.
/// كل تاب إله Navigator خاص فيه (بيحفظ مكانه لما ترجعله).
class MainShell extends StatelessWidget {
  const MainShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  void _onTab(int index) {
    // الضغط على نفس التاب بيرجعه لأول صفحة فيه
    shell.goBranch(index, initialLocation: index == shell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: BlocSelector<HomeCubit, HomeState, int>(
        selector: (state) => state.feed?.unreadMessages ?? 0,
        builder: (context, unread) => EtmamBottomBar(
          currentIndex: shell.currentIndex,
          unreadMessages: unread,
          onTabSelected: _onTab,
          onAdd: () => context.push(AppRoutes.addListing),
        ),
      ),
    );
  }
}
