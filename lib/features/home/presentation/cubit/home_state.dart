import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/home_feed.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';

export 'package:etmam/core/bloc/load_status.dart';

final class HomeState extends Equatable {
  const HomeState({
    required this.country,
    this.feedStatus = LoadStatus.loading,
    this.feed,
    this.listingsStatus = LoadStatus.loading,
    this.listings = const [],
    this.hasMoreListings = false,
    this.kind,
    this.priceCap,
    this.errorMessage,
  });

  /// دولة المستخدم (العملة والأسعار بتمشي معها).
  final Country country;
  final LoadStatus feedStatus;
  final HomeFeed? feed;

  // «كل المشاريع»
  final LoadStatus listingsStatus;
  final List<Listing> listings;
  final bool hasMoreListings;

  /// null = «الكل».
  final ListingKind? kind;
  final PriceCap? priceCap;
  final String? errorMessage;

  ListingsQuery get query => ListingsQuery(country: country, kind: kind, maxPrice: priceCap);

  HomeState copyWith({
    Country? country,
    LoadStatus? feedStatus,
    HomeFeed? feed,
    LoadStatus? listingsStatus,
    List<Listing>? listings,
    bool? hasMoreListings,
    ListingKind? Function()? kind,
    PriceCap? Function()? priceCap,
    String? errorMessage,
  }) {
    return HomeState(
      country: country ?? this.country,
      feedStatus: feedStatus ?? this.feedStatus,
      feed: feed ?? this.feed,
      listingsStatus: listingsStatus ?? this.listingsStatus,
      listings: listings ?? this.listings,
      hasMoreListings: hasMoreListings ?? this.hasMoreListings,
      kind: kind != null ? kind() : this.kind,
      priceCap: priceCap != null ? priceCap() : this.priceCap,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    country,
    feedStatus,
    feed,
    listingsStatus,
    listings,
    hasMoreListings,
    kind,
    priceCap,
    errorMessage,
  ];
}
