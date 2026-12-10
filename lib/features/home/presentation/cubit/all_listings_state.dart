import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';

export 'package:etmam/core/bloc/load_status.dart';

/// «عرض كل المشاريع»: كل الإعلانات بصفحات، بفلتر النوع وسقف السعر.
final class AllListingsState extends Equatable {
  const AllListingsState({
    required this.country,
    this.kind,
    this.priceCap,
    this.status = LoadStatus.loading,
    this.items = const [],
    this.page = 1,
    this.hasMore = false,
    this.loadingMore = false,
    this.errorMessage,
  });

  final Country country;

  /// null = «الكل».
  final ListingKind? kind;
  final PriceCap? priceCap;
  final LoadStatus status;
  final List<Listing> items;
  final int page;
  final bool hasMore;
  final bool loadingMore;
  final String? errorMessage;

  bool get isFirstLoad => status == LoadStatus.loading && items.isEmpty;

  AllListingsState copyWith({
    ListingKind? Function()? kind,
    PriceCap? Function()? priceCap,
    LoadStatus? status,
    List<Listing>? items,
    int? page,
    bool? hasMore,
    bool? loadingMore,
    String? errorMessage,
  }) {
    return AllListingsState(
      country: country,
      kind: kind != null ? kind() : this.kind,
      priceCap: priceCap != null ? priceCap() : this.priceCap,
      status: status ?? this.status,
      items: items ?? this.items,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      loadingMore: loadingMore ?? this.loadingMore,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [country, kind, priceCap, status, items, page, hasMore, loadingMore, errorMessage];
}
