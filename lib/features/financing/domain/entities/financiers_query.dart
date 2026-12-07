import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';

/// البحث والفلترة («فلترة المعلنين»: الدولة والمدينة).
class FinanciersQuery extends Equatable {
  const FinanciersQuery({
    required this.segment,
    required this.country,
    this.city,
    this.search = '',
    this.page = 1,
    this.perPage = 10,
  });

  final FinancierSegment segment;
  final Country country;

  /// null = كل المدن.
  final String? city;
  final String search;
  final int page;
  final int perPage;

  FinanciersQuery copyWith({FinancierSegment? segment, int? page}) => FinanciersQuery(
    segment: segment ?? this.segment,
    country: country,
    city: city,
    search: search,
    page: page ?? this.page,
    perPage: perPage,
  );

  @override
  List<Object?> get props => [segment, country, city, search, page, perPage];
}
