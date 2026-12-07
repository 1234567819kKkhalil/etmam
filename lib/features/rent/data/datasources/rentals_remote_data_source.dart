import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/rent/data/models/rental_models.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';

abstract interface class RentalsRemoteDataSource {
  Future<Paginated<RentListing>> getRentals(RentalsQuery query);

  Future<int> countRentals(RentalsFilter filter);

  Future<RentalDetails> getRental(String id);

  Future<void> setFavorite(String id, {required bool favorite});

  Future<void> reportRental(String id, {required String reason});
}

class RentalsRemoteDataSourceImpl implements RentalsRemoteDataSource {
  RentalsRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<Paginated<RentListing>> getRentals(RentalsQuery query) async {
    final filter = query.filter;
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.rentals,
      queryParameters: {
        'country': ?filter.country?.code,
        if (filter.categories.isNotEmpty) 'categories': filter.categories.map((c) => c.apiValue).join(','),
        if (filter.durations.isNotEmpty) 'durations': filter.durations.map((d) => d.apiValue).join(','),
        'city': ?filter.city,
        'max_price': ?filter.maxPrice?.amount,
        'currency': ?filter.maxPrice?.country.currencyCode,
        if (filter.verifiedOnly) 'verified': 1,
        'sort': query.sort.apiValue,
        'page': query.page,
        'per_page': query.perPage,
        if (query.search.trim().isNotEmpty) 'q': query.search.trim(),
      },
    );
    return Paginated.fromJson(response.data ?? const {}, RentalModels.listingFromJson);
  }

  @override
  Future<int> countRentals(RentalsFilter filter) async {
    final page = await getRentals(RentalsQuery(filter: filter, perPage: 1));
    return page.total ?? page.items.length;
  }

  @override
  Future<RentalDetails> getRental(String id) async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.rental(id));
    final data = response.data ?? const <String, dynamic>{};
    return RentalModels.detailsFromJson(data['data'] as Map<String, dynamic>? ?? data);
  }

  @override
  Future<void> setFavorite(String id, {required bool favorite}) async {
    final path = ApiEndpoints.rentalFavorite(id);
    await (favorite ? _dio.post<void>(path) : _dio.delete<void>(path));
  }

  @override
  Future<void> reportRental(String id, {required String reason}) async {
    await _dio.post<void>(ApiEndpoints.rentalReport(id), data: {'reason': reason});
  }
}
