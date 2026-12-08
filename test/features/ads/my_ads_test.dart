import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/ads/data/datasources/my_ads_fake_data_source.dart';
import 'package:etmam/features/ads/data/repositories/my_ads_repository_impl.dart';
import 'package:etmam/features/ads/domain/entities/my_ad.dart';
import 'package:etmam/features/ads/presentation/cubit/my_ads_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late MyAdsRepositoryImpl repository;

  setUp(() => repository = MyAdsRepositoryImpl(MyAdsFakeDataSource(latency: Duration.zero)));

  test('DL03 shows all 6 ads with a count per status', () async {
    final cubit = MyAdsCubit(repository);
    await cubit.load();
    expect(cubit.state.status, LoadStatus.ready);
    expect(cubit.state.items, hasLength(6));
    expect(cubit.state.count(MyAdsFilter.active), 2);
    expect(cubit.state.count(MyAdsFilter.paused), 1);
    expect(cubit.state.count(MyAdsFilter.review), 1);
    expect(cubit.state.count(MyAdsFilter.closed), 2);
    await cubit.close();
  });

  test('DL03-1 filtering keeps only that status', () async {
    final cubit = MyAdsCubit(repository);
    await cubit.load();
    await cubit.setFilter(MyAdsFilter.closed);
    expect(cubit.state.items, hasLength(2));
    expect(cubit.state.items.every((ad) => ad.status == MyAdStatus.closed), isTrue);
    await cubit.close();
  });

  test('marking an ad as sold moves it to closed and updates the counts', () async {
    final cubit = MyAdsCubit(repository);
    await cubit.load();
    final salon = cubit.state.items.firstWhere((ad) => ad.id == 'p-5761');
    expect(await cubit.setClosed(salon, closed: true), isTrue);
    expect(cubit.state.count(MyAdsFilter.active), 1);
    expect(cubit.state.count(MyAdsFilter.closed), 3);
    expect(cubit.state.items.firstWhere((ad) => ad.id == 'p-5761').closedAt, isNotNull);
    await cubit.close();
  });

  test('pausing, reactivating and deleting', () async {
    final cubit = MyAdsCubit(repository);
    await cubit.load();
    final chalet = cubit.state.items.firstWhere((ad) => ad.id == 'r-7122');
    expect(await cubit.setPaused(chalet, paused: true), isTrue);
    expect(cubit.state.count(MyAdsFilter.paused), 2);
    final paused = cubit.state.items.firstWhere((ad) => ad.id == 'r-7122');
    expect(await cubit.setPaused(paused, paused: false), isTrue);
    expect(cubit.state.count(MyAdsFilter.paused), 1);
    expect(await cubit.delete(paused), isTrue);
    expect(cubit.state.count(MyAdsFilter.all), 5);
    await cubit.close();
  });

  test('the details cubit follows the change and republish sends it to review', () async {
    final ads = await repository.getMyAds(MyAdsFilter.closed);
    final sold = ads.getOrElse((_) => throw StateError('no ads')).items.first;
    final cubit = MyAdCubit(repository, ad: sold);
    expect(await cubit.republish(), isTrue);
    expect(cubit.state.status, MyAdStatus.review);
    expect(cubit.state.closedAt, isNull);
    await cubit.close();
  });
}
