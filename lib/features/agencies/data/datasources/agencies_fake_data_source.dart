import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/agencies/data/datasources/agencies_remote_data_source.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';
import 'package:etmam/features/agencies/domain/entities/trade_query.dart';
import 'package:etmam/features/agencies/domain/entities/wholesale_product.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';

/// وكالات وموزعين ومنتجات تجريبية بنفس محتوى فيجما (VD01–VD03 والتفاصيل) لحد ما يجهز الـ API.
/// لتشغيل الـ API الحقيقي: flutter run --dart-define=FAKE_DATA=false
class AgenciesFakeDataSource implements AgenciesRemoteDataSource {
  static const Duration _latency = Duration(milliseconds: 550);

  @override
  Future<Paginated<Agency>> getAgencies(TradeQuery query) => _page(
    query,
    agencies,
    country: (agency) => agency.country,
    city: (agency) => agency.city,
    category: (agency) => agency.category,
    text: (agency) => [agency.name, agency.owner, agency.coverage],
  );

  @override
  Future<Agency> getAgency(String id) => _find(agencies, (agency) => agency.id == id, id);

  @override
  Future<Paginated<Distributor>> getDistributors(TradeQuery query) => _page(
    query,
    distributors,
    country: (distributor) => distributor.country,
    city: (distributor) => distributor.city,
    category: (distributor) => distributor.category,
    text: (distributor) => [distributor.name, distributor.company, distributor.coverage],
    extra: (distributor) => query.filter.distributionType == null || distributor.type == query.filter.distributionType,
  );

  @override
  Future<Distributor> getDistributor(String id) => _find(distributors, (distributor) => distributor.id == id, id);

  @override
  Future<Paginated<WholesaleProduct>> getProducts(TradeQuery query) => _page(
    query,
    products,
    country: (product) => product.country,
    city: (product) => product.city,
    category: (product) => product.category,
    text: (product) => [product.name, product.supplier],
  );

  @override
  Future<WholesaleProduct> getProduct(String id) => _find(products, (product) => product.id == id, id);

  Future<Paginated<T>> _page<T>(
    TradeQuery query,
    List<T> all, {
    required Country Function(T) country,
    required String Function(T) city,
    required TradeCategory Function(T) category,
    required List<String> Function(T) text,
    bool Function(T)? extra,
  }) async {
    await Future<void>.delayed(_latency);
    final filter = query.filter;
    final term = query.search.trim();
    final matches = all.where((item) {
      if (filter.country != null && country(item) != filter.country) return false;
      if (filter.city != null && city(item) != filter.city) return false;
      if (filter.category != null && category(item) != filter.category) return false;
      if (extra != null && !extra(item)) return false;
      return term.isEmpty || text(item).any((value) => value.contains(term));
    }).toList();
    final start = (query.page - 1) * query.perPage;
    final items = matches.skip(start).take(query.perPage).toList();
    return Paginated(
      items: items,
      page: query.page,
      hasMore: start + items.length < matches.length,
      total: matches.length,
    );
  }

  Future<T> _find<T>(List<T> all, bool Function(T) test, String id) async {
    await Future<void>.delayed(_latency);
    return all.firstWhere(test, orElse: () => throw StateError('Trade listing $id not found'));
  }

