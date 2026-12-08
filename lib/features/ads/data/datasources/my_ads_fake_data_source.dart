import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/ads/data/datasources/my_ads_remote_data_source.dart';
import 'package:etmam/features/ads/domain/entities/my_ad.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';

/// «إعلاناتي» (DL03) بنفس محتوى فيجما لحد ما يجهز الـ API.
/// الأرقام (id) نفس أرقام الإعلانات بالداتا الوهمية عشان صفحة التفاصيل تفتح صح.
/// التعديلات (إيقاف، تفعيل، مباع، حذف) بتنحفظ هون طول ما التطبيق شغّال.
/// لتشغيل الـ API الحقيقي: flutter run --dart-define=FAKE_DATA=false
class MyAdsFakeDataSource implements MyAdsRemoteDataSource {
  MyAdsFakeDataSource({DateTime Function()? clock, this._latency = const Duration(milliseconds: 450)})
    : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;
  final Duration _latency;

  late final List<MyAd> _ads = [
    const MyAd(
      id: 'p-5761',
      kind: ListingKind.sale,
      title: 'صالون نسائي مجهّز · الملقا',
      number: 5758,
      country: Country.saudi,
      status: MyAdStatus.active,
      categoryLabel: 'صالونات',
      price: 95000,
      imageUrl: DemoImages.salonWomen,
      views: 1240,
      chats: 8,
    ),
    const MyAd(
      id: 'r-7122',
      kind: ListingKind.rent,
      title: 'شاليه بمسبح · أبحر',
      number: 5763,
      country: Country.saudi,
      status: MyAdStatus.active,
      categoryLabel: 'شاليهات',
      price: 1200,
      priceUnit: 'ليلة',
      imageUrl: DemoImages.chalet,
      views: 2050,
      chats: 11,
    ),
    const MyAd(
      id: 'p-5732',
      kind: ListingKind.sale,
      title: 'مطعم جاهز · النرجس',
      number: 5741,
      country: Country.saudi,
      status: MyAdStatus.paused,
      categoryLabel: 'مطاعم',
      price: 450000,
      imageUrl: DemoImages.grillRestaurant,
      views: 4120,
      chats: 17,
    ),
    const MyAd(
      id: 'p-5751',
      kind: ListingKind.sale,
      title: 'مقهى مختص · السالمية',
      number: 5771,
      country: Country.kuwait,
      status: MyAdStatus.review,
      categoryLabel: 'مقاهي',
      price: 32000,
      imageUrl: DemoImages.coffee,
    ),
    MyAd(
      id: 'p-5702',
      kind: ListingKind.sale,
      title: 'محل عطور · الرياض بارك',
      number: 5702,
      country: Country.saudi,
      status: MyAdStatus.closed,
      categoryLabel: 'محلات',
      price: 18500,
      imageUrl: DemoImages.perfumeShop,
      views: 3410,
      chats: 19,
      closedAt: DateTime(_clock().year, 11, 22),
    ),
    MyAd(
      id: 'r-7101',
      kind: ListingKind.rent,
      title: 'شقة مفروشة 3 غرف · الياسمين',
      number: 5690,
      country: Country.saudi,
      status: MyAdStatus.closed,
      categoryLabel: 'شقق',
      price: 4500,
      priceUnit: 'شهر',
      imageUrl: DemoImages.apartment,
      views: 980,
      chats: 14,
      closedAt: DateTime(_clock().year, 11, 18),
    ),
  ];

  Future<void> _wait() => Future<void>.delayed(_latency);

  MyAd _update(String id, MyAd Function(MyAd ad) change) {
    final index = _ads.indexWhere((ad) => ad.id == id);
    if (index < 0) throw StateError('Ad $id not found');
    return _ads[index] = change(_ads[index]);
  }

  @override
  Future<MyAdsPage> getMyAds(MyAdsFilter filter) async {
    await _wait();
    return MyAdsPage(
      items: [
        for (final ad in _ads)
          if (filter.matches(ad.status)) ad,
      ],
      counts: {
        for (final item in MyAdsFilter.values) item: _ads.where((ad) => item.matches(ad.status)).length,
      },
    );
  }

  @override
  Future<MyAd> setClosed(String id, {required bool closed}) async {
    await _wait();
    return _update(
      id,
      (ad) => ad.copyWith(
        status: closed ? MyAdStatus.closed : MyAdStatus.active,
        closedAt: () => closed ? _clock() : null,
      ),
    );
  }

  @override
  Future<MyAd> setPaused(String id, {required bool paused}) async {
    await _wait();
    return _update(id, (ad) => ad.copyWith(status: paused ? MyAdStatus.paused : MyAdStatus.active));
  }

  @override
  Future<MyAd> republish(String id) async {
    await _wait();
    return _update(id, (ad) => ad.copyWith(status: MyAdStatus.review, closedAt: () => null));
  }

  @override
  Future<void> delete(String id) async {
    await _wait();
    _ads.removeWhere((ad) => ad.id == id);
  }
}
