import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/projects/data/datasources/projects_fake_data_source.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ProjectsFakeDataSource source;

  setUp(() => source = ProjectsFakeDataSource(now: () => DateTime(2026, 12, 7), latency: Duration.zero));

  Future<List<String>> ids(ProjectsQuery query) async =>
      (await source.getProjects(query.copyWith(perPage: 100))).items.map((p) => p.id).toList();

  group('ProjectsFakeDataSource', () {
    test('has a detail screen for every category (D01–D31, goods and distinctive plates)', () async {
      final page = await source.getProjects(const ProjectsQuery(filter: ProjectsFilter(), perPage: 100));
      final categories = page.items.map((project) => project.category).toSet();
      expect(categories, {...ProjectCategory.saleFilter, ProjectCategory.distinctivePlates});
      expect(ProjectCategory.saleFilter, hasLength(34));
      expect(ProjectCategory.saleFilter, contains(ProjectCategory.cars));
      expect(ProjectCategory.saleFilter, isNot(contains(ProjectCategory.distinctivePlates)));
      expect(ProjectCategory.auctionFilter, hasLength(32));
      for (final project in page.items) {
        final details = await source.getProject(project.id);
        expect(details.stats, isNotEmpty, reason: project.id);
        expect(details.images.length, 8, reason: project.id);
      }
    });

    test('cars include their distinctive plates, and plates filter alone', () async {
      expect(ProjectCategory.distinctivePlates.parent, ProjectCategory.cars);
      expect(ProjectCategory.cars.subcategories, [ProjectCategory.distinctivePlates]);
      final cars = await ids(const ProjectsQuery(filter: ProjectsFilter(categories: {ProjectCategory.cars})));
      expect(cars, containsAll(['p-6101', 'p-6102', 'p-6103']));
      final plates = await ids(
        const ProjectsQuery(filter: ProjectsFilter(categories: {ProjectCategory.distinctivePlates})),
      );
      expect(plates, unorderedEquals(['p-6102', 'p-6103']));
      final kuwaitPlates = await ids(
        const ProjectsQuery(
          filter: ProjectsFilter(categories: {ProjectCategory.distinctivePlates}, country: Country.kuwait),
        ),
      );
      expect(kuwaitPlates, ['p-6103']);
    });

    test('starts with the SP01 cards in Figma order', () async {
      final first = await ids(const ProjectsQuery(filter: ProjectsFilter()));
      expect(first.take(7), ['p-5732', 'p-5750', 'p-5751', 'p-5688', 'p-5702', 'p-5611', 'p-5755']);
    });

    test('keeps the Figma differences between categories', () async {
      final license = await source.getProject('p-5873');
      expect(license.rent, isNull);
      expect(license.stage, ProjectStage.stopped);
      expect(license.statsTitle, 'بيانات الرخصة');

      final platform = await source.getProject('p-5838');
      expect(platform.rent?.kind, RentKind.hosting);
      expect(platform.rent?.monthsLeft, 9);

      final restaurant = await source.getProject('p-5732');
      expect(restaurant.licenses.where((l) => !l.active).map((l) => l.name), ['الشهادة الصحية']);
    });

    test('filters by country, categories, city, price cap and search', () async {
      final kuwait = await ids(const ProjectsQuery(filter: ProjectsFilter(country: Country.kuwait)));
      expect(kuwait, containsAll(['p-5745', 'p-5768', 'p-5750']));
      expect(kuwait, isNot(contains('p-5732')));

      final cafes = await ids(const ProjectsQuery(filter: ProjectsFilter(categories: {ProjectCategory.cafe})));
      expect(cafes, ['p-5751', 'p-5745']);

      final jeddah = await ids(const ProjectsQuery(filter: ProjectsFilter(country: Country.saudi, city: 'جدة')));
      expect(jeddah, containsAll(['p-5790', 'p-5902', 'p-5930']));

      final cheap = await ids(
        const ProjectsQuery(
          filter: ProjectsFilter(maxPrice: PriceCap(amount: 100000, country: Country.saudi)),
        ),
      );
      expect(cheap, containsAll(['p-5755', 'p-5873', 'p-5884', 'p-5930']));
      expect(cheap, isNot(contains('p-5732')));

      expect(await ids(const ProjectsQuery(filter: ProjectsFilter(), search: '#5913')), ['p-5913']);
    });

    test('verified only hides unverified sellers', () async {
      final all = await source.countProjects(const ProjectsFilter());
      final verified = await source.countProjects(const ProjectsFilter(verifiedOnly: true));
      expect(verified, all - 2);
    });

    test('sorts by price and views', () async {
      final low = await ids(const ProjectsQuery(filter: ProjectsFilter(), sort: ProjectSort.priceLow));
      expect(low.first, 'p-6201');
      final viewed = await ids(const ProjectsQuery(filter: ProjectsFilter(), sort: ProjectSort.mostViewed));
      expect(viewed.first, 'p-5803');
    });

    test('remembers favorites', () async {
      await source.setFavorite('p-5732', favorite: true);
      expect((await source.getProject('p-5732')).favorite, isTrue);
      await source.setFavorite('p-5732', favorite: false);
      expect((await source.getProject('p-5732')).favorite, isFalse);
    });
  });
}
