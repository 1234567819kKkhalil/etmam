import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/industries/data/datasources/industries_fake_data_source.dart';
import 'package:etmam/features/industries/data/repositories/industries_repository_impl.dart';
import 'package:etmam/features/industries/domain/entities/factories_query.dart';
import 'package:etmam/features/industries/domain/entities/industry.dart';
import 'package:etmam/features/industries/presentation/cubit/factories_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  FactoriesCubit build() => FactoriesCubit(IndustriesRepositoryImpl(IndustriesFakeDataSource()));

  group('FactoriesCubit', () {
    blocTest<FactoriesCubit, FactoriesState>(
      'loads the Saudi factories',
      build: build,
      act: (cubit) => cubit.load(),
      wait: const Duration(milliseconds: 700),
      verify: (cubit) {
        expect(cubit.state.factories.status, LoadStatus.ready);
        expect(cubit.state.factories.count, IndustriesFakeDataSource.factories.length);
      },
    );

    blocTest<FactoriesCubit, FactoriesState>(
      'filters by industry and city',
      build: build,
      act: (cubit) => cubit.applyFilter(const FactoriesFilter(city: 'بريدة', industry: Industry.dates)),
      wait: const Duration(milliseconds: 700),
      verify: (cubit) {
        final items = cubit.state.factories.items;
        expect(cubit.state.filter.isActive, isTrue);
        expect(items.map((factory) => factory.id), ['sf2']);
      },
    );

    blocTest<FactoriesCubit, FactoriesState>(
      'search then reset brings everything back',
      build: build,
      act: (cubit) async {
        await cubit.search('ألبان');
        expect(cubit.state.factories.items.map((factory) => factory.id), ['sf4']);
        await cubit.reset();
      },
      wait: const Duration(milliseconds: 700),
      verify: (cubit) {
        expect(cubit.state.search, isEmpty);
        expect(cubit.state.factories.count, IndustriesFakeDataSource.factories.length);
      },
    );

    blocTest<FactoriesCubit, FactoriesState>(
      'toggles the saved heart',
      build: build,
      act: (cubit) => cubit.toggleSaved('sf1'),
      verify: (cubit) => expect(cubit.state.saved, {'sf1'}),
    );
  });
}
