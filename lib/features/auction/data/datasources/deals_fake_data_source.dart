import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auction/data/datasources/auctions_remote_data_source.dart';
import 'package:etmam/features/auction/data/datasources/deals_remote_data_source.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';

/// «صفقاتي» (DL01–DL02C-6) بنفس أرقام فيجما لحد ما يجهز الـ API.
/// قبول السوم والتمديد والإنهاء بينحفظوا هون طول ما التطبيق شغّال.
/// لتشغيل الـ API الحقيقي: flutter run --dart-define=FAKE_DATA=false
class DealsFakeDataSource implements DealsRemoteDataSource {
  DealsFakeDataSource({DateTime Function()? clock, this._latency = const Duration(milliseconds: 500), this._market})
    : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;
  final Duration _latency;

  /// المزادات الوهمية: لما يزيد سومه من «زد سومك» بتنعكس هون (مثل ما الـ API بيعمل).
  final AuctionsRemoteDataSource? _market;

  late final DateTime _now = _clock();

  /// عدد إعلاناتي (من «إعلاناتي» بقسم ads).
  static const int myAdsCount = 6;

  Future<void> _wait() => Future<void>.delayed(_latency);

  DateTime _yesterdayAt(int hour) => DateTime(_now.year, _now.month, _now.day - 1, hour);

  late final List<MyBid> _myBids = [
    MyBid(
      auctionId: 'p-5732',
      title: 'مطعم مشويات جاهز للبيع',
      imageUrl: DemoImages.grillRestaurant,
      country: Country.saudi,
      myAmount: 450000,
      highestAmount: 455000,
      endsAt: _now.add(const Duration(hours: 2, minutes: 14, seconds: 33)),
      status: MyBidStatus.outbid,
      sellerId: 'u-501',
    ),
    MyBid(
      auctionId: 'p-5745',
      title: 'مقهى قهوة مختصة',
      imageUrl: DemoImages.coffee,
      country: Country.kuwait,
      myAmount: 23000,
      highestAmount: 23000,
      endsAt: _now.add(const Duration(hours: 1, minutes: 58, seconds: 10)),
      status: MyBidStatus.leading,
    ),
    MyBid(
      auctionId: 'p-5803',
      title: 'شاليه فاخر مع مسبح',
      imageUrl: DemoImages.chalet,
      country: Country.saudi,
      myAmount: 1350000,
      highestAmount: 1350000,
      endsAt: _now.add(const Duration(days: 3, hours: 2)),
      status: MyBidStatus.leading,
    ),
    MyBid(
      auctionId: 'p-5768',
      title: 'صالون كوافير رجال',
      imageUrl: DemoImages.barber,
      country: Country.kuwait,
      myAmount: 12500,
      highestAmount: 12800,
      endsAt: _now.add(const Duration(hours: 18, minutes: 20)),
      status: MyBidStatus.outbid,
    ),
    MyBid(
      auctionId: 'p-5702',
      title: 'محل عطور بمول الأفنيوز',
      imageUrl: DemoImages.perfumeShop,
      country: Country.kuwait,
      myAmount: 18500,
      highestAmount: 18500,
      endsAt: _yesterdayAt(18),
      status: MyBidStatus.won,
      sellerId: 'u-503',
    ),
    MyBid(
      auctionId: 'p-5611',
      title: 'مصنع تعبئة مياه',
      imageUrl: DemoImages.waterBottle,
      country: Country.saudi,
      myAmount: 7400000,
      highestAmount: 7600000,
      endsAt: _yesterdayAt(18),
      status: MyBidStatus.lost,
    ),
  ];

