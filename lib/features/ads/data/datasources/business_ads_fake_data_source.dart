import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/ads/data/datasources/business_ads_remote_data_source.dart';
import 'package:etmam/features/ads/domain/entities/business_ad.dart';
import 'package:etmam/features/ads/domain/entities/business_ad_draft.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/industries/domain/entities/industry.dart';
import 'package:etmam/features/industries/domain/entities/saudi_factory.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';

/// إعلانات الحساب التجاري (DL00) بنفس محتوى فيجما لحد ما يجهز الـ API،
/// حسب نوع الحساب المسجّل (`kind`). التوقيف والحذف والإضافة بينحفظوا طول ما التطبيق شغّال.
/// لتشغيل الـ API الحقيقي: flutter run --dart-define=FAKE_DATA=false
class BusinessAdsFakeDataSource implements BusinessAdsRemoteDataSource {
  BusinessAdsFakeDataSource({
    required this._kind,
    DateTime Function()? clock,
    this._latency = const Duration(milliseconds: 450),
  }) : _clock = clock ?? DateTime.now;

  final BusinessKind Function() _kind;
  final DateTime Function() _clock;
  final Duration _latency;

  /// كل نوع إله قائمته، عشان لو تغيّر الحساب ما تختلط.
  final Map<BusinessKind, List<BusinessAd>> _ads = {};
  int _sequence = 0;

  static const ProjectSeller _me = ProjectSeller(
    userId: 'me',
    name: 'خالد',
    phone: '+966550000000',
    avatarUrl: DemoImages.avatarKhaled,
    verified: true,
    memberSince: 2024,
  );

  List<BusinessAd> get _list => _ads.putIfAbsent(_kind(), () => _seed(_kind()));

  List<BusinessAd> _seed(BusinessKind kind) {
    final now = _clock();
    DateTime daysAgo(int days) => now.subtract(Duration(days: days));
    return switch (kind) {
      // DL00 · إعلانات الوكالة
      BusinessKind.agency => [
        AgencyAd(
          agency: Agency(
            id: 'bag1',
            name: 'وكالة حفاضات ومناديل أطفال',
            owner: 'مؤسسة رواسي للتجارة',
            category: TradeCategory.babyProducts,
            type: AgencyType.exclusive,
            country: Country.saudi,
            city: 'الرياض',
            coverage: 'منطقة الرياض',
            capitalFrom: 250000,
            description: 'حفاضات ومناديل أطفال بكل المقاسات، والمطلوب وكيل عنده مستودع ونقاط بيع بالرياض.',
            seller: _me,
            images: const [DemoImages.agencyDiapers, DemoImages.store, DemoImages.factory, DemoImages.office],
            postedAt: daysAgo(12),
          ),
          status: BusinessAdStatus.active,
          views: 1240,
          chats: 18,
          saves: 36,
        ),
        AgencyAd(
          agency: Agency(
            id: 'bag2',
            name: 'وكالة مستلزمات العناية بالطفل',
            owner: 'مؤسسة رواسي للتجارة',
            category: TradeCategory.babyProducts,
            type: AgencyType.nonExclusive,
            country: Country.saudi,
            city: 'جدة',
            coverage: 'منطقة مكة المكرمة',
            capitalFrom: 150000,
            description: 'مستلزمات عناية بالطفل من كريمات وشامبو ولوشن، والمطلوب وكيل بجدة.',
            seller: _me,
            images: const [DemoImages.agencySkincare, DemoImages.perfumeShop],
            postedAt: daysAgo(20),
          ),
          status: BusinessAdStatus.paused,
          views: 420,
          chats: 5,
          saves: 11,
        ),
      ],
      // DL00 · إعلانات الموزّع (والمنتجات نفس الشاشة بفيجما)
      BusinessKind.distributor || BusinessKind.products => [
        DistributorAd(
          distributor: Distributor(
            id: 'bds1',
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
            approved: true,
            description:
                'بنوزّع مواد غذائية أساسية ومنظفات ع البقالات والسوبرماركت بالرياض والقصيم. '
                'وبندوّر ع منتجات ووكالات جديدة نضيفها لخطوط التوزيع.',
            seller: _me,
            images: const [DemoImages.distributorSahel, DemoImages.distributorDuroob, DemoImages.store, DemoImages.factory],
            postedAt: daysAgo(9),
          ),
          status: BusinessAdStatus.active,
          views: 1240,
          chats: 18,
          saves: 36,
        ),
        DistributorAd(
          distributor: Distributor(
            id: 'bds2',
            name: 'الساحل للتوزيع · فرع القصيم',
            company: 'مؤسسة الساحل للتجارة والتوزيع',
            category: TradeCategory.stapleFoods,
            type: DistributionType.retail,
            country: Country.saudi,
            city: 'القصيم',
            coverage: 'القصيم، حائل',
            fleet: 7,
            salesPoints: 90,
            foundedYear: 2019,
            description: 'تغطية مباشرة للبقالات والتموينات بالقصيم وحائل.',
            seller: _me,
            images: const [DemoImages.distributorDuroob, DemoImages.store],
            postedAt: daysAgo(15),
          ),
          status: BusinessAdStatus.paused,
          views: 420,
          chats: 5,
          saves: 11,
        ),
      ],
      // DL00 · إعلانات المصنع
      BusinessKind.factory => [
        FactoryAd(
          factory: SaudiFactory(
            id: 'bfc1',
            name: 'مصنع مياه نبع الجنوب',
            industry: Industry.waterBeverages,
            city: 'أبها',
            summary: 'مياه شرب ومياه قلوية وجالونات بكل الأحجام، جاهزين للتوريد للكويت.',
            about:
                'مصنع مياه معبأة بأبها. بننتج مياه شرب ومياه قلوية وجالونات بكل الأحجام. '
                'وجاهزين نورّد للكويت بكميات تجارية.',
            sells: 'مياه شرب معبأة، مياه قلوية، جالونات مياه',
            leadTime: 'من 5 إلى 7 أيام',
            verified: true,
            seller: _me,
            images: const [
              DemoImages.factoryWater,
              DemoImages.factory,
              DemoImages.store,
              DemoImages.office,
              DemoImages.agencyWater,
              DemoImages.factory,
              DemoImages.store,
              DemoImages.office,
            ],
            postedAt: daysAgo(6),
          ),
          status: BusinessAdStatus.active,
          views: 1240,
          chats: 18,
          saves: 36,
        ),
        FactoryAd(
          factory: SaudiFactory(
            id: 'bfc2',
            name: 'نبع الجنوب · خط المياه القلوية',
            industry: Industry.waterBeverages,
            city: 'أبها',
            summary: 'مياه قلوية بعبوات مختلفة للتوريد للكويت.',
            about: 'خط إنتاج مياه قلوية بعبوات 330 مل و600 مل و1.5 لتر، للتوريد للكويت بكميات تجارية.',
            sells: 'مياه قلوية',
            leadTime: 'من 5 إلى 7 أيام',
            verified: true,
            seller: _me,
            images: const [DemoImages.factoryDairy, DemoImages.factory],
            postedAt: daysAgo(14),
          ),
          status: BusinessAdStatus.paused,
          views: 420,
          chats: 5,
          saves: 11,
        ),
      ],
    };
  }

