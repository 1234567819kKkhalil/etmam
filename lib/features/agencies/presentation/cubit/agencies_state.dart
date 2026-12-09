import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_query.dart';
import 'package:etmam/features/agencies/domain/entities/trade_segment.dart';
import 'package:etmam/features/agencies/domain/entities/wholesale_product.dart';

/// قائمة تبويب واحد مع الصفحات (الوكالات، الموزعين، المنتجات، والمصانع السعودية).
final class TradeList<T> extends Equatable {
  const TradeList({
    this.status = LoadStatus.loading,
    this.items = const [],
    this.page = 0,
    this.hasMore = false,
    this.total,
    this.loadingMore = false,
    this.errorMessage,
  });

  final LoadStatus status;
  final List<T> items;
  final int page;
  final bool hasMore;
  final int? total;
  final bool loadingMore;
  final String? errorMessage;

  /// «24 وكالة متاحة»: من السيرفر، أو عدد اللي وصل.
  int get count => total ?? items.length;

  bool get isInitialLoading => status == LoadStatus.loading && items.isEmpty;

  TradeList<T> copyWith({
    LoadStatus? status,
    List<T>? items,
    int? page,
    bool? hasMore,
    int? total,
    bool? loadingMore,
    String? errorMessage,
  }) {
    return TradeList<T>(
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

final class AgenciesState extends Equatable {
  const AgenciesState({
    this.segment = TradeSegment.agencies,
    this.search = '',
    this.filters = const {},
    this.saved = const {},
    this.agencies = const TradeList(),
    this.distributors = const TradeList(),
    this.products = const TradeList(),
  });

  final TradeSegment segment;

  /// البحث مشترك بين التبويبات (حقل واحد فوق).
  final String search;

  /// فلتر كل تبويب لحاله (VD-F01 / VD-F02 / VD-F03).
  final Map<TradeSegment, TradeFilter> filters;

  /// الإعلانات المحفوظة (القلب على الكرت).
  final Set<String> saved;

  final TradeList<Agency> agencies;
  final TradeList<Distributor> distributors;
  final TradeList<WholesaleProduct> products;

  TradeFilter filterOf(TradeSegment segment) => filters[segment] ?? const TradeFilter();

  TradeFilter get filter => filterOf(segment);

  /// الحالة العامة لتبويب (بدون نوع العناصر).
  TradeList<Object> listOf(TradeSegment segment) => switch (segment) {
    TradeSegment.agencies => agencies,
    TradeSegment.distributors => distributors,
    TradeSegment.products => products,
  };

  AgenciesState copyWith({
    TradeSegment? segment,
    String? search,
    Map<TradeSegment, TradeFilter>? filters,
    Set<String>? saved,
    TradeList<Agency>? agencies,
    TradeList<Distributor>? distributors,
    TradeList<WholesaleProduct>? products,
  }) {
    return AgenciesState(
      segment: segment ?? this.segment,
      search: search ?? this.search,
      filters: filters ?? this.filters,
      saved: saved ?? this.saved,
      agencies: agencies ?? this.agencies,
      distributors: distributors ?? this.distributors,
      products: products ?? this.products,
    );
  }

  @override
  List<Object?> get props => [segment, search, filters, saved, agencies, distributors, products];
}
