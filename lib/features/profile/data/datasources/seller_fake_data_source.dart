import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/profile/data/datasources/seller_remote_data_source.dart';
import 'package:etmam/features/profile/domain/entities/followed_seller.dart';
import 'package:etmam/features/profile/domain/entities/seller_feedback.dart';
import 'package:etmam/features/profile/domain/entities/seller_listing.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';

/// بروفايل «أبو فيصل» بنفس محتوى فيجما (SP01–SP10) لحد ما يجهز الـ API.
/// أي بائع تاني بياخد نفس البيانات باسمه وصورته (من تفاصيل الإعلانات).
/// لتشغيل الـ API الحقيقي: flutter run --dart-define=FAKE_DATA=false
class SellerFakeDataSource implements SellerRemoteDataSource {
  SellerFakeDataSource({DateTime Function()? clock, this._latency = const Duration(milliseconds: 600)})
    : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;
  final Duration _latency;

  /// المتابَعين (FO01) بتنحفظ هون عشان ترجع صح لما يفتح البروفايل أو القائمة مرة تانية.
  late final Map<String, FollowedSeller> _following = {for (final seller in _seedFollowing()) seller.id: seller};

  /// اللي ألغى متابعتهم، عشان «تراجع» يرجّعهم بنفس بياناتهم.
  final Map<String, FollowedSeller> _unfollowed = {};
  final List<SellerReview> _addedReviews = [];
  int _reportCounter = 20841;

  static const String abuFaisalId = 'u-501';

  /// البائعين اللي بيطلعوا بتفاصيل الإعلانات (الاسم والصورة والرابط).
  static const Map<String, ({String name, String slug, String? avatar})> _sellers = {
    abuFaisalId: (name: 'أبو فيصل', slug: 'abufaisal', avatar: DemoImages.avatarSaeed),
    'u-503': (name: 'سارة القحطاني', slug: 'sara.q', avatar: DemoImages.financierSara),
    'u-506': (name: 'سعود الحربي', slug: 'saud.h', avatar: DemoImages.financierAbdulaziz),
    'u-507': (name: 'فهد العتيبي', slug: 'fahad.o', avatar: DemoImages.avatarFahad),
    'u-510': (name: 'عقارات الملقا', slug: 'malqa.re', avatar: DemoImages.avatarAbdullah),
    'u-511': (name: 'ماجد الشهري', slug: 'majed.sh', avatar: DemoImages.avatarKhaled),
    'u-512': (name: 'أم ريم', slug: 'umreem', avatar: DemoImages.avatarSara),
  };

  @override
  Future<SellerProfile> getSeller(String id) async {
    await Future<void>.delayed(_latency);
    final seller = _sellers[id] ?? _sellers[abuFaisalId]!;
    final added = _addedReviews.where((review) => review.id.startsWith(id)).toList();
    return SellerProfile(
      id: id,
      name: seller.name,
      slug: seller.slug,
      phone: '+966551234567',
      avatarUrl: seller.avatar,
      verified: true,
      country: Country.saudi,
      city: 'الرياض',
      memberSince: 2023,
      stats: const SellerStats(activeListings: 14, completedDeals: 7, handovers: 5),
      trust: const SellerTrust(responseRate: 96, responseMinutes: 45, identityVerified: true),
      bio:
          'مستثمر بقطاع المطاعم والكوفيهات من أكثر من 10 سنين، بعت عن طريق إتمام 7 مشاريع. '
          'بحب التعامل الواضح والسريع، وكل إعلاناتي موثّقة بالسجل والعقود.',
      rating: _rating(added),
      listingCounts: SellerListingCounts(
        byKind: {
          for (final kind in [ListingKind.sale, ListingKind.auction, ListingKind.private, ListingKind.rent])
            kind: _active.where((listing) => listing.kind == kind).length,
        },
        sold: _sold.length,
      ),
      reviews: [...added, ..._reviews()].take(2).toList(),
      rateableDeal: const RateableDeal(id: 'p-5732', title: 'مطعم مشويات جاهز للبيع', number: 5732),
      isFollowing: _following.containsKey(id),
    );
  }

