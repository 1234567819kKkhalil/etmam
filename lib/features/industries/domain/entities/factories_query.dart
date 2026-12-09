import 'package:equatable/equatable.dart';
import 'package:etmam/features/industries/domain/entities/industry.dart';

/// SI-F01: بلد المنشأ ثابت (السعودية)، والفلتر بالمدينة ونوع الصناعة.
class FactoriesFilter extends Equatable {
  const FactoriesFilter({this.city, this.industry});

  /// null = «كل المدن».
  final String? city;

  /// null = «كل الصناعات».
  final Industry? industry;

  bool get isActive => city != null || industry != null;

  @override
  List<Object?> get props => [city, industry];
}

/// طلب صفحة من المصانع السعودية.
class FactoriesQuery extends Equatable {
  const FactoriesQuery({this.filter = const FactoriesFilter(), this.search = '', this.page = 1, this.perPage = 10});

  final FactoriesFilter filter;
  final String search;
  final int page;
  final int perPage;

  FactoriesQuery copyWith({int? page}) =>
      FactoriesQuery(filter: filter, search: search, page: page ?? this.page, perPage: perPage);

  @override
  List<Object?> get props => [filter, search, page, perPage];
}
