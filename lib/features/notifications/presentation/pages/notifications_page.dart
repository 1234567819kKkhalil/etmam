import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/notifications/domain/entities/app_notification.dart';
import 'package:etmam/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:etmam/features/notifications/presentation/notifications_ui.dart';
import 'package:etmam/features/notifications/presentation/widgets/notification_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// NT01 / NT02 · الإشعارات: الهيدر البنفسجي، تابات بتنسحب، والإشعارات مقسّمة «اليوم» و«أمس».
class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  /// الضغط على الإشعار: بيصير مقروء وبيفتح المكان المناسب.
  static void _open(BuildContext context, AppNotification notification) {
    unawaited(context.read<NotificationsCubit>().markRead(notification));
    final target = notification.target;
    final route = switch (notification.type) {
      NotificationType.message => target.userId == null ? null : AppRoutes.chatWith(target.userId!),
      NotificationType.newFollower => target.userId == null ? null : AppRoutes.sellerProfile(target.userId!),
      NotificationType.blocked || NotificationType.account => null,
      _ => target.listingRoute,
    };
    if (route != null) unawaited(context.push(route));
  }

  /// الزر الصغير: «تواصل مع البائع» بيفتح الشات، والباقي صفحة السوم.
  static void _action(BuildContext context, AppNotification notification) {
    final userId = notification.target.userId;
    if (notification.type == NotificationType.auctionWon && userId != null) {
      unawaited(context.read<NotificationsCubit>().markRead(notification));
      unawaited(context.push(AppRoutes.chatWith(userId)));
      return;
    }
    _open(context, notification);
  }

  static Future<void> _markAll(BuildContext context) async {
    final cubit = context.read<NotificationsCubit>();
    if (cubit.state.unreadTotal == 0) return;
    unawaited(HapticFeedback.lightImpact());
    final ok = await cubit.markAllRead();
    if (!context.mounted) return;
    if (ok) {
      showEtmamToast(context, title: context.l10n.allMarkedRead);
    } else {
      context.showSnack(cubit.state.errorMessage ?? context.l10n.genericError, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotificationsCubit>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.surfaceSoft,
        body: BlocBuilder<NotificationsCubit, NotificationsState>(
          builder: (context, state) {
            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () => cubit.load(silent: true),
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: _Header(unread: state.unreadTotal, onMarkAll: () => unawaited(_markAll(context))),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: _Tabs(
                        state: state,
                        onSelect: (category) {
                          unawaited(HapticFeedback.selectionClick());
                          unawaited(cubit.selectCategory(category));
                        },
                      ),
                    ),
                  ),
                  ..._list(context, state),
                  SliverToBoxAdapter(child: SizedBox(height: MediaQuery.paddingOf(context).bottom + 24)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  List<Widget> _list(BuildContext context, NotificationsState state) {
    final l10n = context.l10n;
    const padding = EdgeInsets.fromLTRB(16, 16, 16, 0);
    if (state.status == LoadStatus.loading && state.items.isEmpty) {
      return [
        SliverPadding(
          padding: padding,
          sliver: SliverList.separated(
            itemCount: 5,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (_, _) => const NotificationTileSkeleton(),
          ),
        ),
      ];
    }
    if (state.status == LoadStatus.failure) {
      return [
        SliverToBoxAdapter(
          child: _Message(
            title: state.errorMessage ?? l10n.genericError,
            action: l10n.retry,
            onAction: () => unawaited(context.read<NotificationsCubit>().load()),
          ),
        ),
      ];
    }
    if (state.items.isEmpty) {
      return [SliverToBoxAdapter(child: _Message(title: l10n.noNotifications, body: l10n.noNotificationsBody))];
    }

    // «اليوم» / «أمس» / التاريخ فوق كل مجموعة
    final children = <Widget>[];
    DateTime? lastDay;
    for (final (index, notification) in state.items.indexed) {
      if (lastDay == null || !NotificationLabels.sameDay(lastDay, notification.createdAt)) {
        children.add(_GroupTitle(NotificationLabels.group(l10n, notification.createdAt)));
      }
      lastDay = notification.createdAt;
      children.add(
        EtmamFadeUpIn(
          key: ValueKey(notification.id),
          delay: Duration(milliseconds: 35 * index.clamp(0, 6)),
          child: NotificationTile(
            notification: notification,
            onTap: () => _open(context, notification),
            onAction: () => _action(context, notification),
          ),
        ),
      );
    }
    return [
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        sliver: SliverList.separated(
          itemCount: children.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (_, index) => children[index],
        ),
      ),
    ];
  }
}

/// الهيدر (170 مع الستاتس بار، زوايا 32 من تحت): رجوع وإعدادات، العنوان 22، عدد الجديد، و«تحديد الكل كمقروء».
class _Header extends StatelessWidget {
  const _Header({required this.unread, required this.onMarkAll});

  final int unread;
  final VoidCallback onMarkAll;

  static const LinearGradient _gradient = LinearGradient(
    begin: Alignment(-0.37, -1),
    end: Alignment(0.37, 1),
    colors: [AppColors.primaryGradientStart, AppColors.primary],
    stops: [0.14, 0.86],
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final top = MediaQuery.paddingOf(context).top;
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
      child: DecoratedBox(
        decoration: const BoxDecoration(gradient: _gradient),
        child: Stack(
          children: [
            _circle(left: 240, top: -90, size: 220, alpha: 0.10),
            _circle(left: -40, top: 90 - 44 + top, size: 120, alpha: 0.08),
            Padding(
              // فيجما: الأزرار 8 تحت الستاتس بار (52 - 44)، والمحتوى بيخلص 24 قبل آخر الهيدر
              padding: EdgeInsets.fromLTRB(16, top + 8, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      _CircleButton(
                        icon: AppIcons.arrowBack,
                        tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                        onTap: () => Navigator.of(context).maybePop(),
                      ),
                      const Spacer(),
                      _CircleButton(
                        icon: AppIcons.settings,
                        tooltip: l10n.notificationSettings,
                        onTap: () => context.push(AppRoutes.notificationSettings),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l10n.notifications, style: AppTextStyles.h2.copyWith(fontSize: 22, color: AppColors.white)),
                              const SizedBox(height: 4),
                              Text(
                                l10n.newNotificationsCount(unread),
                                style: AppTextStyles.labelMd.copyWith(color: AppColors.white.withValues(alpha: 0.8)),
                              ),
                            ],
                          ),
                        ),
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 200),
                          opacity: unread > 0 ? 0.9 : 0.4,
                          child: GestureDetector(
                            onTap: unread > 0 ? onMarkAll : null,
                            behavior: HitTestBehavior.opaque,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Text(
                                l10n.markAllRead,
                                style: AppTextStyles.labelMd.copyWith(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circle({required double left, required double top, required double size, required double alpha}) {
    return Positioned(
      left: left,
      top: top,
      child: IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.white.withValues(alpha: alpha)),
        ),
      ),
    );
  }
}

/// دائرة أبيض 18% (40) بأيقونة بيضا 20.
class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, required this.tooltip, required this.onTap});

  final String icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: AppColors.white.withValues(alpha: 0.18),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox.square(dimension: 40, child: Center(child: AppIcon(icon, size: 20, color: AppColors.white))),
        ),
      ),
    );
  }
}