  // ---------- الوكالات (VD01 و VD-D01 ← VD-D04) ----------
  static final List<Agency> agencies = [
    Agency(
      id: 'ag1',
      name: 'وكالة حفاضات ومناديل أطفال',
      owner: 'مؤسسة رواسي للتجارة',
      category: TradeCategory.babyProducts,
      type: AgencyType.exclusive,
      country: Country.saudi,
      city: 'الرياض',
      coverage: 'منطقة الرياض',
      capitalFrom: 250000,
      description: 'حفاضات ومناديل أطفال بكل المقاسات، والمطلوب وكيل عنده مستودع ونقاط بيع بالرياض.',
      seller: const ProjectSeller(
        userId: 'u-ag1',
        name: 'فهد الدوسري',
        phone: '+966551230011',
        avatarUrl: DemoImages.avatarFahad,
        verified: true,
        memberSince: 2022,
      ),
      images: const [DemoImages.agencyDiapers, DemoImages.store, DemoImages.factory, DemoImages.office],
      postedAt: DateTime(2026, 11, 28),
    ),
    Agency(
      id: 'ag2',
      name: 'وكالة مياه ومشروبات',
      owner: 'شركة نخلة الشمال للأغذية',
      category: TradeCategory.foodBeverages,
      type: AgencyType.nonExclusive,
      country: Country.saudi,
      city: 'جدة',
      coverage: 'المنطقة الغربية',
      capitalFrom: 180000,
      description: 'مياه معبأة ومشروبات وعصائر، والمطلوب وكيل عنده خبرة بالتوزيع ع المطاعم والبقالات.',
      seller: const ProjectSeller(
        userId: 'u-ag2',
        name: 'عبدالله الغامدي',
        phone: '+966552340022',
        avatarUrl: DemoImages.avatarAbdullah,
        verified: true,
        memberSince: 2021,
      ),
      images: const [DemoImages.agencyWater, DemoImages.waterBottle, DemoImages.factory, DemoImages.store],
      postedAt: DateTime(2026, 11, 25),
    ),
    Agency(
      id: 'ag3',
      name: 'وكالة مستحضرات عناية بالبشرة',
      owner: 'دار الياسمين للتجارة',
      category: TradeCategory.cosmeticsCare,
      type: AgencyType.exclusive,
      country: Country.kuwait,
      city: 'حولي',
      coverage: 'الكويت كاملة',
      capitalFrom: 12000,
      description: 'منتجات عناية بالبشرة والشعر، والمطلوب وكيل عنده علاقات مع الصيدليات ومحلات التجميل.',
      seller: const ProjectSeller(
        userId: 'u-ag3',
        name: 'بو يوسف العنزي',
        phone: '+96555123344',
        avatarUrl: DemoImages.avatarKhaled,
        verified: true,
        memberSince: 2023,
      ),
      images: const [DemoImages.agencySkincare, DemoImages.perfumeShop, DemoImages.store, DemoImages.office],
      postedAt: DateTime(2026, 11, 20),
    ),
    Agency(
      id: 'ag4',
      name: 'وكالة منظفات ومعطرات منزلية',
      owner: 'شركة الأفق الأبيض',
      category: TradeCategory.cleaningPaper,
      type: AgencyType.exclusive,
      country: Country.saudi,
      city: 'الدمام',
      coverage: 'المنطقة الشرقية',
      description: 'منظفات ومعطرات منزلية، والمطلوب وكيل يغطي المنطقة الشرقية وعنده أسطول توزيع.',
      seller: const ProjectSeller(
        userId: 'u-ag4',
        name: 'سعد القحطاني',
        phone: '+966553450044',
        avatarUrl: DemoImages.avatarSaeed,
        verified: true,
        memberSince: 2020,
      ),
      images: const [DemoImages.agencyCleaning, DemoImages.store, DemoImages.factory, DemoImages.office],
      postedAt: DateTime(2026, 11, 16),
    ),
  ];

