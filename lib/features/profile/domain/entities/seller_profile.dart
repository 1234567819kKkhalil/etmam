import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';

/// SP01 · بروفايل البائع: الهوية، الأرقام، شارات الثقة، النبذة، وملخص التقييمات.
class SellerProfile extends Equatable {
  const SellerProfile({
    required this.id,
    required this.name,
    required this.slug,
    required this.phone,
    required this.country,
    required this.city,
    required this.memberSince,
    required this.stats,
    required this.trust,
    required this.rating,
    required this.listingCounts,
    this.avatarUrl,
    this.verified = false,
    this.bio = '',
    this.reviews = const [],
    this.rateableDeal,
    this.isFollowing = false,
  });

  final String id;
  final String name;

  /// اسم الرابط («etmam.app/seller/abufaisal»).
  final String slug;
  final String phone;
  final String? avatarUrl;

  /// الصح البنفسجي على الصورة.
  final bool verified;
  final Country country;
  final String city;

  /// «عضو منذ 2023».
  final int memberSince;
  final SellerStats stats;
  final SellerTrust trust;
  final String bio;
  final SellerRating rating;

  /// عدد الإعلانات لكل نوع (شيبس «الكل (14)»، «بيع وتقبيل (9)»...).
  final SellerListingCounts listingCounts;

  /// آخر تقييمين (الباقي بـ«عرض الكل»).
  final List<SellerReview> reviews;

  /// الصفقة اللي بيقدر المستخدم يقيّم البائع عليها («عن صفقة: مطعم مشويات... · #5732»).
  final RateableDeal? rateableDeal;
  final bool isFollowing;

  SellerProfile copyWith({bool? isFollowing, SellerRating? rating, List<SellerReview>? reviews}) {
    return SellerProfile(
      id: id,
      name: name,
      slug: slug,
      phone: phone,
      avatarUrl: avatarUrl,
      verified: verified,
      country: country,
      city: city,
      memberSince: memberSince,
      stats: stats,
      trust: trust,
      bio: bio,
      rating: rating ?? this.rating,
      listingCounts: listingCounts,
      reviews: reviews ?? this.reviews,
      rateableDeal: rateableDeal,
      isFollowing: isFollowing ?? this.isFollowing,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    slug,
    phone,
    avatarUrl,
    verified,
    country,
    city,
    memberSince,
    stats,
    trust,
    bio,
    rating,
    listingCounts,
    reviews,
    rateableDeal,
    isFollowing,
  ];
}

/// كرت الأرقام: إعلان نشط · صفقة تمت · تقبيل.
class SellerStats extends Equatable {
  const SellerStats({required this.activeListings, required this.completedDeals, required this.handovers});

  final int activeListings;
  final int completedDeals;

  /// عدد المشاريع اللي تقبّلت عن طريقه.
  final int handovers;

  @override
  List<Object?> get props => [activeListings, completedDeals, handovers];
}

/// شارات الثقة: معدل الرد، سرعة الرد، وتوثيق الهوية.
class SellerTrust extends Equatable {
  const SellerTrust({required this.responseRate, required this.responseMinutes, required this.identityVerified});

  /// نسبة مئوية (96).
  final int responseRate;

  /// متوسط وقت الرد بالدقايق («خلال ساعة»).
  final int responseMinutes;
  final bool identityVerified;

  @override
  List<Object?> get props => [responseRate, responseMinutes, identityVerified];
}

/// ملخص التقييم: المعدل، العدد، وعدد كل نجمة (للأشرطة).
class SellerRating extends Equatable {
  const SellerRating({required this.average, required this.count, this.breakdown = const {}});

  final double average;
  final int count;

  /// {5: 27, 4: 3, ...}
  final Map<int, int> breakdown;

  /// نسبة شريط النجمة [stars] من 0 لـ 1.
  double share(int stars) => count == 0 ? 0 : ((breakdown[stars] ?? 0) / count).clamp(0.0, 1.0);

  @override
  List<Object?> get props => [average, count, breakdown];
}

class SellerReview extends Equatable {
  const SellerReview({
    required this.id,
    required this.authorName,
    required this.stars,
    required this.comment,
    required this.createdAt,
    this.authorAvatarUrl,
  });

  final String id;
  final String authorName;
  final String? authorAvatarUrl;
  final int stars;
  final String comment;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, authorName, authorAvatarUrl, stars, comment, createdAt];
}

/// عدد إعلانات البائع لكل نوع.
class SellerListingCounts extends Equatable {
  const SellerListingCounts({this.byKind = const {}, this.sold = 0});

  /// النشطة حسب النوع (بيع، سوم، خاص، إيجار).
  final Map<ListingKind, int> byKind;

  /// اللي انباعت (تاب «تم البيع (7)»).
  final int sold;

  int get all => byKind.values.fold(0, (sum, count) => sum + count);

  int of(ListingKind kind) => byKind[kind] ?? 0;

  @override
  List<Object?> get props => [byKind, sold];
}

class RateableDeal extends Equatable {
  const RateableDeal({required this.id, required this.title, required this.number});

  final String id;
  final String title;
  final int number;

  @override
  List<Object?> get props => [id, title, number];
}
