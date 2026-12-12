import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/home/data/datasources/home_remote_data_source.dart';
import 'package:etmam/features/home/domain/entities/auction_preview.dart';
import 'package:etmam/features/home/domain/entities/home_feed.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/home/domain/entities/promo.dart';
import 'package:etmam/features/home/domain/entities/publish_story_params.dart';
import 'package:etmam/features/home/domain/entities/story.dart';

/// بيانات تجريبية بنفس محتوى فيجما لحد ما يجهز الـ API.
/// لتشغيل الـ API الحقيقي: flutter run --dart-define=FAKE_DATA=false
class HomeFakeDataSource implements HomeRemoteDataSource {
  HomeFakeDataSource({DateTime Function()? clock}) : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;

  static const Duration _latency = Duration(milliseconds: 700);

  /// أرقام إعلانات «كل المشاريع» ← معرّفاتها بمصادر التفاصيل الوهمية (عشان التفاصيل تفتح فعلاً).
  static const Map<int, String> _detailIds = {
    5800: 'p-5750',
    5801: 'p-5751',
    5802: 'r-7101',
    5803: 'p-5740',
    5804: 'p-5688',
    5805: 'r-7108',
    5806: 'f1',
    5807: 'p-5702',
    5808: 'ag1',
    5809: 'ds1',
    5810: 'pr1',
    5811: 'sf1',
  };

  /// قيمة كل عملة بالريال السعودي (تقريبية، بس للعرض).
  static const Map<Country, double> _sarRate = {
    Country.saudi: 1,
    Country.kuwait: 12.2,
  };

  @override
  Future<HomeFeed> getFeed({required Country country, Country? nationality}) async {
    await Future<void>.delayed(_latency);
    final now = _clock();
    return HomeFeed(
      userName: 'خالد',
      accountType: 'seller_buyer',
      myStoryAvatarUrl: DemoImages.avatarKhaled,
      hasUnreadNotifications: true,
      unreadMessages: 3,
      stories: _stories(now, country),
      promos: promosFor(nationality ?? country),
      auctions: [
        AuctionPreview(
          id: 'a1',
          title: 'مطعم شاورما · حي النرجس',
          highestBid: _price(185000, country),
          country: country,
          endsAt: now.add(const Duration(hours: 2, minutes: 14, seconds: 36)),
          imageUrl: DemoImages.grillRestaurant,
        ),
        AuctionPreview(
          id: 'a2',
          title: 'مقهى مختص للتنازل',
          highestBid: _price(64000, country),
          country: country,
          endsAt: now.add(const Duration(hours: 5, minutes: 40, seconds: 12)),
          imageUrl: DemoImages.coffee,
        ),
        AuctionPreview(
          id: 'a3',
          title: 'سلسلة مطاعم · 3 فروع',
          highestBid: _price(1150000, country),
          country: country,
          endsAt: now.add(const Duration(hours: 9, minutes: 5)),
          imageUrl: DemoImages.restaurantChain,
        ),
      ],
      endingSoonCount: 3,
      endingSoonAt: now.add(const Duration(minutes: 48, seconds: 9)),
    );
  }

  @override
  Future<Paginated<Listing>> getListings(ListingsQuery query) async {
    await Future<void>.delayed(_latency);
    final cap = query.maxPrice;
    final all = _listings(query.country).where((listing) {
      if (query.kind != null && listing.kind != query.kind) return false;
      if (cap != null) {
        final price = listing.price;
        if (price == null) return false;
        return price * _sarRate[listing.country]! <= cap.amount * _sarRate[cap.country]!;
      }
      return true;
    }).toList();
    final start = (query.page - 1) * query.perPage;
    final items = all.skip(start).take(query.perPage).toList();
    return Paginated(items: items, page: query.page, hasMore: start + items.length < all.length);
  }

  @override
  Future<List<Listing>> getMyListings() async {
    await Future<void>.delayed(_latency);
    return _listings(Country.saudi).take(3).toList();
  }

  @override
  Future<void> publishStory(PublishStoryParams params) => Future<void>.delayed(const Duration(milliseconds: 1200));

  // ---------------------------------------------------------------------------

  num _price(num sar, Country country) {
    final value = sar / _sarRate[country]!;
    // تقريب لطيف حسب الحجم (450,000 ر.س ← 36,900 د.ك)
    final step = value >= 100000 ? 1000 : (value >= 1000 ? 100 : 10);
    return (value / step).round() * step;
  }

  /// البانرات حسب جنسية المستخدم: سعودي ← عقارات وسيارات ومشاريع السعودية، كويتي ← الكويت.
  static List<Promo> promosFor(Country nationality) => switch (nationality) {
    Country.saudi => _saudiPromos,
    Country.kuwait => _kuwaitPromos,
  };

