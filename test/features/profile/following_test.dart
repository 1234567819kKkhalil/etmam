import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/profile/data/datasources/seller_fake_data_source.dart';
import 'package:etmam/features/profile/data/models/seller_models.dart';
import 'package:etmam/features/profile/data/repositories/seller_repository_impl.dart';
import 'package:etmam/features/profile/domain/entities/followed_seller.dart';
import 'package:etmam/features/profile/presentation/cubit/following_cubit.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_profile_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late SellerRepositoryImpl repository;

  setUp(() => repository = SellerRepositoryImpl(SellerFakeDataSource(latency: Duration.zero)));

  test('FO01 lists the 6 followed sellers, newest first', () async {
    final cubit = FollowingCubit(repository, searchDelay: Duration.zero);
    await cubit.load();
    expect(cubit.state.status, LoadStatus.ready);
    expect(cubit.state.total, 6);
    expect(cubit.state.sellers.map((seller) => seller.name).take(3), ['أبو فيصل', 'سارة القحطاني', 'ماجد الشهري']);
    expect(cubit.state.sellers.first.newListings, 2);
    await cubit.close();
  });

  test('FO01 sorts by rating and by new listings, and searches by name', () async {
    final cubit = FollowingCubit(repository, searchDelay: Duration.zero);
    await cubit.load();

    await cubit.setSort(FollowingSort.topRated);
    expect(cubit.state.sellers.first.name, 'سارة القحطاني');

    await cubit.setSort(FollowingSort.hasNew);
    expect(cubit.state.sellers.take(2).every((seller) => seller.hasNew), isTrue);

    cubit.search('ماجد');
    await Future<void>.delayed(Duration.zero);
    await cubit.load(silent: true);
    expect(cubit.state.sellers.map((seller) => seller.name), ['ماجد الشهري']);
    expect(cubit.state.total, 6);
    await cubit.close();
  });

  test('FO02 → FO04 unfollow removes the seller, and undo puts him back in place', () async {
    final cubit = FollowingCubit(repository, searchDelay: Duration.zero);
    await cubit.load();
    final majed = cubit.state.sellers.firstWhere((seller) => seller.id == 'u-511');

    final removed = await cubit.unfollow(majed);
    expect(removed, isNotNull);
    expect(cubit.state.sellers.any((seller) => seller.id == 'u-511'), isFalse);
    expect(cubit.state.total, 5);

    final profile = SellerProfileCubit(repository, sellerId: 'u-511');
    await profile.load();
    expect(profile.state.isFollowing, isFalse);

    expect(await cubit.undoUnfollow(removed!), isTrue);
    expect(cubit.state.sellers[removed.index].id, 'u-511');
    expect(cubit.state.total, 6);
    await cubit.close();
    await profile.close();
  });

  test('FO02 muting keeps the follow but turns notifications off', () async {
    final cubit = FollowingCubit(repository, searchDelay: Duration.zero);
    await cubit.load();
    final seller = cubit.state.sellers.first;
    expect(await cubit.setNotifications(seller, enabled: false), isTrue);
    expect(cubit.state.sellers.first.notificationsOn, isFalse);

    final reopened = FollowingCubit(repository, searchDelay: Duration.zero);
    await reopened.load();
    expect(reopened.state.sellers.first.notificationsOn, isFalse);
    expect(reopened.state.total, 6);
    await cubit.close();
    await reopened.close();
  });

  test('the API json maps to FollowedSeller', () {
    final seller = SellerModels.followed({
      'id': 511,
      'name': 'ماجد الشهري',
      'verified': true,
      'rating': 4.6,
      'active_listings': 9,
      'city': 'الرياض',
      'new_listings': 0,
      'notify': false,
      'followed_at': '2026-12-01T10:00:00Z',
    });
    expect(seller.id, '511');
    expect(seller.rating, 4.6);
    expect(seller.hasNew, isFalse);
    expect(seller.notificationsOn, isFalse);
  });
}