  @override
  Future<BusinessAdsPage> getMyBusinessAds(BusinessAdStatus status) async {
    await Future<void>.delayed(_latency);
    final ads = _list;
    return (
      items: ads.where((ad) => ad.status == status).toList(),
      counts: {for (final value in BusinessAdStatus.values) value: ads.where((ad) => ad.status == value).length},
    );
  }

  @override
  Future<BusinessAd> setPaused(String id, {required bool paused}) async {
    await Future<void>.delayed(_latency);
    final ads = _list;
    final index = ads.indexWhere((ad) => ad.id == id);
    if (index < 0) throw StateError('Business ad $id not found');
    final updated = ads[index].withStatus(paused ? BusinessAdStatus.paused : BusinessAdStatus.active);
    ads[index] = updated;
    return updated;
  }

  @override
  Future<void> delete(String id) async {
    await Future<void>.delayed(_latency);
    _list.removeWhere((ad) => ad.id == id);
  }

  @override
  Future<BusinessAd> submit(BusinessAdDraft draft) async {
    await Future<void>.delayed(_latency);
    final ad = _fromDraft(draft, id: 'bnew${++_sequence}');
    _list.insert(0, ad);
    return ad;
  }

  @override
  Future<void> saveDraft(BusinessAdDraft draft) => Future<void>.delayed(_latency);

  BusinessAd _fromDraft(BusinessAdDraft draft, {required String id}) {
    final images = draft.photos;
    final city = draft.city ?? '';
    return switch (draft.kind) {
      BusinessKind.agency => AgencyAd(
        agency: Agency(
          id: id,
          name: draft.name.trim(),
          owner: draft.company.trim(),
          category: draft.category ?? TradeCategory.babyProducts,
          type: draft.agencyType,
          country: draft.country,
          city: city,
          coverage: draft.coverage.trim(),
          capitalFrom: draft.capital,
          description: draft.description.trim(),
          seller: _me,
          images: images,
          postedAt: _clock(),
        ),
        status: BusinessAdStatus.active,
        views: 0,
        chats: 0,
        saves: 0,
      ),
      BusinessKind.distributor || BusinessKind.products => DistributorAd(
        distributor: Distributor(
          id: id,
          name: draft.name.trim(),
          company: draft.company.trim(),
          category: draft.category ?? TradeCategory.stapleFoods,
          type: draft.distributionType ?? DistributionType.wholesale,
          country: draft.country,
          city: city,
          coverage: draft.regions.join('، '),
          fleet: draft.fleet ?? 0,
          salesPoints: draft.salesPoints ?? 0,
          foundedYear: draft.foundedYear ?? _clock().year,
          description: draft.description.trim(),
          seller: _me,
          images: images,
          postedAt: _clock(),
        ),
        status: BusinessAdStatus.active,
        views: 0,
        chats: 0,
        saves: 0,
      ),
      BusinessKind.factory => FactoryAd(
        factory: SaudiFactory(
          id: id,
          name: draft.name.trim(),
          industry: draft.industry ?? Industry.food,
          city: city,
          summary: draft.description.trim(),
          about: draft.description.trim(),
          sells: draft.sells.trim(),
          leadTime: draft.leadTime ?? '',
          seller: _me,
          images: images,
          postedAt: _clock(),
        ),
        status: BusinessAdStatus.active,
        views: 0,
        chats: 0,
        saves: 0,
      ),
    };
  }
}
