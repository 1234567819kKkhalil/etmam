import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';
import 'package:etmam/features/agencies/domain/entities/wholesale_product.dart';
import 'package:etmam/features/projects/data/models/project_models.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';

/// تحويل ردود السيرفر (snake_case) لكيانات الوكالات والتوزيع.
abstract final class TradeModels {
  static Agency agency(Map<String, dynamic> json) => Agency(
    id: json['id'].toString(),
    name: json['name'] as String? ?? '',
    owner: json['owner'] as String? ?? '',
    category: TradeCategory.fromApi(json['category'] as String?),
    type: AgencyType.fromApi(json['type'] as String?),
    country: Country.fromCode(json['country'] as String?),
    city: json['city'] as String? ?? '',
    coverage: json['coverage'] as String? ?? '',
    description: json['description'] as String? ?? '',
    seller: seller(json),
    images: images(json),
    postedAt: date(json['posted_at']),
    capitalFrom: json['capital_from'] as num?,
  );

  static Distributor distributor(Map<String, dynamic> json) => Distributor(
    id: json['id'].toString(),
    name: json['name'] as String? ?? '',
    company: json['company'] as String? ?? '',
    category: TradeCategory.fromApi(json['category'] as String?),
    type: DistributionType.fromApi(json['type'] as String?),
    country: Country.fromCode(json['country'] as String?),
    city: json['city'] as String? ?? '',
    coverage: json['coverage'] as String? ?? '',
    fleet: json['fleet'] as int? ?? 0,
    salesPoints: json['sales_points'] as int? ?? 0,
    foundedYear: json['founded_year'] as int? ?? DateTime.now().year,
    description: json['description'] as String? ?? '',
    seller: seller(json),
    images: images(json),
    postedAt: date(json['posted_at']),
    verified: json['verified'] as bool? ?? false,
    approved: json['approved'] as bool? ?? false,
  );

  static WholesaleProduct product(Map<String, dynamic> json) => WholesaleProduct(
    id: json['id'].toString(),
    name: json['name'] as String? ?? '',
    supplier: json['supplier'] as String? ?? '',
    category: TradeCategory.fromApi(json['category'] as String?),
    country: Country.fromCode(json['country'] as String?),
    city: json['city'] as String? ?? '',
    price: json['price'] as num? ?? 0,
    unit: json['unit'] as String? ?? '',
    minOrder: json['min_order'] as int? ?? 1,
    description: json['description'] as String? ?? '',
    seller: seller(json),
    images: images(json),
    postedAt: date(json['posted_at']),
    packContent: json['pack_content'] as String?,
    delivery: json['delivery'] as String?,
    preparation: json['preparation'] as String?,
  );

  /// التفاصيل بتيجي أحياناً جوا `data`.
  static Map<String, dynamic> unwrap(Map<String, dynamic>? body) {
    final data = body ?? const <String, dynamic>{};
    return data['data'] as Map<String, dynamic>? ?? data;
  }

  static List<String> images(Map<String, dynamic> json) =>
      (json['images'] as List<dynamic>? ?? const []).cast<String>();

  static DateTime date(Object? value) => DateTime.tryParse(value as String? ?? '')?.toLocal() ?? DateTime.now();

  static ProjectSeller seller(Map<String, dynamic> json) =>
      ProjectDetailsModel.seller(json['seller'] as Map<String, dynamic>? ?? const <String, dynamic>{});
}
