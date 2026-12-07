import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';

/// قائمة تبويب واحد (الأفراد أو الشركات) مع الصفحات.
final class FinancierList extends Equatable {
  const FinancierList({
    this.status = LoadStatus.loading,
    this.items = const [],
    this.page = 0,
    this.hasMore = false,
    this.total,
    this.loadingMore = false,
    this.errorMessage,
  });

  final LoadStatus status;
  final List<Financier> items;
  final int page;
  final bool hasMore;
  final int? total;
  final bool loadingMore;
  final String? errorMessage;

  /// «24 ممول متاح»: من السيرفر، أو عدد اللي وصل.
  int get count => total ?? items.length;

  FinancierList copyWith({
    LoadStatus? status,
    List<Financier>? items,
    int? page,
    bool? hasMore,
    int? total,
    bool? loadingMore,
    String? errorMessage,
  }) {
    return FinancierList(
      status: status ?? this.status,
      items: items ?? this.items,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      total: total ?? this.total,
      loadingMore: loadingMore ?? this.loadingMore,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, items, page, hasMore, total, loadingMore, errorMessage];
}

final class FinancingState extends Equatable {
  const FinancingState({
    required this.country,
    this.segment = FinancierSegment.individuals,
    this.city,
    this.search = '',
    this.individuals = const FinancierList(),
    this.companies = const FinancierList(),
  });

  final FinancierSegment segment;

  /// فلتر «فلترة المعلنين».
  final Country country;
  final String? city;
  final String search;

  final FinancierList individuals;
  final FinancierList companies;

  FinancierList listOf(FinancierSegment segment) => switch (segment) {
    FinancierSegment.individuals => individuals,
    FinancierSegment.companies => companies,
  };

  FinancierList get current => listOf(segment);

  FinancingState copyWith({
    FinancierSegment? segment,
    Country? country,
    String? Function()? city,
    String? search,
    FinancierList? individuals,
    FinancierList? companies,
  }) {
    return FinancingState(
      segment: segment ?? this.segment,
      country: country ?? this.country,
      city: city != null ? city() : this.city,
      search: search ?? this.search,
      individuals: individuals ?? this.individuals,
      companies: companies ?? this.companies,
    );
  }

  FinancingState withList(FinancierSegment segment, FinancierList list) => switch (segment) {
    FinancierSegment.individuals => copyWith(individuals: list),
    FinancierSegment.companies => copyWith(companies: list),
  };

  @override
  List<Object?> get props => [segment, country, city, search, individuals, companies];
}