  /// إعلان إتمام (فيديو) بيطلع للكل.
  static const Promo _etmamVideo = Promo(
    id: 'p4',
    kind: PromoKind.listing,
    tag: 'إعلان إتمام',
    headline: 'مشروعك يوصل لآلاف المشترين',
    body: 'صوّر مشروعك ونزّله على إتمام بدقايق',
    cta: 'أضف إعلانك',
    // فيديو تجريبي (بيتبدّل بفيديو إعلان إتمام من الإدارة)
    mediaUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    mediaType: PromoMediaType.video,
    posterUrl: DemoImages.grillRestaurant,
  );

  static const List<Promo> _saudiPromos = [
    Promo(
      id: 'sa-real-estate',
      kind: PromoKind.realEstate,
      tag: 'عقارات السعودية',
      headline: 'فلل وشقق بالرياض وجدة',
      body: 'عقارات سعودية للإيجار والبيع من ملّاك موثّقين',
      cta: 'تصفّح العقارات',
      mediaUrl: DemoImages.villa,
      country: Country.saudi,
    ),
    Promo(
      id: 'sa-cars',
      kind: PromoKind.cars,
      tag: 'سيارات السعودية',
      headline: 'سيارات ولوحات مميزة بالسعودية',
      body: 'لاندكروزر، جمس، ولوحات بأرقام مميزة',
      cta: 'تصفّح السيارات',
      mediaUrl: DemoImages.landCruiser,
      country: Country.saudi,
    ),
    _etmamVideo,
    Promo(
      id: 'sa-auction',
      kind: PromoKind.auction,
      tag: 'السوم المباشر',
      headline: 'زايد على مشاريع السعودية',
      body: 'سوم مباشر على مطاعم ومقاهي ومحلات بالرياض وجدة والدمام',
      cta: 'شارك بالسوم',
      mediaUrl: DemoImages.restaurantChain,
      country: Country.saudi,
    ),
    Promo(
      id: 'sa-financing',
      kind: PromoKind.financing,
      tag: 'التمويل',
      headline: 'تمويل سعودي لصفقتك خلال 48 ساعة',
      body: 'مندوبي بنوك وجهات تمويل سعودية موثّقة',
      cta: 'اكتشف التمويل',
      mediaUrl: DemoImages.office,
      country: Country.saudi,
    ),
  ];

  static const List<Promo> _kuwaitPromos = [
    Promo(
      id: 'kw-real-estate',
      kind: PromoKind.realEstate,
      tag: 'عقارات الكويت',
      headline: 'شقق وشاليهات بالكويت',
      body: 'عقارات كويتية للإيجار بالعاصمة وحولي والخيران',
      cta: 'تصفّح العقارات',
      mediaUrl: DemoImages.apartment,
      country: Country.kuwait,
    ),
    Promo(
      id: 'kw-cars',
      kind: PromoKind.cars,
      tag: 'سيارات الكويت',
      headline: 'سيارات وأرقام لوحات مميزة بالكويت',
      body: 'سيارات مستعملة ووكالة وأرقام مميزة',
      cta: 'تصفّح السيارات',
      mediaUrl: DemoImages.landCruiser,
      country: Country.kuwait,
    ),
    _etmamVideo,
    Promo(
      id: 'kw-auction',
      kind: PromoKind.auction,
      tag: 'السوم المباشر',
      headline: 'زايد على مشاريع الكويت',
      body: 'سوم مباشر على مطاعم ومقاهي ومحلات بالكويت',
      cta: 'شارك بالسوم',
      mediaUrl: DemoImages.coffee,
      country: Country.kuwait,
    ),
    Promo(
      id: 'kw-chalets',
      kind: PromoKind.realEstate,
      tag: 'شاليهات الكويت',
      headline: 'شاليهات الخيران والجليعة',
      body: 'شاليهات للإيجار اليومي والشهري',
      cta: 'تصفّح الشاليهات',
      mediaUrl: DemoImages.chalet,
      country: Country.kuwait,
    ),
  ];

