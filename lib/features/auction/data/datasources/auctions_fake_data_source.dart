import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/auction/data/datasources/auctions_remote_data_source.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/projects/data/datasources/projects_fake_data_source.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';

/// سوم تجريبي بنفس فيجما (SM01 و SD01–SD31) لحد ما يجهز الـ API.
/// تفاصيل كل سوم هي نفس تفاصيل المشروع (D01–D31) + كرت السوم، فبنبني على [ProjectsFakeDataSource].
class AuctionsFakeDataSource implements AuctionsRemoteDataSource {
  AuctionsFakeDataSource(this._projects, {DateTime Function()? now, this._latency = const Duration(milliseconds: 600)})
    : _now = now ?? DateTime.now;

  final ProjectsFakeDataSource _projects;
  final DateTime Function() _now;
  final Duration _latency;

  final Set<String> _favorites = {};

  /// الكروت بالرئيسية («ينتهي قريباً») بأرقام قديمة.
  static const Map<String, String> _aliases = {'a1': 'p-5732', 'a2': 'p-5751', 'a3': 'p-5774'};

  late final DateTime _start = _now();

  late final List<AuctionDetails> _all = _build();

  @override
  Future<Paginated<AuctionListing>> getAuctions(ProjectsQuery query) async {
    await Future<void>.delayed(_latency);
    final matches = _search(query.filter, query.search);
    switch (query.sort) {
      case ProjectSort.endingSoon:
        matches.sort((a, b) => a.auction.endsAt.compareTo(b.auction.endsAt));
      case ProjectSort.priceLow:
        matches.sort((a, b) => _inSar(a).compareTo(_inSar(b)));
      case ProjectSort.priceHigh:
        matches.sort((a, b) => _inSar(b).compareTo(_inSar(a)));
      case ProjectSort.mostViewed:
        matches.sort((a, b) => b.project.views.compareTo(a.project.views));
      case ProjectSort.newest:
        break;
    }
    final start = (query.page - 1) * query.perPage;
    final items = matches.skip(start).take(query.perPage).map(_listing).toList();
    return Paginated(
      items: items,
      page: query.page,
      hasMore: start + items.length < matches.length,
      total: matches.length,
    );
  }

  @override
  Future<int> countAuctions(ProjectsFilter filter) async {
    await Future<void>.delayed(_latency ~/ 2);
    return _search(filter, '').length;
  }

  @override
  Future<AuctionDetails> getAuction(String id) async {
    await Future<void>.delayed(_latency);
    final auction = _find(id);
    if (!_favorites.contains(auction.project.id)) return auction;
    return AuctionDetails(project: _projects.variant(auction.project, favorite: true), auction: auction.auction);
  }

  @override
  Future<AuctionInfo> placeBid(String id, {required num amount}) async {
    await Future<void>.delayed(_latency);
    final index = _all.indexOf(_find(id));
    final current = _all[index].auction;
    if (amount < current.minNextBid) throw StateError('Bid below ${current.minNextBid}');
    final updated = AuctionInfo(
      openingPrice: current.openingPrice,
      minIncrement: current.minIncrement,
      endsAt: current.endsAt,
      bidsCount: current.bidsCount + 1,
      biddersCount: current.biddersCount + (current.bids.any((bid) => bid.isMine) ? 0 : 1),
      bids: [
        AuctionBid(bidderName: 'أنت', amount: amount, placedAt: _now(), isMine: true),
        ...current.bids,
      ],
    );
    _all[index] = _all[index].withAuction(updated);
    return updated;
  }

  @override
  Future<void> setFavorite(String id, {required bool favorite}) async {
    await Future<void>.delayed(_latency ~/ 2);
    final projectId = _find(id).project.id;
    if (favorite) {
      _favorites.add(projectId);
    } else {
      _favorites.remove(projectId);
    }
  }

  @override
  Future<void> reportAuction(String id, {required String reason}) => Future<void>.delayed(_latency);

  AuctionDetails _find(String id) {
    final key = _aliases[id] ?? id;
    return _all.firstWhere(
      (auction) => auction.project.id == key,
      orElse: () => throw StateError('Auction $id not found'),
    );
  }

  List<AuctionDetails> _search(ProjectsFilter filter, String term) {
    final text = term.trim().replaceFirst('#', '');
    final now = _now();
    final cap = filter.maxPrice;
    return _all.where((auction) {
      final project = auction.project;
      if (filter.country != null && project.country != filter.country) return false;
      if (!filter.allCategories && !filter.categories.contains(project.category)) return false;
      if (filter.city != null && project.city != filter.city) return false;
      if (filter.verifiedOnly && !project.seller.verified) return false;
      if (filter.endingSoon && !auction.auction.isEndingSoon(now)) return false;
      if (cap != null && _inSar(auction) >= cap.amount * _sarRate(cap.country)) return false;
      if (text.isEmpty) return true;
      return project.title.contains(text) ||
          (project.city?.contains(text) ?? false) ||
          project.number.toString().contains(text);
    }).toList();
  }

