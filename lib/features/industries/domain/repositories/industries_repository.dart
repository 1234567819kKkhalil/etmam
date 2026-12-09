import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/industries/domain/entities/factories_query.dart';
import 'package:etmam/features/industries/domain/entities/saudi_factory.dart';

abstract interface class IndustriesRepository {
  ResultFuture<Paginated<SaudiFactory>> getFactories(FactoriesQuery query);

  ResultFuture<SaudiFactory> getFactory(String id);
}
