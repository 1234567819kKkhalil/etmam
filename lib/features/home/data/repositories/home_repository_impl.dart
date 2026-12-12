import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/home/data/datasources/home_remote_data_source.dart';
import 'package:etmam/features/home/domain/entities/home_feed.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/home/domain/entities/publish_story_params.dart';
import 'package:etmam/features/home/domain/repositories/home_repository.dart';
import 'package:fpdart/fpdart.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._remote);

  final HomeRemoteDataSource _remote;

  @override
  ResultFuture<HomeFeed> getFeed({required Country country, Country? nationality}) =>
      safeCall(() => _remote.getFeed(country: country, nationality: nationality));

  @override
  ResultFuture<Paginated<Listing>> getListings(ListingsQuery query) => safeCall(() => _remote.getListings(query));

  @override
  ResultFuture<List<Listing>> getMyListings() => safeCall(_remote.getMyListings);

  @override
  ResultFuture<Unit> publishStory(PublishStoryParams params) => safeCall(() async {
    await _remote.publishStory(params);
    return unit;
  });
}
