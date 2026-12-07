import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:etmam/features/financing/domain/entities/financiers_query.dart';

abstract interface class FinancingRepository {
  ResultFuture<Paginated<Financier>> getFinanciers(FinanciersQuery query);

  ResultFuture<Financier> getFinancier(String id);
}