  @override
  Future<Paginated<SellerListing>> getListings(SellerListingsQuery query) async {
    await Future<void>.delayed(_latency);
    final source = query.kind == ListingKind.sold ? _sold : _active;
    final matches = [
      for (final listing in source)
        if (query.kind == null || query.kind == ListingKind.sold || listing.kind == query.kind) listing,
    ];
    switch (query.sort) {
      case SellerListingsSort.newest:
        break;
      case SellerListingsSort.priceLow:
        matches.sort((a, b) => (a.price ?? 0).compareTo(b.price ?? 0));
      case SellerListingsSort.priceHigh:
        matches.sort((a, b) => (b.price ?? 0).compareTo(a.price ?? 0));
      case SellerListingsSort.mostViewed:
        matches.sort((a, b) => b.views.compareTo(a.views));
    }
    final start = (query.page - 1) * query.perPage;
    final items = matches.skip(start).take(query.perPage).toList();
    return Paginated(
      items: items,
      page: query.page,
      hasMore: start + items.length < matches.length,
      total: matches.length,
    );
  }

  @override
  Future<Paginated<SellerReview>> getReviews(String sellerId, {int page = 1}) async {
    await Future<void>.delayed(_latency);
    const perPage = 10;
    final all = [..._addedReviews.where((review) => review.id.startsWith(sellerId)), ..._reviews()];
    final items = all.skip((page - 1) * perPage).take(perPage).toList();
    return Paginated(items: items, page: page, hasMore: page * perPage < all.length, total: all.length);
  }

  @override
  Future<void> setFollowing(String sellerId, {required bool following}) async {
    await Future<void>.delayed(_latency ~/ 2);
    if (following) {
      _following[sellerId] = _unfollowed.remove(sellerId) ?? _newFollow(sellerId);
    } else if (_following.remove(sellerId) case final removed?) {
      _unfollowed[sellerId] = removed;
    }
  }

