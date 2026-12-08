import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/profile/domain/entities/followed_seller.dart';
import 'package:etmam/features/profile/domain/entities/seller_listing.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';

/// تحويل ردّ السيرفر لـ entities بروفايل البائع. أسماء الحقول متفق عليها مع الباك اند (snake_case).
abstract final class SellerModels {
  static SellerProfile profile(Map<String, dynamic> json) {
    final stats = _map(json['stats']);
    final trust = _map(json['trust']);
    final rating = _map(json['rating']);
    final counts = _map(json['listing_counts']);
    final deal = json['rateable_deal'];
    return SellerProfile(
      id: json['id'].toString(),
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? json['id'].toString(),
      phone: json['phone'] as String? ?? '',
      avatarUrl: json['avatar'] as String?,
      verified: json['verified'] as bool? ?? false,
      country: Country.fromCode(json['country'] as String?),
      city: json['city'] as String? ?? '',
      memberSince: json['member_since'] as int? ?? DateTime.now().year,
      stats: SellerStats(
        activeListings: stats['active_listings'] as int? ?? 0,
        completedDeals: stats['completed_deals'] as int? ?? 0,
        handovers: stats['handovers'] as int? ?? 0,
      ),
      trust: SellerTrust(
        responseRate: trust['response_rate'] as int? ?? 0,
        responseMinutes: trust['response_minutes'] as int? ?? 0,
        identityVerified: trust['identity_verified'] as bool? ?? false,
      ),
      bio: json['bio'] as String? ?? '',
      rating: SellerRating(
        average: (rating['average'] as num?)?.toDouble() ?? 0,
        count: rating['count'] as int? ?? 0,
        breakdown: {
          for (final entry in _map(rating['breakdown']).entries)
            ?int.tryParse(entry.key): entry.value as int? ?? 0,
        },
      ),
      listingCounts: SellerListingCounts(
        byKind: {
          for (final entry in counts.entries)
            if (entry.key != 'sold') ListingKind.fromApi(entry.key): entry.value as int? ?? 0,
        },
        sold: counts['sold'] as int? ?? 0,
      ),
      reviews: _list(json['reviews'], review),
      rateableDeal: deal is Map<String, dynamic>
          ? RateableDeal(
              id: deal['id'].toString(),
              title: deal['title'] as String? ?? '',
              number: deal['number'] as int? ?? 0,
            )
          : null,
      isFollowing: json['is_following'] as bool? ?? false,
    );
  }

  /// FO01 · كرت بائع بقائمة «المتابَعين».
  static FollowedSeller followed(Map<String, dynamic> json) => FollowedSeller(
    id: json['id'].toString(),
    name: json['name'] as String? ?? '',
    avatarUrl: json['avatar'] as String?,
    verified: json['verified'] as bool? ?? false,
    rating: (json['rating'] as num?)?.toDouble() ?? 0,
    activeListings: json['active_listings'] as int? ?? 0,
    city: json['city'] as String? ?? '',
    newListings: json['new_listings'] as int? ?? 0,
    online: json['online'] as bool? ?? false,
    notificationsOn: json['notify'] as bool? ?? true,
    followedAt: DateTime.tryParse(json['followed_at'] as String? ?? '')?.toLocal() ?? DateTime.now(),
  );

  static SellerListing listing(Map<String, dynamic> json) => SellerListing(
    id: json['id'].toString(),
    number: json['number'] as int? ?? 0,
    title: json['title'] as String? ?? '',
    kind: ListingKind.fromApi(json['kind'] as String?),
    country: Country.fromCode(json['country'] as String?),
    categoryLabel: json['category_label'] as String? ?? '',
    imageUrl: json['image'] as String?,
    price: json['price'] as num?,
    rentPeriod: RentPeriod.fromApi(json['rent_period'] as String?),
    views: json['views'] as int? ?? 0,
  );

  static SellerReview review(Map<String, dynamic> json) => SellerReview(
    id: json['id'].toString(),
    authorName: json['author_name'] as String? ?? '',
    authorAvatarUrl: json['author_avatar'] as String?,
    stars: json['stars'] as int? ?? 0,
    comment: json['comment'] as String? ?? '',
    createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ?? DateTime.now(),
  );

  static Map<String, dynamic> _map(Object? value) => value is Map<String, dynamic> ? value : const {};

  static List<T> _list<T>(Object? value, T Function(Map<String, dynamic>) parse) =>
      value is List ? value.whereType<Map<String, dynamic>>().map(parse).toList() : const [];
}
