import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/data/datasources/home_fake_data_source.dart';
import 'package:etmam/features/home/data/models/home_models.dart';
import 'package:etmam/features/home/domain/entities/promo.dart';
import 'package:flutter_test/flutter_test.dart';

/// البانر الإعلاني حسب جنسية المستخدم: سعودي ← عقارات وسيارات السعودية، كويتي ← الكويت.
void main() {
  test('a Saudi user sees Saudi real estate and Saudi cars banners', () {
    final promos = HomeFakeDataSource.promosFor(Country.saudi);
    expect(promos.map((promo) => promo.kind), containsAll([PromoKind.realEstate, PromoKind.cars]));
    final targeted = promos.where((promo) => promo.country != null);
    expect(targeted, isNotEmpty);
    expect(targeted.every((promo) => promo.country == Country.saudi), isTrue);
  });

  test('a Kuwaiti user sees only Kuwaiti banners', () {
    final promos = HomeFakeDataSource.promosFor(Country.kuwait);
    expect(promos.map((promo) => promo.kind), containsAll([PromoKind.realEstate, PromoKind.cars]));
    expect(promos.where((promo) => promo.country == Country.saudi), isEmpty);
  });

  test('the feed banners follow the nationality, not the browsing country', () async {
    final source = HomeFakeDataSource();
    final feed = await source.getFeed(country: Country.saudi, nationality: Country.kuwait);
    expect(feed.promos, HomeFakeDataSource.promosFor(Country.kuwait));
    final guest = await source.getFeed(country: Country.saudi);
    expect(guest.promos, HomeFakeDataSource.promosFor(Country.saudi));
  });

  test('the API json carries the banner kind and country', () {
    final promo = HomeModels.promo({'id': 7, 'kind': 'real_estate', 'country': 'SA', 'headline': 'عقارات السعودية'});
    expect(promo.kind, PromoKind.realEstate);
    expect(promo.country, Country.saudi);
    expect(HomeModels.promo({'id': 8, 'kind': 'cars'}).country, isNull);
  });
}