  late final Map<String, MyAuction> _auctions = {
    for (final auction in [
      MyAuction(
        id: 'p-5902',
        title: 'محل حلويات شرقية · العليا',
        imageUrl: DemoImages.sweets,
        country: Country.saudi,
        endsAt: _now.add(const Duration(hours: 5, minutes: 42, seconds: 10)),
        openingPrice: 150000,
        highestBid: 186000,
        bidsCount: 12,
        biddersCount: 7,
        hasNewBid: true,
      ),
      MyAuction(
        id: 'p-5896',
        title: 'بقالة تموينات · النخيل',
        imageUrl: DemoImages.store,
        country: Country.saudi,
        endsAt: _now.add(const Duration(days: 2, hours: 3)),
        openingPrice: 55000,
        highestBid: 64500,
        bidsCount: 7,
        biddersCount: 4,
      ),
      MyAuction(
        id: 'p-5913',
        title: 'منجرة أثاث · الصناعية',
        imageUrl: DemoImages.factory,
        country: Country.saudi,
        endsAt: DateTime(_now.year, 11, 20, 20),
        openingPrice: 200000,
        highestBid: 240000,
        bidsCount: 9,
        biddersCount: 5,
        ended: true,
        buyerName: 'فهد العتيبي',
        buyerId: 'u-507',
      ),
    ])
      auction.id: auction,
  };

  /// تفاصيل الإعلانات اللي بتطلع بهيدر صفحات السوم.
  static const Map<String, ({String title, int number, String category, String location})> _listings = {
    'p-5732': (title: 'مطعم مشويات جاهز للبيع', number: 5732, category: 'مطاعم', location: 'السعودية · الرياض'),
    'p-5745': (title: 'مقهى قهوة مختصة جاهز للبيع', number: 5745, category: 'مقاهي', location: 'الكويت · السالمية'),
    'p-5803': (title: 'شاليه فاخر مع مسبح للبيع', number: 5803, category: 'شاليهات', location: 'السعودية · جدة'),
    'p-5768': (title: 'صالون كوافير رجال جاهز للبيع', number: 5768, category: 'صالونات', location: 'الكويت · حولي'),
    'p-5702': (title: 'محل عطور بمول الأفنيوز', number: 5702, category: 'محلات', location: 'الكويت · الفروانية'),
    'p-5611': (title: 'مصنع تعبئة مياه', number: 5611, category: 'مصانع', location: 'السعودية · الرياض'),
    'p-5902': (title: 'محل حلويات شرقية للبيع', number: 5760, category: 'حلويات', location: 'السعودية · الرياض'),
    'p-5896': (title: 'بقالة تموينات للبيع', number: 5896, category: 'بقالات', location: 'السعودية · الرياض'),
    'p-5913': (title: 'منجرة أثاث للبيع', number: 5913, category: 'مصانع', location: 'السعودية · الرياض'),
  };

  /// سعر الافتتاح وأقل زيادة (نفس أرقام السوم المباشر SD).
  static const Map<String, (num, num)> _rules = {
    'p-5732': (324000, 2500),
    'p-5745': (16600, 100),
    'p-5803': (972000, 7000),
    'p-5768': (9000, 100),
    'p-5702': (15100, 100),
    'p-5611': (5400000, 37500),
  };

  /// السومات اللي وصلت على مزاداتي (الأعلى أول).
  late final Map<String, List<DealBid>> _received = {
    'p-5902': [
      _bid('b-1', 'سعود القحطاني', 186000, _now.subtract(const Duration(minutes: 4)), 'u-520'),
      _bid('b-2', 'ريم الشمري', 182500, _now.subtract(const Duration(minutes: 20)), 'u-521'),
      _bid('b-3', 'فهد العتيبي', 180000, _now.subtract(const Duration(hours: 1)), 'u-507'),
      _bid('b-4', 'ماجد الشهري', 172000, _yesterdayAt(21).add(const Duration(minutes: 12)), 'u-511'),
      for (var i = 0; i < 8; i++)
        _bid(
          'b-${5 + i}',
          'مزايد ${4810 + i * 7}',
          168000 - i * 2000,
          _now.subtract(Duration(days: 1, hours: 2 + i)),
          null,
        ),
    ],
    'p-5896': [
      _bid('b-21', 'عبدالله الحربي', 64500, _now.subtract(const Duration(hours: 3)), 'u-506'),
      _bid('b-22', 'أم ريم', 62000, _now.subtract(const Duration(hours: 9)), 'u-512'),
      _bid('b-23', 'ماجد الشهري', 60000, _yesterdayAt(14), 'u-511'),
      for (var i = 0; i < 4; i++)
        _bid(
          'b-${24 + i}',
          'مزايد ${3920 + i * 11}',
          58000 - i * 1000,
          _now.subtract(Duration(days: 2, hours: i)),
          null,
        ),
    ],
    'p-5913': [
      _bid('b-31', 'فهد العتيبي', 240000, DateTime(_now.year, 11, 20, 19), 'u-507'),
      for (var i = 0; i < 8; i++)
        _bid('b-${32 + i}', 'مزايد ${2710 + i * 9}', 235000 - i * 4000, DateTime(_now.year, 11, 19 - i % 3, 12), null),
    ],
  };

