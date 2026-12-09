import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/industries/data/datasources/industries_remote_data_source.dart';
import 'package:etmam/features/industries/domain/entities/factories_query.dart';
import 'package:etmam/features/industries/domain/entities/saudi_factory.dart';
import 'package:etmam/features/industries/domain/repositories/industries_repository.dart';

class IndustriesRepositoryImpl implements IndustriesRepository {
  IndustriesRepositoryImpl(this._remote);

  final IndustriesRemoteDataSource _remote;

  @override
  ResultFuture<Paginated<SaudiFactory>> getFactories(FactoriesQuery query) =>
      safeCall(() => _remote.getFactories(query));

  @override
  ResultFuture<SaudiFactory> getFactory(String id) => safeCall(() => _remote.getFactory(id));
}