  AuctionListing _listing(AuctionDetails auction) {
    final project = auction.project;
    return AuctionListing(
      id: project.id,
      number: project.number,
      title: ProjectsFakeDataSource.cardTitles[project.id] ?? project.title,
      country: project.country,
      category: project.category,
      city: project.city,
      imageUrl: project.imageUrl,
      price: auction.auction.currentBid,
      views: project.views,
      endsAt: auction.auction.endsAt,
    );
  }

  static num _inSar(AuctionDetails auction) => auction.auction.currentBid * _sarRate(auction.project.country);

  static double _sarRate(Country country) => switch (country) {
    Country.kuwait => 12.2,
    Country.bahrain => 9.95,
    Country.oman => 9.74,
    Country.qatar => 1.03,
    Country.uae => 1.02,
    Country.saudi => 1,
  };

  // ---------------------------------------------------------------------------
  // SM01 بالترتيب: كروت فيجما أول (مع اللاندكروزر)، وبعدها باقي الأقسام.
  // ---------------------------------------------------------------------------

  List<AuctionDetails> _build() {
    final catalog = _projects.catalog;
    final restaurant = catalog.first;
    final car = _projects.variant(
      catalog.firstWhere((project) => project.category == ProjectCategory.other),
      id: 'p-5740',
      number: 5740,
      category: ProjectCategory.cars,
      title: 'تويوتا لاندكروزر 2022 فل كامل',
      subtitle: 'ممشى قليل، صيانة وكالة، ومواصفات خليجية',
      price: 185000,
      views: 860,
      cover: DemoImages.landCruiser,
    );
    final projects = [restaurant, car, ...catalog.skip(1)];

    return [
      for (final (index, project) in projects.indexed)
        AuctionDetails(project: project, auction: _auctionFor(project, index)),
    ];
  }

  /// أرقام SD01–SD31 بالزبط (سعر الافتتاح وأقل زيادة)، والباقي على نفس النسب.
  static const Map<String, (num, num)> _figma = {
    'p-5732': (324000, 2500),
    'p-5745': (16600, 100),
    'p-5761': (230000, 1500),
    'p-5768': (9000, 100),
    'p-5774': (1332000, 9500),
    'p-5782': (5400000, 37500),
    'p-5790': (151000, 1000),
    'p-5795': (1980000, 14000),
    'p-5803': (972000, 7000),
    'p-5811': (274000, 2000),
    'p-5818': (281000, 2000),
    'p-5824': (374000, 2500),
    'p-5831': (792000, 5500),
    'p-5838': (1584000, 11000),
    'p-5845': (684000, 5000),
    'p-5851': (130000, 1000),
    'p-5857': (245000, 1500),
    'p-5862': (86000, 500),
    'p-5868': (1728000, 12000),
    'p-5873': (68000, 500),
    'p-5879': (115000, 1000),
    'p-5884': (50000, 500),
    'p-5890': (173000, 1000),
    'p-5896': (202000, 1500),
    'p-5902': (223000, 1500),
    'p-5907': (2304000, 16000),
    'p-5913': (540000, 4000),
    'p-5919': (1152000, 8000),
    'p-5924': (94000, 500),
    'p-5930': (65000, 500),
    'p-5936': (187000, 1500),
  };

  /// «ينتهي قريباً» بـ SM01، والمطعم بالزبط مثل SD01 (00 يوم 02:14:33).
  static const Map<String, Duration> _endingSoon = {
    'p-5732': Duration(hours: 2, minutes: 14, seconds: 33),
    'p-5740': Duration(hours: 5, minutes: 40),
    'p-5751': Duration(hours: 9, minutes: 5),
    'p-5755': Duration(hours: 18, minutes: 20),
  };

  AuctionInfo _auctionFor(ProjectDetails project, int index) {
    final current = project.price ?? 0;
    final small = project.country.decimals == 3;
    final (opening, increment) =
        _figma[project.id] ??
        (
          _round(current * 0.72, small ? 100 : 1000),
          _round(current * 0.005, small ? 100 : 500).clamp(small ? 100 : 500, double.infinity),
        );
    final endsIn =
        _endingSoon[project.id] ?? Duration(days: index % 6 + 1, hours: index * 7 % 24, minutes: index * 13 % 60);
    const minutesAgo = [1, 6, 12, 20, 34, 51];
    const bidders = [
      ('أبو فهد', DemoImages.avatarFahad),
      ('سعود ع.', DemoImages.avatarAbdullah),
      ('مزايد 4,821', null),
    ];

    return AuctionInfo(
      openingPrice: opening,
      minIncrement: increment,
      endsAt: _start.add(endsIn),
      bidsCount: minutesAgo.length,
      biddersCount: bidders.length,
      bids: [
        for (final (i, ago) in minutesAgo.indexed)
          AuctionBid(
            bidderName: bidders[i % bidders.length].$1,
            avatarUrl: bidders[i % bidders.length].$2,
            amount: current - i * increment * 2,
            placedAt: _start.subtract(Duration(minutes: ago)),
          ),
      ],
    );
  }

  static num _round(num value, int step) => (value / step).round() * step;
}
