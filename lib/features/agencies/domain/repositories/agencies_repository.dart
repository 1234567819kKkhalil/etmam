import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_query.dart';
import 'package:etmam/features/agencies/domain/entities/wholesale_product.dart';

abstract interface class AgenciesRepository {
  ResultFuture<Paginated<Agency>> getAgencies(TradeQuery query);

  ResultFuture<Agency> getAgency(String id);

  ResultFuture<Paginated<Distributor>> getDistributors(TradeQuery query);

  ResultFuture<Distributor> getDistributor(String id);

  ResultFuture<Paginated<WholesaleProduct>> getProducts(TradeQuery query);

  ResultFuture<WholesaleProduct> getProduct(String id);
}
