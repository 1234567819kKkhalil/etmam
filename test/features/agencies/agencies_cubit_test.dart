import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/agencies/data/datasources/agencies_fake_data_source.dart';
import 'package:etmam/features/agencies/data/repositories/agencies_repository_impl.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';
import 'package:etmam/features/agencies/domain/entities/trade_query.dart';
import 'package:etmam/features/agencies/domain/entities/trade_segment.dart';
import 'package:etmam/features/agencies/domain/entities/wholesale_product.dart';
import 'package:etmam/features/agencies/domain/repositories/agencies_repository.dart';
import 'package:etmam/features/agencies/presentation/cubit/agencies_cubit.dart';
import 'package:etmam/features/agencies/presentation/cubit/agencies_state.dart';
import 'package:etmam/features/agencies/presentation/cubit/trade_details_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockAgenciesRepository extends Mock implements AgenciesRepository;

void main() {
  AgenciesCubit build() => AgenciesCubit(AgenciesRepositoryImpl(AgenciesFakeDataSource()));

  group('AgenciesCubit', () {
    blocTest<AgenciesCubit, AgenciesState>(
      'loads the three tabs together so switching is instant',
      build: build,
      act: (cubit) => cubit.load(),
      wait: const Duration(milliseconds: 700),
      verify: (cubit) {
        final state = cubit.state;
        expect(state.agencies.status, LoadStatus.ready);
        expect(state.distributors.status, LoadStatus.ready);
        expect(state.products.status, LoadStatus.ready);
        expect(state.agencies.count, AgenciesFakeDataSource.agencies.length);
        expect(state.distributors.count, AgenciesFakeDataSource.distributors.length);
        expect(state.products.count, AgenciesFakeDataSource.products.length);
      },
    );

    blocTest<AgenciesCubit, AgenciesState>(
      'filter applies to its own tab only',
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.applyFilter(TradeSegment.agencies, const TradeFilter(country: Country.kuwait));
      },
      wait: const Duration(milliseconds: 700),
      verify: (cubit) {
        final state = cubit.state;
        expect(state.filterOf(TradeSegment.agencies).isActive, isTrue);
        expect(state.agencies.items.every((agency) => agency.country == Country.kuwait), isTrue);
        expect(state.agencies.items, isNotEmpty);
        expect(state.filterOf(TradeSegment.products).isActive, isFalse);
        expect(state.products.count, AgenciesFakeDataSource.products.length);
      },
    );

    blocTest<AgenciesCubit, AgenciesState>(
      'distribution type narrows the distributors',
      build: build,
      act: (cubit) =>
          cubit.applyFilter(TradeSegment.distributors, const TradeFilter(distributionType: DistributionType.wholesale)),
      wait: const Duration(milliseconds: 700),
      verify: (cubit) {
        final items = cubit.state.distributors.items;
        expect(items, isNotEmpty);
        expect(items.every((distributor) => distributor.type == DistributionType.wholesale), isTrue);
      },
    );

    blocTest<AgenciesCubit, AgenciesState>(
      'reset clears the search and the tab filter',
      build: build,
      act: (cubit) async {
        await cubit.applyFilter(TradeSegment.products, const TradeFilter(category: TradeCategory.electronics));
        await cubit.search('لا يوجد');
        await cubit.reset(TradeSegment.products);
      },
      wait: const Duration(milliseconds: 700),
      verify: (cubit) {
        expect(cubit.state.search, isEmpty);
        expect(cubit.state.filterOf(TradeSegment.products).isActive, isFalse);
        expect(cubit.state.products.count, AgenciesFakeDataSource.products.length);
      },
    );

    blocTest<AgenciesCubit, AgenciesState>(
      'toggles the saved heart',
      build: build,
      act: (cubit) => cubit
        ..toggleSaved('ag1')
        ..toggleSaved('pr2')
        ..toggleSaved('ag1'),
      verify: (cubit) => expect(cubit.state.saved, {'pr2'}),
    );

    blocTest<AgenciesCubit, AgenciesState>(
      'keeps a failure message when the server fails',
      build: () {
        final repository = _MockAgenciesRepository();
        registerFallbackValue(const TradeQuery());
        when(() => repository.getAgencies(any()))
            .thenAnswer((_) async => const Left<Failure, Paginated<Agency>>(ServerFailure('نفد الوقت')));
        when(() => repository.getDistributors(any())).thenAnswer(
          (_) async => const Right<Failure, Paginated<Distributor>>(Paginated(items: [], page: 1, hasMore: false)),
        );
        when(() => repository.getProducts(any())).thenAnswer(
          (_) async => const Right<Failure, Paginated<WholesaleProduct>>(Paginated(items: [], page: 1, hasMore: false)),
        );
        return AgenciesCubit(repository);
      },
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        expect(cubit.state.agencies.status, LoadStatus.failure);
        expect(cubit.state.agencies.errorMessage, 'نفد الوقت');
        expect(cubit.state.distributors.status, LoadStatus.ready);
      },
    );
  });

  group('TradeDetailsCubit', () {
    final agency = AgenciesFakeDataSource.agencies.first;

    test('opens instantly with the card data, then refreshes', () async {
      final cubit = TradeDetailsCubit<Agency>(
        () => AgenciesRepositoryImpl(AgenciesFakeDataSource()).getAgency(agency.id),
        initial: agency,
      );
      expect(cubit.state.status, LoadStatus.ready);
      expect(cubit.state.item, agency);
      await cubit.load();
      expect(cubit.state.item, agency);
      cubit.toggleSaved();
      expect(cubit.state.saved, isTrue);
      await cubit.close();
    });

    test('shows the error when there is nothing to show', () async {
      final cubit = TradeDetailsCubit<Agency>(() async => const Left<Failure, Agency>(ServerFailure('مش موجود')));
      await cubit.load();
      expect(cubit.state.status, LoadStatus.failure);
      expect(cubit.state.errorMessage, 'مش موجود');
      await cubit.close();
    });
  });
}
