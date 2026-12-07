import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/rent/data/datasources/rentals_remote_data_source.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';
import 'package:etmam/features/rent/domain/repositories/rentals_repository.dart';

class RentalsRepositoryImpl implements RentalsRepository {
  RentalsRepositoryImpl(this._remote);

  final RentalsRemoteDataSource _remote;

  @override
  ResultFuture<Paginated<RentListing>> getRentals(RentalsQuery query) => safeCall(() => _remote.getRentals(query));

  @override
  ResultFuture<int> countRentals(RentalsFilter filter) => safeCall(() => _remote.countRentals(filter));

  @override
  ResultFuture<RentalDetails> getRental(String id) => safeCall(() => _remote.getRental(id));

  @override
  ResultFuture<void> setFavorite(String id, {required bool favorite}) =>
      safeCall(() => _remote.setFavorite(id, favorite: favorite));

  @override
  ResultFuture<void> reportRental(String id, {required String reason}) =>
      safeCall(() => _remote.reportRental(id, reason: reason));
}
