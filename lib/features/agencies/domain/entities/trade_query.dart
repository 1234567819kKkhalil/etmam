import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';

/// فلتر تبويب واحد (VD-F01 / VD-F02 / VD-F03): الدولة، المدينة، القسم، ونوع التوزيع للموزعين.
/// القسم تجاري بين الدول (سعودي ↔ كويتي)، فالافتراضي كل الدول.
class TradeFilter extends Equatable {
  const TradeFilter({this.country, this.city, this.category, this.distributionType});

  /// null = كل الدول.
  final Country? country;

  /// null = كل المدن.
  final String? city;

  /// null = «كل الأقسام».
  final TradeCategory? category;

  /// null = «الكل» (للموزعين بس).
  final DistributionType? distributionType;

  /// شغّال؟ (النقطة البرتقالية على زر الفلتر).
  bool get isActive => country != null || city != null || category != null || distributionType != null;

  @override
  List<Object?> get props => [country, city, category, distributionType];
}

/// طلب صفحة من الوكالات / الموزعين / المنتجات.
class TradeQuery extends Equatable {
  const TradeQuery({this.filter = const TradeFilter(), this.search = '', this.page = 1, this.perPage = 10});

  final TradeFilter filter;
  final String search;
  final int page;
  final int perPage;

  TradeQuery copyWith({int? page}) =>
      TradeQuery(filter: filter, search: search, page: page ?? this.page, perPage: perPage);

  @override
  List<Object?> get props => [filter, search, page, perPage];
}
