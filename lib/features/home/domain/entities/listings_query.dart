import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';

/// فلتر «كل المشاريع»: النوع + سقف السعر بعملة دولة معيّنة.
class ListingsQuery extends Equatable {
  const ListingsQuery({required this.country, this.kind, this.maxPrice, this.page = 1, this.perPage = 6});

  final Country country;

  /// null = الكل.
  final ListingKind? kind;
  final PriceCap? maxPrice;
  final int page;
  final int perPage;

  @override
  List<Object?> get props => [country, kind, maxPrice, page, perPage];
}

/// «أقل من 10 آلاف ر.س»: المبلغ بعملة [country].
class PriceCap extends Equatable {
  const PriceCap({required this.amount, required this.country});

  final num amount;
  final Country country;

  /// اقتراحات «سريع» بالنافذة: العملات الغالية (د.ك، د.ب، ر.ع) أرقامها أصغر.
  static List<num> quickPicksFor(Country country) =>
      country.decimals == 3 ? const [500, 1000, 2000, 5000, 10000] : const [5000, 10000, 20000, 50000, 100000];

  @override
  List<Object?> get props => [amount, country];
}
