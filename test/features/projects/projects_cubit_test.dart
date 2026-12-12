import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/projects/data/datasources/projects_fake_data_source.dart';
import 'package:etmam/features/projects/data/repositories/projects_repository_impl.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';
import 'package:etmam/features/projects/domain/repositories/projects_repository.dart';
import 'package:etmam/features/projects/presentation/cubit/project_details_cubit.dart';
import 'package:etmam/features/projects/presentation/cubit/projects_cubit.dart';
import 'package:etmam/features/projects/presentation/cubit/projects_filter_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockProjectsRepository extends Mock implements ProjectsRepository;

void main() {
  late ProjectsRepository repository;

  setUp(() {
    repository = ProjectsRepositoryImpl(
      ProjectsFakeDataSource(now: () => DateTime(2026, 12, 7), latency: Duration.zero),
    );
  });

  group('ProjectsCubit (SP01)', () {
    test('loads the first page and pages through the rest', () async {
      final cubit = ProjectsCubit<SaleProject>(repository.getProjects);
      await cubit.load();
      expect(cubit.state.status, LoadStatus.ready);
      expect(cubit.state.items, hasLength(10));
      expect(cubit.state.count, 40);
      expect(cubit.state.hasMore, isTrue);

      await cubit.loadMore();
      expect(cubit.state.items, hasLength(20));
      expect(cubit.state.items.map((p) => p.id).toSet(), hasLength(20));
      await cubit.close();
    });

    test('applies the filter, search and sort', () async {
      final cubit = ProjectsCubit<SaleProject>(repository.getProjects);
      await cubit.load();

      await cubit.applyFilter(const ProjectsFilter(categories: {ProjectCategory.cafe}));
      expect(cubit.state.items.map((p) => p.id), ['p-5751', 'p-5745']);

      await cubit.search('السالمية');
      expect(cubit.state.items.map((p) => p.id), ['p-5751']);

      await cubit.reset();
      expect(cubit.state.filter, const ProjectsFilter());
      expect(cubit.state.search, isEmpty);

      await cubit.sortBy(ProjectSort.mostViewed);
      expect(cubit.state.items.first.id, 'p-5803');
      await cubit.close();
    });

    test('shows the failure when the first load fails', () async {
      final failing = _MockProjectsRepository();
      registerFallbackValue(const ProjectsQuery(filter: ProjectsFilter()));
      when(() => failing.getProjects(any())).thenAnswer((_) async => const Left(NetworkFailure()));
      final cubit = ProjectsCubit<SaleProject>(failing.getProjects);
      await cubit.load();
      expect(cubit.state.status, LoadStatus.failure);
      expect(cubit.state.errorMessage, isNotNull);
      await cubit.close();
    });
  });

  group('ProjectsFilterCubit (SP02)', () {
    ProjectsFilterCubit build() =>
        ProjectsFilterCubit(repository.countProjects, initial: const ProjectsFilter(), defaultCountry: Country.saudi);

    test('«الكل» clears the categories and others toggle', () {
      final cubit = build()
        ..toggleCategory(ProjectCategory.restaurant)
        ..toggleCategory(ProjectCategory.cafe);
      expect(cubit.state.filter.categories, {ProjectCategory.restaurant, ProjectCategory.cafe});
      cubit.toggleCategory(ProjectCategory.cafe);
      expect(cubit.state.filter.categories, {ProjectCategory.restaurant});
      cubit.toggleCategory(null);
      expect(cubit.state.filter.allCategories, isTrue);
      unawaited(cubit.close());
    });

    test('cars and distinctive plates replace each other, and removing cars removes its plates', () {
      final cubit = build()..toggleCategory(ProjectCategory.cars);
      expect(cubit.state.filter.categories, {ProjectCategory.cars});
      cubit.toggleCategory(ProjectCategory.distinctivePlates);
      expect(cubit.state.filter.categories, {ProjectCategory.distinctivePlates});
      cubit.toggleCategory(ProjectCategory.cars);
      expect(cubit.state.filter.categories, {ProjectCategory.cars});
      cubit
        ..toggleCategory(ProjectCategory.distinctivePlates)
        ..toggleCategory(ProjectCategory.restaurant)
        ..toggleCategory(ProjectCategory.cars)
        ..toggleCategory(ProjectCategory.cars);
      expect(cubit.state.filter.categories, {ProjectCategory.restaurant});
      unawaited(cubit.close());
    });

    test('changing the country resets the city and moves the cap to its currency', () {
      final cubit = build()
        ..selectCountry(Country.saudi)
        ..selectCity('الرياض')
        ..togglePriceCap(enabled: true);
      expect(cubit.state.filter.maxPrice, const PriceCap(amount: 10000, country: Country.saudi));

      cubit.selectCountry(Country.kuwait);
      expect(cubit.state.filter.city, isNull);
      expect(cubit.state.filter.maxPrice, const PriceCap(amount: 1000, country: Country.kuwait));

      // نفس الدولة مرة تانية = كل الدول
      cubit.selectCountry(Country.kuwait);
      expect(cubit.state.filter.country, isNull);
      unawaited(cubit.close());
    });

    test('counts the results of the draft filter', () async {
      final cubit = build()..setVerifiedOnly(value: true);
      await cubit.refreshCount();
      expect(cubit.state.count, 38);
      expect(cubit.state.counting, isFalse);

      cubit.clear();
      expect(cubit.state.filter, const ProjectsFilter());
      await cubit.close();
    });
  });

  group('ProjectDetailsCubit (D01–D31)', () {
    test('loads the details and toggles the favorite', () async {
      final cubit = ProjectDetailsCubit(repository, id: 'p-5732');
      await cubit.load();
      expect(cubit.state.details?.title, 'مطعم مشويات جاهز للبيع');
      expect(cubit.state.favorite, isFalse);

      expect(await cubit.toggleFavorite(), isTrue);
      expect(cubit.state.favorite, isTrue);
      await cubit.close();
    });

    test('rolls the heart back when saving the favorite fails', () async {
      final failing = _MockProjectsRepository();
      when(
        () => failing.setFavorite(any(), favorite: any(named: 'favorite')),
      ).thenAnswer((_) async => const Left(NetworkFailure()));
      final cubit = ProjectDetailsCubit(failing, id: 'p-5732');
      expect(await cubit.toggleFavorite(), isFalse);
      expect(cubit.state.favorite, isFalse);
      await cubit.close();
    });
  });
}
