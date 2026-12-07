import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';

abstract interface class RentalsRepository {
  ResultFuture<Paginated<RentListing>> getRentals(RentalsQuery query);

  /// «عرض 412 إعلان» بشاشة الفلتر.
  ResultFuture<int> countRentals(RentalsFilter filter);

  ResultFuture<RentalDetails> getRental(String id);

  ResultFuture<void> setFavorite(String id, {required bool favorite});

  ResultFuture<void> reportRental(String id, {required String reason});
}
