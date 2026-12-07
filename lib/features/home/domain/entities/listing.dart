import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';

/// كرت إعلان بـ«كل المشاريع» (مطعم، شقة، سيارة...).
class Listing extends Equatable {
  const Listing({
    required this.id,
    required this.number,
    required this.title,
    required this.kind,
    required this.country,
    this.imageUrl,
    this.price,
    this.priceTo,
    this.rentPeriod,
    this.isNew = false,
    this.views = 0,
  });

  final String id;

  /// رقم الإعلان (#5800) اللي بينبحث فيه.
  final int number;
  final String title;
  final ListingKind kind;
  final Country country;
  final String? imageUrl;

  /// السعر، أو آخر سوم إذا [kind] سوم. null = «السعر عند التواصل».
  final num? price;

  /// إذا موجود بيصير السعر نطاق («1.2 – 1.5 مليون»).
  final num? priceTo;
  final RentPeriod? rentPeriod;
  final bool isNew;
  final int views;

  @override
  List<Object?> get props => [id, number, title, kind, country, imageUrl, price, priceTo, rentPeriod, isNew, views];
}