  // ---------- الموزعين (VD02 و VD-DD01) ----------
  static final List<Distributor> distributors = [
    Distributor(
      id: 'ds1',
      name: 'شركة الساحل للتوزيع',
      company: 'مؤسسة الساحل للتجارة والتوزيع',
      category: TradeCategory.stapleFoods,
      type: DistributionType.wholesale,
      country: Country.saudi,
      city: 'الرياض',
      coverage: 'الرياض، القصيم',
      fleet: 18,
      salesPoints: 220,
      foundedYear: 2015,
      verified: true,
      approved: true,
      description:
          'بنوزّع مواد غذائية أساسية ومنظفات ع البقالات والسوبرماركت بالرياض والقصيم، '
          'وبندوّر ع منتجات ووكالات جديدة نضيفها لخطوط التوزيع.',
      seller: const ProjectSeller(
        userId: 'u-ds1',
        name: 'خالد العتيبي',
        phone: '+966554560011',
        avatarUrl: DemoImages.avatarKhaled,
        verified: true,
        memberSince: 2019,
      ),
      images: const [DemoImages.distributorSahel, DemoImages.distributorDuroob, DemoImages.store, DemoImages.factory],
      postedAt: DateTime(2026, 11, 27),
    ),
    Distributor(
      id: 'ds2',
      name: 'مؤسسة دروب الخليج',
      company: 'مؤسسة دروب الخليج التجارية',
      category: TradeCategory.diapersCare,
      type: DistributionType.exclusive,
      country: Country.saudi,
      city: 'جدة',
      coverage: 'جدة، مكة',
      fleet: 9,
      salesPoints: 140,
      foundedYear: 2018,
      verified: true,
      approved: true,
      description: 'بنوزّع حفاظات أطفال ومنتجات عناية شخصية ع الصيدليات والسوبرماركت بجدة ومكة.',
      seller: const ProjectSeller(
        userId: 'u-ds2',
        name: 'عبدالله الغامدي',
        phone: '+966552340022',
        avatarUrl: DemoImages.avatarAbdullah,
        verified: true,
        memberSince: 2018,
      ),
      images: const [DemoImages.distributorDuroob, DemoImages.distributorSahel, DemoImages.store, DemoImages.office],
      postedAt: DateTime(2026, 11, 24),
    ),
    Distributor(
      id: 'ds3',
      name: 'شركة الجهراء للتوزيع',
      company: 'شركة الجهراء للتجارة العامة',
      category: TradeCategory.perfumesCosmetics,
      type: DistributionType.nonExclusive,
      country: Country.kuwait,
      city: 'الجهراء',
      coverage: 'كل المحافظات',
      fleet: 6,
      salesPoints: 90,
      foundedYear: 2012,
      verified: true,
      description: 'بنوزّع عطور ومستحضرات تجميل ع محلات التجميل والصيدليات بكل محافظات الكويت.',
      seller: const ProjectSeller(
        userId: 'u-ds3',
        name: 'بو فيصل الرشيدي',
        phone: '+96555667788',
        avatarUrl: DemoImages.avatarSaeed,
        verified: true,
        memberSince: 2017,
      ),
      images: const [DemoImages.distributorJahra, DemoImages.perfumeShop, DemoImages.store, DemoImages.office],
      postedAt: DateTime(2026, 11, 21),
    ),
    Distributor(
      id: 'ds4',
      name: 'مؤسسة نجد للإمداد',
      company: 'مؤسسة نجد للإمداد والتموين',
      category: TradeCategory.beveragesWater,
      type: DistributionType.retail,
      country: Country.saudi,
      city: 'بريدة',
      coverage: 'القصيم، حائل',
      fleet: 11,
      salesPoints: 160,
      foundedYear: 2020,
      description: 'بنوزّع مشروبات وعصائر ومياه ع البقالات والكافيهات بالقصيم وحائل، تغطية مباشرة.',
      seller: const ProjectSeller(
        userId: 'u-ds4',
        name: 'عبدالعزيز الشمري',
        phone: '+966557890044',
        avatarUrl: DemoImages.avatarFahad,
        memberSince: 2023,
      ),
      images: const [DemoImages.distributorNajd, DemoImages.waterBottle, DemoImages.store, DemoImages.factory],
      postedAt: DateTime(2026, 11, 18),
    ),
  ];

