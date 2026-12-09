import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';

/// منتج جملة (VD03 والتفاصيل VD-PD01).
class WholesaleProduct extends Equatable {
  const WholesaleProduct({
    required this.id,
    required this.name,
    required this.supplier,
    required this.category,
    required this.country,
    required this.city,
    required this.price,
    required this.unit,
    required this.minOrder,
    required this.description,
    required this.seller,
    required this.images,
    required this.postedAt,
    this.packContent,
    this.delivery,
    this.preparation,
  });

  final String id;

  /// «مناديل ورقية ناعمة · كرتون 30 علبة».
  final String name;

  /// المورّد / المصنع («مصنع الوفاء للورقيات»).
  final String supplier;
  final TradeCategory category;
  final Country country;
  final String city;

  /// سعر الجملة للوحدة بعملة [country].
  final num price;

  /// «كرتون» / «علبة».
  final String unit;

  /// أقل كمية للطلب (بنفس [unit]).
  final int minOrder;
  final String description;
  final ProjectSeller seller;
  final List<String> images;
  final DateTime postedAt;

  /// «30 علبة · 200 منديل للعلبة».
  final String? packContent;

  /// «متوفر داخل الرياض والقصيم».
  final String? delivery;

  /// مدة التجهيز («من 2 إلى 3 أيام»).
  final String? preparation;

  String? get coverImage => images.isEmpty ? null : images.first;

  @override
  List<Object?> get props => [
    id,
    name,
    supplier,
    category,
    country,
    city,
    price,
    unit,
    minOrder,
    description,
    seller,
    images,
    postedAt,
    packContent,
    delivery,
    preparation,
  ];
}
