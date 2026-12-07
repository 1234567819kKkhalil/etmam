import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/rent/data/datasources/rentals_fake_data_source.dart';
import 'package:etmam/features/rent/data/repositories/rentals_repository_impl.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';
import 'package:etmam/features/rent/presentation/cubit/rental_details_cubit.dart';
import 'package:etmam/features/rent/presentation/cubit/rentals_cubit.dart';
import 'package:etmam/features/rent/presentation/cubit/rentals_filter_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late RentalsRepositoryImpl repository;

  setUp(() => repository = RentalsRepositoryImpl(RentalsFakeDataSource(latency: Duration.zero)));

  test('RL01 shows the Figma cards in order', () async {
    final cubit = RentalsCubit(repository);
    await cubit.load();
    expect(cubit.state.items.map((r) => r.title), [
      'شقة 3 غرف · الياسمين',
      'غرفة قرب الجامعة',
      'شاليه بمسبح · أبحر',
      'فيلا دوبلكس · الملقا',
      'محل تجاري · الفيصلية',
      'أرض تجارية · الحرمين',
      'شقة استوديو · العليا',
    ]);
    expect(cubit.state.items[2].duration, RentDuration.daily);
    await cubit.close();
  });

  test('filters by category and duration', () async {
    final cubit = RentalsCubit(repository);
    await cubit.applyFilter(const RentalsFilter(categories: {RentCategory.apartment}));
    expect(cubit.state.items.map((r) => r.id), ['r-7101', 'r-7140']);

    await cubit.applyFilter(const RentalsFilter(durations: {RentDuration.daily}));
    expect(cubit.state.items.map((r) => r.id), ['r-7129', 'r-7122']);

    await cubit.sortBy(ProjectSort.priceHigh);
    expect(cubit.state.items.first.id, 'r-7122');
    await cubit.close();
  });

  test('RD05 lets the user switch between the three durations', () async {
    final cubit = RentalDetailsCubit(repository, id: 'r-7129');
    await cubit.load();
    expect(cubit.state.details?.options, hasLength(3));
    expect(cubit.state.selectedOption, const RentOption(RentDuration.daily, 120));

    cubit.selectDuration(RentDuration.monthly);
    expect(cubit.state.selectedOption, const RentOption(RentDuration.monthly, 1300));
    await cubit.close();
  });

  test('the filter counts and clears', () async {
    final cubit = RentalsFilterCubit(repository, initial: const RentalsFilter(), defaultCountry: Country.saudi)
      ..toggleCategory(RentCategory.villa);
    await cubit.refreshCount();
    expect(cubit.state.count, 1);
    cubit.toggleCategory(null);
    expect(cubit.state.filter.categories, isEmpty);
    await cubit.close();
  });
}
