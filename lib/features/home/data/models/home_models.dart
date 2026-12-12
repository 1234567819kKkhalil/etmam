import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/auction_preview.dart';
import 'package:etmam/features/home/domain/entities/home_feed.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/domain/entities/promo.dart';
import 'package:etmam/features/home/domain/entities/story.dart';

/// تحويل ردّ السيرفر لـ entities. أسماء الحقول متفق عليها مع الباك اند (snake_case).
abstract final class HomeModels {
  static HomeFeed feed(Map<String, dynamic> json) => HomeFeed(
    userName: json['user_name'] as String?,
    accountType: json['account_type'] as String?,
    myStoryAvatarUrl: json['my_avatar'] as String?,
    hasUnreadNotifications: json['has_unread_notifications'] as bool? ?? false,
    unreadMessages: json['unread_messages'] as int? ?? 0,
    stories: _list(json['stories'], storyGroup),
    promos: _list(json['promos'], promo),
    auctions: _list(json['ending_soon'], auction),
    endingSoonCount: json['ending_soon_count'] as int? ?? 0,
    endingSoonAt: _date(json['ending_soon_at']),
  );

  static Listing listing(Map<String, dynamic> json) => Listing(
    id: json['id'].toString(),
    number: json['number'] as int? ?? 0,
    title: json['title'] as String? ?? '',
    kind: ListingKind.fromApi(json['kind'] as String?),
    country: Country.fromCode(json['country'] as String?),
    imageUrl: json['image'] as String?,
    price: json['price'] as num?,
    priceTo: json['price_to'] as num?,
    rentPeriod: RentPeriod.fromApi(json['rent_period'] as String?),
    isNew: json['is_new'] as bool? ?? false,
    views: json['views'] as int? ?? 0,
  );

  static AuctionPreview auction(Map<String, dynamic> json) => AuctionPreview(
    id: json['id'].toString(),
    title: json['title'] as String? ?? '',
    highestBid: json['highest_bid'] as num? ?? 0,
    country: Country.fromCode(json['country'] as String?),
    endsAt: _date(json['ends_at']) ?? DateTime.now(),
    imageUrl: json['image'] as String?,
  );

  static Promo promo(Map<String, dynamic> json) => Promo(
    id: json['id'].toString(),
    kind: PromoKind.fromApi(json['kind'] as String?),
    tag: json['tag'] as String? ?? '',
    headline: json['headline'] as String? ?? '',
    body: json['body'] as String? ?? '',
    cta: json['cta'] as String? ?? '',
    mediaUrl: json['media_url'] as String?,
    mediaType: PromoMediaType.fromApi(json['media_type'] as String?),
    posterUrl: json['poster_url'] as String?,
    country: json['country'] == null ? null : Country.fromCode(json['country'] as String?),
  );

  static StoryGroup storyGroup(Map<String, dynamic> json) => StoryGroup(
    id: json['id'].toString(),
    ownerName: json['owner_name'] as String? ?? '',
    avatarUrl: json['avatar'] as String?,
    seen: json['seen'] as bool? ?? false,
    items: _list(json['items'], storyItem),
  );

  static StoryItem storyItem(Map<String, dynamic> json) {
    final listing = json['listing'] as Map<String, dynamic>?;
    return StoryItem(
      id: json['id'].toString(),
      imageUrl: json['image'] as String? ?? '',
      createdAt: _date(json['created_at']) ?? DateTime.now(),
      city: json['city'] as String?,
      linkedListing: listing == null
          ? null
          : StoryListing(
              id: listing['id'].toString(),
              title: listing['title'] as String? ?? '',
              kind: ListingKind.fromApi(listing['kind'] as String?),
              country: Country.fromCode(listing['country'] as String?),
              price: listing['price'] as num?,
              imageUrl: listing['image'] as String?,
              city: listing['city'] as String?,
            ),
    );
  }

  static List<T> _list<T>(Object? raw, T Function(Map<String, dynamic>) parse) =>
      (raw as List<dynamic>? ?? const []).cast<Map<String, dynamic>>().map(parse).toList();

  static DateTime? _date(Object? raw) => raw is String ? DateTime.tryParse(raw)?.toLocal() : null;
}