/// التابات: كبسولات (12×8) بمسافة 6 بتنسحب. المختار بالتدرّج وعدّاده أبيض، والباقي أبيض بحدود #EDE8F5 وعدّاد برتقالي 17.
class _Tabs extends StatelessWidget {
  const _Tabs({required this.state, required this.onSelect});

  final NotificationsState state;
  final ValueChanged<NotificationCategory> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SizedBox(
      height: 34,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: NotificationCategory.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final category = NotificationCategory.values[index];
          final selected = category == state.category;
          final count = state.unreadIn(category);
          return Semantics(
            button: true,
            selected: selected,
            child: GestureDetector(
              onTap: () => onSelect(category),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: selected ? AppColors.bubbleGradient : null,
                  color: selected ? null : AppColors.white,
                  borderRadius: BorderRadius.circular(999),
                  border: selected ? null : Border.all(color: AppColors.divider),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      category.label(l10n),
                      style: AppTextStyles.labelMd.copyWith(
                        fontSize: 12.5,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected ? AppColors.white : AppColors.textMuted,
                      ),
                    ),
                    if (count > 0) ...[
                      const SizedBox(width: 5),
                      Container(
                        constraints: const BoxConstraints(minWidth: 17),
                        height: 17,
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected ? AppColors.white : AppColors.secondary,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Text(
                          count > 99 ? '99+' : '$count',
                          style: AppTextStyles.tiny.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            height: 1,
                            color: selected ? AppColors.primary : AppColors.white,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// «اليوم» / «أمس»: كبسولة بنفسجية فاتحة وخط فاصل لآخر السطر.
class _GroupTitle extends StatelessWidget {
  const _GroupTitle(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 2),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(999)),
            child: Text(
              label,
              style: AppTextStyles.labelMd.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
                height: 1.2,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(child: Divider(color: AppColors.divider, height: 1)),
        ],
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.title, this.body, this.action, this.onAction});

  final String title;
  final String? body;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 48, 32, 0),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.lavender, shape: BoxShape.circle),
            child: const AppIcon(AppIcons.bell, size: 30, color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          Text(title, textAlign: TextAlign.center, style: AppTextStyles.title.copyWith(color: AppColors.ink)),
          if (body != null) ...[
            const SizedBox(height: 6),
            Text(body!, textAlign: TextAlign.center, style: AppTextStyles.bodySm.copyWith(color: AppColors.textMuted)),
          ],
          if (action != null) TextButton(onPressed: onAction, child: Text(action!)),
        ],
      ),
    );
  }
}
