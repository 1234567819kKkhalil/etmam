import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/financing/data/datasources/financing_fake_data_source.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:etmam/features/financing/domain/entities/financiers_query.dart';
import 'package:etmam/features/financing/domain/repositories/financing_repository.dart';
import 'package:etmam/features/financing/presentation/cubit/financing_cubit.dart';
import 'package:etmam/features/financing/presentation/cubit/financing_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockFinancingRepository extends Mock implements FinancingRepository;

Financier _financier(String id, FinancierSegment segment) => Financier(
  id: id,
  userId: 'u-$id',
  segment: segment,
  name: 'ممول $id',
  title: 'مندوب',
  adText: 'نص',
  financingTypes: const ['تمويل رواتب'],
  phone: '+966551234567',
  country: Country.saudi,
  cities: const ['الرياض'],
  postedAt: DateTime(2026, 11, 4),
);

void main() {
  late _MockFinancingRepository repository;

  setUpAll(() => registerFallbackValue(const FinanciersQuery(segment: FinancierSegment.individuals, country: Country.saudi)));

  setUp(() {
    repository = _MockFinancingRepository();
    when(() => repository.getFinanciers(any())).thenAnswer((invocation) async {
      final query = invocation.positionalArguments.first as FinanciersQuery;
      return Right<Failure, Paginated<Financier>>(
        Paginated(
          items: [_financier('${query.segment.name}-${query.page}', query.segment)],
          page: query.page,
          hasMore: query.page < 2,
          total: 2,
        ),
      );
    });
  });

  FinancingCubit build() => FinancingCubit(repository, initialCountry: Country.saudi);

  group('FinancingCubit', () {
    blocTest<FinancingCubit, FinancingState>(
      'loads both tabs so switching between them is instant',
      build: build,
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        expect(cubit.state.individuals.status, LoadStatus.ready);
        expect(cubit.state.companies.status, LoadStatus.ready);
        expect(cubit.state.individuals.count, 2);
        expect(cubit.state.companies.items.single.segment, FinancierSegment.companies);
      },
    );

    blocTest<FinancingCubit, FinancingState>(
      'loads the next page of the current tab',
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.loadMore();
      },
      verify: (cubit) {
        expect(cubit.state.individuals.items.map((f) => f.id), ['individuals-1', 'individuals-2']);
        expect(cubit.state.individuals.hasMore, isFalse);
        expect(cubit.state.companies.items, hasLength(1));
      },
    );

    blocTest<FinancingCubit, FinancingState>(
      'the filter sends the country and city to the server',
      build: build,
      act: (cubit) => cubit.applyFilter(country: Country.kuwait, city: 'حولي'),
      verify: (cubit) {
        expect(cubit.state.country, Country.kuwait);
        expect(cubit.state.city, 'حولي');
        final query = verify(() => repository.getFinanciers(captureAny())).captured.last as FinanciersQuery;
        expect(query.country, Country.kuwait);
        expect(query.city, 'حولي');
      },
    );

    blocTest<FinancingCubit, FinancingState>(
      'reset clears the search and the city',
      build: build,
      seed: () => const FinancingState(country: Country.kuwait, city: 'حولي', search: 'بنك'),
      act: (cubit) => cubit.reset(Country.saudi),
      verify: (cubit) {
        expect(cubit.state.search, isEmpty);
        expect(cubit.state.city, isNull);
        expect(cubit.state.country, Country.saudi);
      },
    );
  });

  group('FinancingFakeDataSource', () {
    final source = FinancingFakeDataSource();

    test('has the Figma financiers on each tab', () async {
      final individuals = await source.getFinanciers(
        const FinanciersQuery(segment: FinancierSegment.individuals, country: Country.saudi),
      );
      expect(individuals.items.first.name, 'عبد العزيز الشهري');

      final companies = await source.getFinanciers(
        const FinanciersQuery(segment: FinancierSegment.companies, country: Country.saudi),
      );
      expect(companies.items.first.name, 'شركة تمويل الخليج');
    });

    test('filters by city and search term', () async {
      final jeddah = await source.getFinanciers(
        const FinanciersQuery(segment: FinancierSegment.individuals, country: Country.saudi, city: 'جدة'),
      );
      expect(jeddah.items.map((f) => f.name), ['سارة القحطاني']);

      final cars = await source.getFinanciers(
        const FinanciersQuery(segment: FinancierSegment.individuals, country: Country.saudi, search: 'سيارات'),
      );
      expect(cars.items.every((f) => f.financingTypes.contains('تمويل سيارات')), isTrue);
    });
  });
}
