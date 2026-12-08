import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/notifications/data/datasources/notifications_fake_data_source.dart';
import 'package:etmam/features/notifications/data/models/notification_models.dart';
import 'package:etmam/features/notifications/data/repositories/notifications_repository_impl.dart';
import 'package:etmam/features/notifications/domain/entities/app_notification.dart';
import 'package:etmam/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:etmam/features/notifications/presentation/notifications_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late NotificationsRepositoryImpl repository;

  setUp(() => repository = NotificationsRepositoryImpl(NotificationsFakeDataSource(latency: Duration.zero)));

  test('NT01 shows everything with 5 unread, and the tab counts match', () async {
    final cubit = NotificationsCubit(repository);
    await cubit.load();
    expect(cubit.state.status, LoadStatus.ready);
    expect(cubit.state.items.first.title, 'حدا سام أعلى منك!');
    expect(cubit.state.unreadTotal, 5);
    expect(cubit.state.unreadIn(NotificationCategory.auction), 3);
    expect(cubit.state.unreadIn(NotificationCategory.messages), 1);
    expect(cubit.state.unreadIn(NotificationCategory.following), 1);
    await cubit.close();
  });

  test('NT02 the auction tab only has auction notifications', () async {
    final cubit = NotificationsCubit(repository);
    await cubit.load();
    await cubit.selectCategory(NotificationCategory.auction);
    expect(cubit.state.items, isNotEmpty);
    expect(cubit.state.items.every((item) => item.category == NotificationCategory.auction), isTrue);
    expect(cubit.state.items.map((item) => item.type), contains(NotificationType.auctionWon));
    await cubit.close();
  });

  test('opening a notification marks it read and lowers the counters', () async {
    final cubit = NotificationsCubit(repository);
    await cubit.load();
    final first = cubit.state.items.first;
    await cubit.markRead(first);
    expect(cubit.state.items.first.read, isTrue);
    expect(cubit.state.unreadTotal, 4);
    expect(cubit.state.unreadIn(NotificationCategory.auction), 2);

    // بيضل مقروء لما يرجع يفتح الصفحة
    final reopened = NotificationsCubit(repository);
    await reopened.load();
    expect(reopened.state.items.first.read, isTrue);
    await cubit.close();
    await reopened.close();
  });

  test('mark all as read clears every counter', () async {
    final cubit = NotificationsCubit(repository);
    await cubit.load();
    expect(await cubit.markAllRead(), isTrue);
    expect(cubit.state.unreadTotal, 0);
    expect(cubit.state.items.every((item) => item.read), isTrue);
    await cubit.close();
  });

  test('each type opens the right place and only new ones show the action', () {
    const target = NotificationTarget(listingId: 'p-5732', listingKind: ListingKind.auction);
    expect(target.listingRoute, AppRoutes.auctionDetails('p-5732'));
    expect(const NotificationTarget(listingId: 'r-1', listingKind: ListingKind.rent).listingRoute, AppRoutes.rentalDetails('r-1'));
    expect(const NotificationTarget().listingRoute, isNull);
    expect(NotificationType.message.look.avatar, isTrue);
    expect(NotificationType.outbid.look.avatar, isFalse);
  });

  test('the API json maps to the entity', () {
    final feed = NotificationModels.feed({
      'data': [
        {
          'id': 7,
          'type': 'outbid',
          'title': 'حدا سام أعلى منك!',
          'body': 'سعود ع. سام 455,000 ر.س',
          'created_at': '2026-12-07T10:00:00Z',
          'read': false,
          'target': {'listing_id': 'p-5732', 'listing_kind': 'auction'},
        },
      ],
      'unread_counts': {'all': 5, 'auction': 3},
    });
    final item = feed.items.single;
    expect(item.id, '7');
    expect(item.type, NotificationType.outbid);
    expect(item.category, NotificationCategory.auction);
    expect(item.target.listingKind, ListingKind.auction);
    expect(feed.unreadIn(NotificationCategory.all), 5);
    expect(feed.unreadIn(NotificationCategory.messages), 0);
  });
}
