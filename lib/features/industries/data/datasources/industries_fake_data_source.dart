import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/industries/data/datasources/industries_remote_data_source.dart';
import 'package:etmam/features/industries/domain/entities/factories_query.dart';
import 'package:etmam/features/industries/domain/entities/industry.dart';
import 'package:etmam/features/industries/domain/entities/saudi_factory.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';

/// مصانع تجريبية بنفس محتوى فيجما (SI01 / SI02) لحد ما يجهز الـ API.
/// لتشغيل الـ API الحقيقي: flutter run --dart-define=FAKE_DATA=false
class IndustriesFakeDataSource implements IndustriesRemoteDataSource {
  static const Duration _latency = Duration(milliseconds: 550);

  @override
  Future<Paginated<SaudiFactory>> getFactories(FactoriesQuery query) async {
    await Future<void>.delayed(_latency);
    final filter = query.filter;
    final term = query.search.trim();
    final matches = factories.where((factory) {
      if (filter.city != null && factory.city != filter.city) return false;
      if (filter.industry != null && factory.industry != filter.industry) return false;
      return term.isEmpty || [factory.name, factory.sells, factory.city].any((value) => value.contains(term));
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

  @override
  Future<SaudiFactory> getFactory(String id) async {
    await Future<void>.delayed(_latency);
    return factories.firstWhere((factory) => factory.id == id, orElse: () => throw StateError('Factory $id not found'));
  }

  static final List<SaudiFactory> factories = [
    SaudiFactory(
      id: 'sf1',
      name: 'مصنع مياه نبع الجنوب',
      industry: Industry.waterBeverages,
      city: 'أبها',
      summary: 'مياه شرب ومياه قلوية وجالونات بكل الأحجام، جاهزين للتوريد للكويت.',
      about:
          'مصنع مياه معبأة بأبها، بننتج مياه شرب ومياه قلوية وجالونات بكل الأحجام، وجاهزين نورّد للكويت بكميات تجارية.',
      sells: 'مياه شرب معبأة، مياه قلوية، جالونات مياه',
      leadTime: 'من 5 إلى 7 أيام',
      verified: true,
      seller: const ProjectSeller(
        userId: 'u-sf1',
        name: 'سلطان العسيري',
        phone: '+966557810041',
        avatarUrl: DemoImages.avatarKhaled,
        verified: true,
        memberSince: 2022,
      ),
      images: const [
        DemoImages.factoryWater,
        DemoImages.waterBottle,
        DemoImages.factory,
        DemoImages.agencyWater,
        DemoImages.store,
        DemoImages.office,
        DemoImages.distributorSahel,
        DemoImages.land,
      ],
      postedAt: DateTime(2026, 12, 2),
    ),
    SaudiFactory(
      id: 'sf2',
      name: 'مصنع تمور الخيرات',
      industry: Industry.dates,
      city: 'بريدة',
      summary: 'تمور سكري وخلاص ومعمول تمر بعلب يومية وعلب هدايا.',
      about: 'مصنع تمور بالقصيم، بنعبّي تمور سكري وخلاص ومعمول تمر بعلب يومية وعلب هدايا، وجاهزين نورّد للكويت بكميات تجارية.',
      sells: 'تمور سكري، تمور خلاص، معمول تمر',
      leadTime: 'من 4 إلى 6 أيام',
      verified: true,
      seller: const ProjectSeller(
        userId: 'u-sf2',
        name: 'عبدالرحمن المطيري',
        phone: '+966558920052',
        avatarUrl: DemoImages.avatarAbdullah,
        verified: true,
        memberSince: 2021,
      ),
      images: const [DemoImages.factoryDates, DemoImages.productDates, DemoImages.sweets, DemoImages.factory],
      postedAt: DateTime(2026, 11, 30),
    ),
    SaudiFactory(
      id: 'sf3',
      name: 'مصنع الوفاء للورقيات',
      industry: Industry.paperCleaning,
      city: 'الرياض',
      summary: 'مناديل وجه ورولات مطبخ ومناديل جيب بجودة عالية.',
      about: 'مصنع ورقيات بالرياض، بننتج مناديل وجه ورولات مطبخ ومناديل جيب بجودة عالية، والتوريد للكويت أسبوعي.',
      sells: 'مناديل وجه، رولات مطبخ، مناديل جيب',
      leadTime: 'من 5 إلى 7 أيام',
      verified: true,
      seller: const ProjectSeller(
        userId: 'u-sf3',
        name: 'نايف الحربي',
        phone: '+966559030063',
        avatarUrl: DemoImages.avatarFahad,
        verified: true,
        memberSince: 2020,
      ),
      images: const [
        DemoImages.factoryTissues,
        DemoImages.productTissues,
        DemoImages.agencyCleaning,
        DemoImages.factory,
      ],
      postedAt: DateTime(2026, 11, 26),
    ),
    SaudiFactory(
      id: 'sf4',
      name: 'مصنع ريف للألبان',
      industry: Industry.dairy,
      city: 'الخرج',
      summary: 'حليب طازج ولبن وجبنة بيضاء، والتوريد بشحن مبرّد.',
      about: 'مصنع ألبان بالخرج، بننتج حليب طازج ولبن وجبنة بيضاء يومياً، ونورّد للكويت بشحن مبرّد.',
      sells: 'حليب طازج، لبن، جبنة بيضاء',
      leadTime: 'من 2 إلى 3 أيام · شحن مبرّد',
      seller: const ProjectSeller(
        userId: 'u-sf4',
        name: 'تركي السبيعي',
        phone: '+966550140074',
        avatarUrl: DemoImages.avatarSaeed,
        memberSince: 2023,
      ),
      images: const [DemoImages.factoryDairy, DemoImages.factory, DemoImages.store],
      postedAt: DateTime(2026, 11, 20),
    ),
  ];
}
