import 'package:dio/dio.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/home/data/models/home_models.dart';
import 'package:etmam/features/home/domain/entities/home_feed.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/home/domain/entities/publish_story_params.dart';

abstract interface class HomeRemoteDataSource {
  /// البانرات بترجع حسب [nationality] (جنسية المستخدم)، وإلا حسب [country].
  Future<HomeFeed> getFeed({required Country country, Country? nationality});

  Future<Paginated<Listing>> getListings(ListingsQuery query);

  Future<List<Listing>> getMyListings();

  Future<void> publishStory(PublishStoryParams params);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  HomeRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<HomeFeed> getFeed({required Country country, Country? nationality}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.home,
      queryParameters: {'country': country.code, 'nationality': ?nationality?.code},
    );
    return HomeModels.feed(response.data ?? const {});
  }

  @override
  Future<Paginated<Listing>> getListings(ListingsQuery query) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.listings,
      queryParameters: {
        'country': query.country.code,
        'page': query.page,
        'per_page': query.perPage,
        if (query.kind != null) 'kind': query.kind!.apiValue,
        if (query.maxPrice != null) ...{
          'max_price': query.maxPrice!.amount,
          'currency': query.maxPrice!.country.currencyCode,
        },
      },
    );
    return Paginated.fromJson(response.data ?? const {}, HomeModels.listing);
  }

  @override
  Future<List<Listing>> getMyListings() async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.myListings);
    return Paginated.fromJson(response.data ?? const {}, HomeModels.listing).items;
  }

  @override
  Future<void> publishStory(PublishStoryParams params) async {
    final form = FormData.fromMap(
      {
        'images': [for (final path in params.imagePaths) await MultipartFile.fromFile(path)],
        if (params.caption != null && params.caption!.isNotEmpty) 'caption': params.caption,
        if (params.sticker != null) 'sticker': params.sticker,
        if (params.linkedListingId != null) 'listing_id': params.linkedListingId,
      },
      ListFormat.multiCompatible,
    );
    await _dio.post<void>(ApiEndpoints.stories, data: form);
  }
}