  List<StoryGroup> _stories(DateTime now, Country country) {
    StoryListing listing(String id, String title, num sar, String image, {ListingKind kind = ListingKind.sale}) =>
        StoryListing(
          id: id,
          title: title,
          kind: kind,
          country: country,
          price: _price(sar, country),
          imageUrl: image,
          city: 'الرياض',
        );

    return [
      StoryGroup(
        id: 's1',
        ownerName: 'مطعم النخبة',
        avatarUrl: DemoImages.grillRestaurant,
        items: [
          StoryItem(
            id: 's1-1',
            imageUrl: DemoImages.grillRestaurant,
            createdAt: now.subtract(const Duration(hours: 2)),
            city: 'الرياض',
            linkedListing: listing('p-5750', 'مطعم جاهز للبيع · حي النرجس', 450000, DemoImages.grillRestaurant),
          ),
          StoryItem(
            id: 's1-2',
            imageUrl: DemoImages.restaurantChain,
            createdAt: now.subtract(const Duration(hours: 1)),
            city: 'الرياض',
          ),
        ],
      ),
      StoryGroup(
        id: 's2',
        ownerName: 'سارة',
        avatarUrl: DemoImages.avatarSara,
        items: [
          StoryItem(
            id: 's2-1',
            imageUrl: DemoImages.apartment,
            createdAt: now.subtract(const Duration(minutes: 35)),
            city: 'جدة',
            linkedListing: listing('r-7101', 'شقة 3 غرف · حي الملقا', 4500, DemoImages.apartment, kind: ListingKind.rent),
          ),
        ],
      ),
      StoryGroup(
        id: 's3',
        ownerName: 'محمصة بُن',
        avatarUrl: DemoImages.coffee,
        items: [
          StoryItem(id: 's3-1', imageUrl: DemoImages.coffee, createdAt: now.subtract(const Duration(hours: 4))),
        ],
      ),
      StoryGroup(
        id: 's4',
        ownerName: 'فهد',
        avatarUrl: DemoImages.avatarFahad,
        items: [
          StoryItem(
            id: 's4-1',
            imageUrl: DemoImages.landCruiser,
            createdAt: now.subtract(const Duration(hours: 6)),
            city: 'الدمام',
            linkedListing: listing(
              'p-5740',
              'تويوتا لاندكروزر 2022',
              268000,
              DemoImages.landCruiser,
              kind: ListingKind.auction,
            ),
          ),
        ],
      ),
      StoryGroup(
        id: 's5',
        ownerName: 'مقهى ركن',
        avatarUrl: DemoImages.restaurantChain,
        seen: true,
        items: [
          StoryItem(id: 's5-1', imageUrl: DemoImages.restaurantChain, createdAt: now.subtract(const Duration(hours: 9))),
        ],
      ),
      StoryGroup(
        id: 's6',
        ownerName: 'عبدالله',
        avatarUrl: DemoImages.avatarAbdullah,
        seen: true,
        items: [
          StoryItem(
            id: 's6-1',
            imageUrl: DemoImages.villa,
            createdAt: now.subtract(const Duration(hours: 12)),
            city: 'الخبر',
            linkedListing: listing('r-7108', 'فيلا دورين مع ملحق', 120000, DemoImages.villa, kind: ListingKind.rent),
          ),
        ],
      ),
    ];
  }

  List<Listing> _listings(Country country) {
    Listing item(
      int number,
      String title,
      ListingKind kind,
      String image, {
      num? sar,
      num? sarTo,
      RentPeriod? rent,
      bool isNew = false,
      int views = 0,
    }) => Listing(
      id: _detailIds[number] ?? '$number',
      number: number,
      title: title,
      kind: kind,
      country: country,
      imageUrl: image,
      price: sar == null ? null : _price(sar, country),
      priceTo: sarTo == null ? null : _price(sarTo, country),
      rentPeriod: rent,
      isNew: isNew,
      views: views,
    );

    return [
      item(5800, 'مطعم مشويات عائلي', ListingKind.sale, DemoImages.grillRestaurant, sar: 450000, isNew: true, views: 1240),
      item(
        5801,
        'سلسلة مطاعم · 3 فروع',
        ListingKind.private,
        DemoImages.restaurantChain,
        sar: 1200000,
        sarTo: 1500000,
        isNew: true,
        views: 86,
      ),
      item(5802, 'شقة 3 غرف · حي الملقا', ListingKind.rent, DemoImages.apartment, sar: 4500, rent: RentPeriod.monthly, views: 412),
      item(5803, 'تويوتا لاندكروزر 2022', ListingKind.auction, DemoImages.landCruiser, sar: 268000, views: 2031),
      item(5804, 'كافيه مختص للبيع', ListingKind.sale, DemoImages.coffee, sar: 320000, views: 322),
      item(5805, 'فيلا دورين مع ملحق', ListingKind.rent, DemoImages.villa, sar: 120000, rent: RentPeriod.yearly, views: 190),
      item(5806, 'تمويل شراء مطعم جاهز', ListingKind.financing, DemoImages.restaurantChain, sar: 500000, views: 73),
      item(5807, 'مقهى مختص · تم البيع', ListingKind.sold, DemoImages.coffee, sar: 210000, views: 958),
      item(5808, 'وكالة معدات مطابخ', ListingKind.agency, DemoImages.grillRestaurant, sar: 8000, isNew: true, views: 41),
      item(5809, 'موزع مواد غذائية', ListingKind.distributor, DemoImages.apartment, sar: 9500, views: 57),
      item(5810, 'أجهزة قهوة مختصة بالجملة', ListingKind.products, DemoImages.coffee, sar: 3200, views: 120),
      item(5811, 'مصنع مفروشات سعودي', ListingKind.saudiFactory, DemoImages.villa, sar: 2500000, views: 305),
    ];
  }
}
