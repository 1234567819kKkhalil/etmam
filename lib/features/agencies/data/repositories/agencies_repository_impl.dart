import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/agencies/data/datasources/agencies_remote_data_source.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_query.dart';
import 'package:etmam/features/agencies/domain/entities/wholesale_product.dart';
import 'package:etmam/features/agencies/domain/repositories/agencies_repository.dart';

class AgenciesRepositoryImpl implements AgenciesRepository {
  AgenciesRepositoryImpl(this._remote);

  final AgenciesRemoteDataSource _remote;

  @override
  ResultFuture<Paginated<Agency>> getAgencies(TradeQuery query) => safeCall(() => _remote.getAgencies(query));

  @override
  ResultFuture<Agency> getAgency(String id) => safeCall(() => _remote.getAgency(id));

  @override
  ResultFuture<Paginated<Distributor>> getDistributors(TradeQuery query) =>
      safeCall(() => _remote.getDistributors(query));

  @override
  ResultFuture<Distributor> getDistributor(String id) => safeCall(() => _remote.getDistributor(id));

  @override
  ResultFuture<Paginated<WholesaleProduct>> getProducts(TradeQuery query) => safeCall(() => _remote.getProducts(query));

  @override
  ResultFuture<WholesaleProduct> getProduct(String id) => safeCall(() => _remote.getProduct(id));
}
