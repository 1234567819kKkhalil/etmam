import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/home/domain/entities/home_feed.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/home/domain/entities/publish_story_params.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class HomeRepository {
  /// القصص، البانرات، السوم اللي بينتهي قريباً، والإشعارات — بعملة [country].
  /// [country] دولة التصفّح (الأسعار والمزادات)، و[nationality] جنسية المستخدم المسجّل:
  /// البانرات الإعلانية بتنعرض حسبها (null للزائر ← حسب [country]).
  ResultFuture<HomeFeed> getFeed({required Country country, Country? nationality});

  ResultFuture<Paginated<Listing>> getListings(ListingsQuery query);

  /// إعلاناتي (لربط إعلان بالقصة).
  ResultFuture<List<Listing>> getMyListings();

  ResultFuture<Unit> publishStory(PublishStoryParams params);
}