  // ---------- المنتجات (VD03 و VD-PD01) ----------
  static final List<WholesaleProduct> products = [
    WholesaleProduct(
      id: 'pr1',
      name: 'مناديل ورقية ناعمة · كرتون 30 علبة',
      supplier: 'مصنع الوفاء للورقيات',
      category: TradeCategory.cleaningPaper,
      country: Country.saudi,
      city: 'الرياض',
      price: 45,
      unit: 'كرتون',
      minOrder: 50,
      packContent: '30 علبة · 200 منديل للعلبة',
      delivery: 'متوفر داخل الرياض والقصيم',
      preparation: 'من 2 إلى 3 أيام',
      description:
          'مناديل ورقية ناعمة طبقتين، الكرتون فيه 30 علبة. مناسبة للبقالات والسوبرماركت والمطاعم، والتوريد أسبوعي.',
      seller: const ProjectSeller(
        userId: 'u-pr1',
        name: 'ماجد الشهري',
        phone: '+966558901122',
        avatarUrl: DemoImages.avatarFahad,
        verified: true,
        memberSince: 2021,
      ),
      images: const [DemoImages.productTissues, DemoImages.factoryTissues, DemoImages.store, DemoImages.factory],
      postedAt: DateTime(2026, 11, 29),
    ),
    WholesaleProduct(
      id: 'pr2',
      name: 'عصير برتقال طبيعي · 24 عبوة',
      supplier: 'مصنع بساتين القصيم',
      category: TradeCategory.foodBeverages,
      country: Country.saudi,
      city: 'بريدة',
      price: 38,
      unit: 'كرتون',
      minOrder: 100,
      packContent: '24 عبوة · 330 مل للعبوة',
      delivery: 'متوفر داخل القصيم والرياض',
      preparation: 'من 1 إلى 2 يوم',
      description: 'عصير برتقال طبيعي 100% بدون سكر مضاف، الكرتون فيه 24 عبوة، مناسب للكافيهات والبقالات.',
      seller: const ProjectSeller(
        userId: 'u-pr2',
        name: 'عبدالعزيز الشمري',
        phone: '+966557890044',
        avatarUrl: DemoImages.avatarAbdullah,
        verified: true,
        memberSince: 2022,
      ),
      images: const [DemoImages.productJuice, DemoImages.waterBottle, DemoImages.store, DemoImages.factory],
      postedAt: DateTime(2026, 11, 26),
    ),
    WholesaleProduct(
      id: 'pr3',
      name: 'بخور ودهن عود · علب هدايا',
      supplier: 'دار العود الكويتي',
      category: TradeCategory.cosmeticsCare,
      country: Country.kuwait,
      city: 'العاصمة',
      price: 4.5,
      unit: 'علبة',
      minOrder: 200,
      packContent: 'بخور 50 غ ودهن عود 3 مل بكل علبة',
      delivery: 'متوفر بكل محافظات الكويت',
      preparation: 'من 3 إلى 5 أيام',
      description: 'علب هدايا فاخرة فيها بخور ودهن عود، مناسبة لمحلات العطور والهدايا والمناسبات.',
      seller: const ProjectSeller(
        userId: 'u-pr3',
        name: 'بو يوسف العنزي',
        phone: '+96555123344',
        avatarUrl: DemoImages.avatarKhaled,
        verified: true,
        memberSince: 2023,
      ),
      images: const [DemoImages.productOud, DemoImages.perfumeShop, DemoImages.store, DemoImages.office],
      postedAt: DateTime(2026, 11, 22),
    ),
    WholesaleProduct(
      id: 'pr4',
      name: 'تمور سكري فاخرة · علبة 3 كغ',
      supplier: 'مزارع الخيرات',
      category: TradeCategory.foodBeverages,
      country: Country.saudi,
      city: 'القصيم',
      price: 55,
      unit: 'علبة',
      minOrder: 80,
      packContent: 'علبة 3 كغ تمر سكري',
      delivery: 'متوفر داخل السعودية والكويت',
      preparation: 'من 2 إلى 4 أيام',
      description: 'تمر سكري فاخر من مزارع القصيم بعلب 3 كغ، مناسب للمحلات والهدايا والضيافة.',
      seller: const ProjectSeller(
        userId: 'u-pr4',
        name: 'عبدالرحمن المطيري',
        phone: '+966559012233',
        avatarUrl: DemoImages.avatarSaeed,
        verified: true,
        memberSince: 2021,
      ),
      images: const [DemoImages.productDates, DemoImages.factoryDates, DemoImages.store, DemoImages.factory],
      postedAt: DateTime(2026, 11, 19),
    ),
  ];
}
