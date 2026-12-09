import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/ads/data/datasources/business_ads_fake_data_source.dart';
import 'package:etmam/features/ads/data/repositories/business_ads_repository_impl.dart';
import 'package:etmam/features/ads/domain/entities/business_ad.dart';
import 'package:etmam/features/ads/presentation/cubit/business_ad_form_cubit.dart';
import 'package:etmam/features/ads/presentation/cubit/business_ads_cubits.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/industries/domain/entities/industry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late BusinessKind kind;
  late BusinessAdsRepositoryImpl repository;

  setUp(() {
    kind = BusinessKind.agency;
    repository = BusinessAdsRepositoryImpl(
      BusinessAdsFakeDataSource(kind: () => kind, clock: () => DateTime(2026, 12, 9), latency: Duration.zero),
    );
  });

  group('BusinessAdsFakeDataSource (DL00)', () {
    test('every account kind gets one active and one paused ad of its own type', () async {
      for (final value in BusinessKind.values) {
        kind = value;
        final active = (await repository.getMyBusinessAds(BusinessAdStatus.active))
            .getOrElse((_) => throw StateError(''));
        expect(active.counts, {BusinessAdStatus.active: 1, BusinessAdStatus.paused: 1});
        final ad = active.items.single;
        expect(ad.views, 1240);
        expect(ad.chats, 18);
        expect(ad.saves, 36);
        switch (value) {
          case BusinessKind.agency:
            expect(ad, isA<AgencyAd>());
          case BusinessKind.distributor || BusinessKind.products:
            expect(ad, isA<DistributorAd>());
          case BusinessKind.factory:
            expect(ad, isA<FactoryAd>());
        }
      }
    });

    test('pausing moves the ad to the paused filter, deleting removes it', () async {
      final page = (await repository.getMyBusinessAds(BusinessAdStatus.active)).getOrElse((_) => throw StateError(''));
      final id = page.items.single.id;

      final paused = (await repository.setPaused(id, paused: true)).getOrElse((_) => throw StateError(''));
      expect(paused.status, BusinessAdStatus.paused);
      final after = (await repository.getMyBusinessAds(BusinessAdStatus.paused)).getOrElse((_) => throw StateError(''));
      expect(after.counts, {BusinessAdStatus.active: 0, BusinessAdStatus.paused: 2});

      expect((await repository.delete(id)).isRight(), isTrue);
      final left = (await repository.getMyBusinessAds(BusinessAdStatus.paused)).getOrElse((_) => throw StateError(''));
      expect(left.items.map((ad) => ad.id), isNot(contains(id)));
    });

    test('an unknown id is a failure, not a crash', () async {
      expect((await repository.setPaused('nope', paused: true)).isLeft(), isTrue);
    });
  });

  group('MyBusinessAdsCubit', () {
    blocTest<MyBusinessAdsCubit, BusinessAdsState>(
      'loads the active ads, then switches to the paused filter',
      build: () => MyBusinessAdsCubit(repository),
      act: (cubit) async {
        await cubit.load();
        await cubit.setFilter(BusinessAdStatus.paused);
      },
      verify: (cubit) {
        expect(cubit.state.status, LoadStatus.ready);
        expect(cubit.state.filter, BusinessAdStatus.paused);
        expect(cubit.state.items.single.status, BusinessAdStatus.paused);
        expect(cubit.state.count(BusinessAdStatus.active), 1);
      },
    );
  });

  group('BusinessAdCubit (DL00-1)', () {
    test('toggling the switch pauses and re-activates the ad', () async {
      final page = (await repository.getMyBusinessAds(BusinessAdStatus.active)).getOrElse((_) => throw StateError(''));
      final cubit = BusinessAdCubit(repository, ad: page.items.single);

      expect(await cubit.setPaused(paused: true), isTrue);
      expect(cubit.state.isActive, isFalse);
      expect(await cubit.setPaused(paused: false), isTrue);
      expect(cubit.state.isActive, isTrue);
      expect(await cubit.delete(), isTrue);
      await cubit.close();
    });
  });

  group('BusinessAdFormCubit (AD-AG / AD-DS / AD-FC)', () {
    test('starts from the account company and country', () {
      final cubit = BusinessAdFormCubit(repository, kind: BusinessKind.agency, company: 'مؤسسة رواسي للتجارة');
      expect(cubit.state.draft.company, 'مؤسسة رواسي للتجارة');
      expect(cubit.state.draft.country, Country.saudi);
      expect(cubit.state.draft.agencyType, AgencyType.exclusive);
    });

    test('changing the country clears the city and the regions', () {
      final cubit = BusinessAdFormCubit(repository, kind: BusinessKind.distributor)
        ..setCity('الرياض')
        ..toggleRegion('الرياض')
        ..toggleRegion('القصيم')
        ..toggleRegion('الرياض');
      expect(cubit.state.draft.regions, ['القصيم']);

      cubit.setCountry(Country.kuwait);
      expect(cubit.state.draft.city, isNull);
      expect(cubit.state.draft.regions, isEmpty);
    });

    test('keeps at most 6 photos', () {
      final cubit = BusinessAdFormCubit(repository, kind: BusinessKind.factory)
        ..addPhotos([for (var i = 0; i < 8; i++) 'p$i.jpg']);
      expect(cubit.state.draft.photos, hasLength(6));
      cubit.removePhoto('p0.jpg');
      expect(cubit.state.draft.photos.first, 'p1.jpg');
    });

    test('submitting an agency ad adds it to the active list', () async {
      final cubit = BusinessAdFormCubit(repository, kind: BusinessKind.agency, company: 'مؤسسة رواسي للتجارة')
        ..setName('وكالة منظفات')
        ..setCategory(TradeCategory.cleaningPaper)
        ..setAgencyType(AgencyType.nonExclusive)
        ..setCity('الرياض')
        ..setCoverage('منطقة الرياض')
        ..setCapital(100000);

      final ad = await cubit.submit();
      expect(ad, isA<AgencyAd>());
      final agency = (ad! as AgencyAd).agency;
      expect(agency.name, 'وكالة منظفات');
      expect(agency.type, AgencyType.nonExclusive);
      expect(ad.status, BusinessAdStatus.active);

      final page = (await repository.getMyBusinessAds(BusinessAdStatus.active)).getOrElse((_) => throw StateError(''));
      expect(page.items.first.id, ad.id);
      expect(cubit.state.submitting, isFalse);
    });

    test('distributor and factory ads keep their fields', () async {
      kind = BusinessKind.distributor;
      final distributor =
          await (BusinessAdFormCubit(repository, kind: BusinessKind.distributor)
                ..setName('الساحل للتوزيع')
                ..setCompany('مؤسسة الساحل')
                ..setDistributionType(DistributionType.wholesale)
                ..setCategory(TradeCategory.stapleFoods)
                ..setCity('الرياض')
                ..toggleRegion('الرياض')
                ..setFleet(18)
                ..setSalesPoints(220)
                ..setFoundedYear(2015))
              .submit();
      expect((distributor! as DistributorAd).distributor.fleet, 18);
      expect((distributor as DistributorAd).distributor.type, DistributionType.wholesale);

      kind = BusinessKind.factory;
      final factory =
          await (BusinessAdFormCubit(repository, kind: BusinessKind.factory)
                ..setName('مصنع مياه')
                ..setIndustry(Industry.waterBeverages)
                ..setCity('أبها')
                ..setSells('مياه شرب')
                ..setLeadTime('من 5 إلى 7 أيام'))
              .submit();
      expect((factory! as FactoryAd).factory.leadTime, 'من 5 إلى 7 أيام');
      expect((factory as FactoryAd).factory.industry, Industry.waterBeverages);
    });

    test('saving a draft succeeds', () async {
      final cubit = BusinessAdFormCubit(repository, kind: BusinessKind.products);
      expect(await cubit.saveDraft(), isTrue);
      expect(cubit.state.saving, isFalse);
    });
  });
}