  static DealBid _bid(String id, String name, num amount, DateTime at, String? bidderId) =>
      DealBid(id: id, bidderName: name, amount: amount, placedAt: at, bidderId: bidderId);

  DealListingInfo _listing(String id, {String? imageUrl, Country country = Country.saudi}) {
    final info = _listings[id];
    return DealListingInfo(
      id: id,
      title: info?.title ?? '',
      number: info?.number ?? 0,
      country: country,
      imageUrl: imageUrl,
      categoryLabel: info?.category ?? '',
      location: info?.location ?? '',
    );
  }

  bool _isLive(MyAuction auction) => !auction.ended && auction.endsAt.isAfter(_clock());

  @override
  Future<DealsSummary> getSummary() async {
    await Future<void>.delayed(_latency ~/ 2);
    return DealsSummary(
      myAds: myAdsCount,
      receivedBids: _auctions.values.where(_isLive).fold(0, (sum, auction) => sum + auction.bidsCount),
      myBids: _myBids.length,
    );
  }

  /// بيحدّث سوماتي الشغّالة من المزادات (سومي الأعلى وأعلى سوم حالي).
  Future<void> _sync([String? only]) async {
    final auctions = _market;
    if (auctions == null) return;
    final live = [
      for (final bid in _myBids)
        if (bid.status.isLive && (only == null || bid.auctionId == only)) bid,
    ];
    final details = await Future.wait([for (final bid in live) auctions.getAuction(bid.auctionId)]);
    for (final (index, bid) in live.indexed) {
      final current = details[index];
      final mine = current.auction.bids.where((item) => item.isMine).map((item) => item.amount);
      if (mine.isEmpty) continue;
      final myAmount = mine.reduce((a, b) => a > b ? a : b);
      if (myAmount <= bid.myAmount) continue;
      final highest = current.auction.currentBid;
      _myBids[_myBids.indexOf(bid)] = MyBid(
        auctionId: bid.auctionId,
        title: bid.title,
        imageUrl: bid.imageUrl,
        country: bid.country,
        myAmount: myAmount,
        highestAmount: highest > bid.highestAmount ? highest : bid.highestAmount,
        endsAt: bid.endsAt,
        status: myAmount >= highest ? MyBidStatus.leading : MyBidStatus.outbid,
        sellerId: bid.sellerId,
      );
    }
  }

  @override
  Future<List<MyBid>> getMyBids(DealsPhase phase) async {
    await _wait();
    await _sync();
    return [
      for (final bid in _myBids)
        if (bid.status.isLive == (phase == DealsPhase.live)) bid,
    ];
  }

