import 'package:equatable/equatable.dart';

/// ترتيب «المتابَعين» (FO01): الأحدث، فيه جديد، الأعلى تقييماً.
enum FollowingSort {
  newest('newest'),
  hasNew('has_new'),
  topRated('top_rated');

  FollowingSort(this.apiValue);

  final String apiValue;
}

/// بائع بيتابعه المستخدم (FO01): الصورة (بحلقة إذا نزّل جديد)، التوثيق، التقييم، عدد الإعلانات والمدينة.
class FollowedSeller extends Equatable {
  const FollowedSeller({
    required this.id,
    required this.name,
    required this.followedAt,
    this.avatarUrl,
    this.verified = false,
    this.rating = 0,
    this.activeListings = 0,
    this.city = '',
    this.newListings = 0,
    this.online = false,
    this.notificationsOn = true,
  });

  final String id;
  final String name;
  final String? avatarUrl;
  final bool verified;
  final double rating;
  final int activeListings;
  final String city;

  /// «2 إعلان جديد» من آخر مرة فتح فيها بروفايله.
  final int newListings;
  final bool online;

  /// FO02 · «بدل الإلغاء: وقّف الإشعارات بس».
  final bool notificationsOn;
  final DateTime followedAt;

  bool get hasNew => newListings > 0;

  FollowedSeller copyWith({bool? notificationsOn}) => FollowedSeller(
    id: id,
    name: name,
    followedAt: followedAt,
    avatarUrl: avatarUrl,
    verified: verified,
    rating: rating,
    activeListings: activeListings,
    city: city,
    newListings: newListings,
    online: online,
    notificationsOn: notificationsOn ?? this.notificationsOn,
  );

  @override
  List<Object?> get props => [
    id,
    name,
    avatarUrl,
    verified,
    rating,
    activeListings,
    city,
    newListings,
    online,
    notificationsOn,
    followedAt,
  ];
}
