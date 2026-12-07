import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/financing/data/datasources/financing_remote_data_source.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:etmam/features/financing/domain/entities/financiers_query.dart';
import 'package:etmam/features/financing/domain/repositories/financing_repository.dart';

class FinancingRepositoryImpl implements FinancingRepository {
  FinancingRepositoryImpl(this._remote);

  final FinancingRemoteDataSource _remote;

  @override
  ResultFuture<Paginated<Financier>> getFinanciers(FinanciersQuery query) =>
      safeCall(() => _remote.getFinanciers(query));

  @override
  ResultFuture<Financier> getFinancier(String id) => safeCall(() => _remote.getFinancier(id));
}