  @override
  Future<MyBidDetails> getMyBidDetails(String auctionId) async {
    await _wait();
    await _sync(auctionId);
    final bid = _myBids.firstWhere(
      (item) => item.auctionId == auctionId,
      orElse: () => throw StateError('Bid on $auctionId not found'),
    );
    final now = _clock();
    final outbidBy = bid.highestAmount > bid.myAmount;
    final (opening, increment) = _rules[auctionId] ?? (bid.highestAmount * 0.7, 1000);
    return MyBidDetails(
      listing: _listing(auctionId, imageUrl: bid.imageUrl, country: bid.country),
      status: bid.status,
      endsAt: bid.endsAt,
      myAmount: bid.myAmount,
      highestAmount: bid.highestAmount,
      openingPrice: opening,
      minIncrement: increment,
      sellerId: bid.sellerId,
      history: [
        if (outbidBy) _bid('h-1', 'سعود ع.', bid.highestAmount, now.subtract(const Duration(minutes: 1)), null),
        DealBid(
          id: 'h-2',
          bidderName: '',
          amount: bid.myAmount,
          placedAt: now.subtract(const Duration(minutes: 6)),
          isMine: true,
        ),
        DealBid(
          id: 'h-3',
          bidderName: '',
          amount: bid.myAmount - increment * 4,
          placedAt: _yesterdayAt(21).add(const Duration(minutes: 12)),
          isMine: true,
        ),
      ],
    );
  }

  @override
  Future<List<MyAuction>> getMyAuctions(DealsPhase phase) async {
    await _wait();
    return [
      for (final auction in _auctions.values)
        if (_isLive(auction) == (phase == DealsPhase.live)) auction,
    ];
  }

  @override
  Future<AuctionBids> getAuctionBids(String auctionId) async {
    await _wait();
    final auction = _auctions[auctionId] ?? (throw StateError('Auction $auctionId not found'));
    return AuctionBids(
      listing: _listing(auctionId, imageUrl: auction.imageUrl, country: auction.country),
      auction: auction,
      bids: List.unmodifiable(_received[auctionId] ?? const []),
    );
  }

  @override
  Future<AcceptedBid> acceptBid(String auctionId, String bidId) async {
    await _wait();
    final auction = _auctions[auctionId] ?? (throw StateError('Auction $auctionId not found'));
    final bid = (_received[auctionId] ?? const <DealBid>[]).firstWhere(
      (item) => item.id == bidId,
      orElse: () => throw StateError('Bid $bidId not found'),
    );
    _auctions[auctionId] = _copy(auction, ended: true, endsAt: _clock(), highestBid: bid.amount, buyer: bid);
    return AcceptedBid(
      listing: _listing(auctionId, imageUrl: auction.imageUrl, country: auction.country),
      bid: bid,
    );
  }

  @override
  Future<MyAuction> extendAuction(String auctionId, DateTime endsAt) async {
    await _wait();
    final auction = _auctions[auctionId] ?? (throw StateError('Auction $auctionId not found'));
    if (!endsAt.isAfter(auction.endsAt)) throw StateError('New end must be after the current one');
    return _auctions[auctionId] = _copy(auction, endsAt: endsAt, hasNewBid: false);
  }

  @override
  Future<void> endAuction(String auctionId) async {
    await _wait();
    final auction = _auctions[auctionId] ?? (throw StateError('Auction $auctionId not found'));
    _auctions[auctionId] = _copy(auction, ended: true, endsAt: _clock());
  }

  static MyAuction _copy(
    MyAuction auction, {
    bool? ended,
    DateTime? endsAt,
    num? highestBid,
    bool? hasNewBid,
    DealBid? buyer,
  }) => MyAuction(
    id: auction.id,
    title: auction.title,
    imageUrl: auction.imageUrl,
    country: auction.country,
    endsAt: endsAt ?? auction.endsAt,
    openingPrice: auction.openingPrice,
    highestBid: highestBid ?? auction.highestBid,
    bidsCount: auction.bidsCount,
    biddersCount: auction.biddersCount,
    hasNewBid: hasNewBid ?? auction.hasNewBid,
    ended: ended ?? auction.ended,
    buyerName: buyer?.bidderName ?? auction.buyerName,
    buyerId: buyer?.bidderId ?? auction.buyerId,
  );
}