  @override
  Future<List<FollowedSeller>> getFollowing({FollowingSort sort = FollowingSort.newest, String query = ''}) async {
    await Future<void>.delayed(_latency);
    final term = query.trim();
    final items = [
      for (final seller in _following.values)
        if (term.isEmpty || seller.name.contains(term) || seller.city.contains(term)) seller,
    ];
    switch (sort) {
      case FollowingSort.newest:
        items.sort((a, b) => b.followedAt.compareTo(a.followedAt));
      case FollowingSort.hasNew:
        items.sort((a, b) => b.newListings.compareTo(a.newListings));
      case FollowingSort.topRated:
        items.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return items;
  }

  @override
  Future<void> setFollowNotifications(String sellerId, {required bool enabled}) async {
    await Future<void>.delayed(_latency ~/ 3);
    final seller = _following[sellerId];
    if (seller != null) _following[sellerId] = seller.copyWith(notificationsOn: enabled);
  }

  /// متابعة جديدة من البروفايل: بياخد الاسم والصورة من [_sellers].
  FollowedSeller _newFollow(String id) {
    final seller = _sellers[id] ?? _sellers[abuFaisalId]!;
    return FollowedSeller(
      id: id,
      name: seller.name,
      avatarUrl: seller.avatar,
      verified: true,
      rating: 4.8,
      activeListings: 14,
      city: 'الرياض',
      followedAt: _clock(),
    );
  }

  /// FO01 · نفس الترتيب والأرقام اللي بفيجما (الأحدث متابعة أول).
  List<FollowedSeller> _seedFollowing() {
    final now = _clock();
    DateTime daysAgo(int days) => now.subtract(Duration(days: days));
    return [
      FollowedSeller(
        id: abuFaisalId,
        name: 'أبو فيصل',
        avatarUrl: DemoImages.avatarSaeed,
        verified: true,
        rating: 4.8,
        activeListings: 12,
        city: 'الرياض',
        newListings: 2,
        online: true,
        followedAt: daysAgo(2),
      ),
      FollowedSeller(
        id: 'u-503',
        name: 'سارة القحطاني',
        avatarUrl: DemoImages.financierSara,
        verified: true,
        rating: 4.9,
        activeListings: 6,
        city: 'الرياض',
        newListings: 1,
        online: true,
        followedAt: daysAgo(5),
      ),
      FollowedSeller(
        id: 'u-511',
        name: 'ماجد الشهري',
        avatarUrl: DemoImages.avatarKhaled,
        verified: true,
        rating: 4.6,
        activeListings: 9,
        city: 'الرياض',
        // ST06B: مكتوم
        notificationsOn: false,
        followedAt: daysAgo(9),
      ),
      FollowedSeller(
        id: 'u-510',
        name: 'عقارات الملقا',
        avatarUrl: DemoImages.avatarAbdullah,
        verified: true,
        rating: 4.7,
        activeListings: 24,
        city: 'الرياض',
        // ST06B: مكتوم
        notificationsOn: false,
        followedAt: daysAgo(14),
      ),
      FollowedSeller(
        id: 'u-507',
        name: 'فهد العتيبي',
        avatarUrl: DemoImages.avatarFahad,
        verified: true,
        rating: 4.5,
        activeListings: 4,
        city: 'الكويت',
        followedAt: daysAgo(21),
      ),
      FollowedSeller(
        id: 'u-512',
        name: 'أم ريم',
        avatarUrl: DemoImages.avatarSara,
        verified: true,
        rating: 4.4,
        activeListings: 3,
        city: 'جدة',
        followedAt: daysAgo(30),
      ),
    ];
  }

  @override
  Future<void> rate(RateSellerParams params) async {
    await Future<void>.delayed(_latency);
    _addedReviews.insert(
      0,
      SellerReview(
        id: '${params.sellerId}-r${_addedReviews.length + 1}',
        authorName: 'خالد العنزي',
        authorAvatarUrl: DemoImages.avatarKhaled,
        stars: params.stars,
        comment: params.comment.trim(),
        createdAt: _clock(),
      ),
    );
  }

  @override
  Future<String> report(ReportSellerParams params) async {
    await Future<void>.delayed(_latency);
    return 'R-${_reportCounter++}';
  }

  SellerRating _rating(List<SellerReview> added) {
    final breakdown = {5: 27, 4: 3, 3: 1, 2: 1, 1: 0};
    for (final review in added) {
      breakdown[review.stars] = (breakdown[review.stars] ?? 0) + 1;
    }
    final count = breakdown.values.fold(0, (sum, value) => sum + value);
    final total = breakdown.entries.fold(0, (sum, entry) => sum + entry.key * entry.value);
    return SellerRating(
      // فيجما بيعرض 4.8، والمعدل بيتحدّث مع كل تقييم جديد
      average: double.parse((total / count).toStringAsFixed(1)),
      count: count,
      breakdown: breakdown,
    );
  }

  List<SellerReview> _reviews() {
    final now = _clock();
    SellerReview review(int i, String name, String? avatar, int stars, String comment, Duration ago) => SellerReview(
      id: 'seed-$i',
      authorName: name,
      authorAvatarUrl: avatar,
      stars: stars,
      comment: comment,
      createdAt: now.subtract(ago),
    );
    return [
      review(
        1,
        'سعود الحربي',
        DemoImages.financierAbdulaziz,
        5,
        'تعامل راقي ووضوح بالأوراق، والتسليم تم بالوقت المتفق عليه.',
        const Duration(days: 7),
      ),
      review(
        2,
        'سارة القحطاني',
        DemoImages.financierSara,
        5,
        'رد سريع على كل أسئلتي، وكل المعلومات بالإعلان كانت دقيقة.',
        const Duration(days: 32),
      ),
      review(
        3,
        'فهد الدوسري',
        DemoImages.avatarFahad,
        5,
        'المعاينة كانت سهلة وكل العقود جاهزة، أنصح بالتعامل معه.',
        const Duration(days: 45),
      ),
      review(
        4,
        'عبدالله الشمري',
        DemoImages.avatarAbdullah,
        4,
        'تعامل محترم، بس التفاوض على السعر أخذ وقت شوي.',
        const Duration(days: 70),
      ),
      review(
        5,
        'محمد العتيبي',
        DemoImages.financierMohammed,
        5,
        'من أوضح البائعين اللي تعاملت معهم، والأرقام بالإعلان مطابقة للواقع.',
        const Duration(days: 120),
      ),
    ];
  }

  static const List<SellerListing> _active = [
    SellerListing(
      id: 'p-5755',
      number: 5755,
      title: 'صالون نسائي مجهّز',
      kind: ListingKind.sale,
      country: Country.saudi,
      categoryLabel: 'صالونات',
      imageUrl: DemoImages.salonWomen,
      price: 95000,
      views: 188,
    ),
    SellerListing(
      id: 'p-5732',
      number: 5732,
      title: 'مطعم جاهز · النرجس',
      kind: ListingKind.sale,
      country: Country.saudi,
      categoryLabel: 'مطاعم',
      imageUrl: DemoImages.grillRestaurant,
      price: 450000,
      views: 1240,
    ),
    SellerListing(
      id: 'p-5851',
      number: 5851,
      title: 'محل ورد · الورود',
      kind: ListingKind.auction,
      country: Country.saudi,
      categoryLabel: 'ورد',
      imageUrl: DemoImages.store,
      price: 75000,
      views: 530,
    ),
    SellerListing(
      id: 'p-5818',
      number: 5818,
      title: 'مخبز قائم · حي الروضة',
      kind: ListingKind.auction,
      country: Country.saudi,
      categoryLabel: 'مخابز',
      imageUrl: DemoImages.sweets,
      price: 120000,
      views: 412,
    ),
    SellerListing(
      id: 'p-5702',
      number: 5702,
      title: 'محل عطور بمول الأفنيوز',
      kind: ListingKind.sale,
      country: Country.kuwait,
      categoryLabel: 'عطور',
      imageUrl: DemoImages.perfumeShop,
      price: 18500,
      views: 640,
    ),
    SellerListing(
      id: 'p-5751',
      number: 5751,
      title: 'مقهى مختص · السالمية',
      kind: ListingKind.sale,
      country: Country.kuwait,
      categoryLabel: 'مقاهي',
      imageUrl: DemoImages.coffee,
      price: 32000,
      views: 905,
    ),
    SellerListing(
      id: 'r-7101',
      number: 7101,
      title: 'شقة 3 غرف · الياسمين',
      kind: ListingKind.rent,
      country: Country.saudi,
      categoryLabel: 'شقق',
      imageUrl: DemoImages.apartment,
      price: 4500,
      rentPeriod: RentPeriod.monthly,
      views: 1240,
    ),
    SellerListing(
      id: 'p-5745',
      number: 5745,
      title: 'مقهى مختص · السالمية',
      kind: ListingKind.private,
      country: Country.kuwait,
      categoryLabel: 'مقاهي',
      imageUrl: DemoImages.coffee,
      price: 32000,
      views: 377,
    ),
    SellerListing(
      id: 'p-5688',
      number: 5688,
      title: 'عمارة سكنية تجارية',
      kind: ListingKind.sale,
      country: Country.saudi,
      categoryLabel: 'عقارات',
      imageUrl: DemoImages.villa,
      price: 2800000,
      views: 2110,
    ),
    SellerListing(
      id: 'p-5750',
      number: 5750,
      title: 'استوديو بيلاتس · الشرق',
      kind: ListingKind.sale,
      country: Country.kuwait,
      categoryLabel: 'نوادي',
      imageUrl: DemoImages.pilates,
      price: 40000,
      views: 268,
    ),
    SellerListing(
      id: 'p-5611',
      number: 5611,
      title: 'مصنع تعبئة مياه',
      kind: ListingKind.sale,
      country: Country.saudi,
      categoryLabel: 'مصانع',
      imageUrl: DemoImages.waterBottle,
      price: 3200000,
      views: 1580,
    ),
    SellerListing(
      id: 'r-7122',
      number: 7122,
      title: 'شاليه بمسبح · أبحر',
      kind: ListingKind.rent,
      country: Country.saudi,
      categoryLabel: 'شاليهات',
      imageUrl: DemoImages.chalet,
      // إيجار يومي: السعر لليلة
      price: 1800,
      views: 734,
    ),
    SellerListing(
      id: 'p-5831',
      number: 5831,
      title: 'مطبخ مركزي · السلي',
      kind: ListingKind.sale,
      country: Country.saudi,
      categoryLabel: 'مطابخ',
      imageUrl: DemoImages.kitchen,
      price: 210000,
      views: 455,
    ),
    SellerListing(
      id: 'p-5795',
      number: 5795,
      title: 'محل مجوهرات · حولي',
      kind: ListingKind.sale,
      country: Country.kuwait,
      categoryLabel: 'مجوهرات',
      imageUrl: DemoImages.jewelry,
      price: 65000,
      views: 820,
    ),
  ];

  static const List<SellerListing> _sold = [
    SellerListing(
      id: 'p-5732',
      number: 5732,
      title: 'مطعم مشويات · العليا',
      kind: ListingKind.sold,
      country: Country.saudi,
      categoryLabel: 'مطاعم',
      imageUrl: DemoImages.grillRestaurant,
      price: 380000,
      views: 2240,
    ),
    SellerListing(
      id: 'p-5745',
      number: 5745,
      title: 'كوفي شوب · الملقا',
      kind: ListingKind.sold,
      country: Country.saudi,
      categoryLabel: 'مقاهي',
      imageUrl: DemoImages.coffee,
      price: 145000,
      views: 1310,
    ),
    SellerListing(
      id: 'p-5768',
      number: 5768,
      title: 'صالون رجالي · الصحافة',
      kind: ListingKind.sold,
      country: Country.saudi,
      categoryLabel: 'صالونات',
      imageUrl: DemoImages.barber,
      price: 70000,
      views: 860,
    ),
    SellerListing(
      id: 'p-5890',
      number: 5890,
      title: 'محل ملابس · الحمرا',
      kind: ListingKind.sold,
      country: Country.kuwait,
      categoryLabel: 'ملابس',
      imageUrl: DemoImages.store,
      price: 21000,
      views: 640,
    ),
    SellerListing(
      id: 'p-5862',
      number: 5862,
      title: 'مكتب إداري مفروش',
      kind: ListingKind.sold,
      country: Country.saudi,
      categoryLabel: 'مكاتب',
      imageUrl: DemoImages.office,
      price: 95000,
      views: 512,
    ),
    SellerListing(
      id: 'p-5811',
      number: 5811,
      title: 'أرض تجارية · الدمام',
      kind: ListingKind.sold,
      country: Country.saudi,
      categoryLabel: 'أراضي',
      imageUrl: DemoImages.land,
      price: 1900000,
      views: 1990,
    ),
    SellerListing(
      id: 'p-5774',
      number: 5774,
      title: 'سلسلة مطاعم · 3 فروع',
      kind: ListingKind.sold,
      country: Country.saudi,
      categoryLabel: 'مطاعم',
      imageUrl: DemoImages.restaurantChain,
      price: 2400000,
      views: 3120,
    ),
  ];
}
