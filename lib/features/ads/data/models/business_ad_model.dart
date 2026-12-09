import 'package:dio/dio.dart';
import 'package:etmam/features/ads/domain/entities/business_ad.dart';
import 'package:etmam/features/ads/domain/entities/business_ad_draft.dart';
import 'package:etmam/features/agencies/data/models/trade_models.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/industries/data/models/saudi_factory_model.dart';

/// تحويل إعلانات الحساب التجاري من وإلى السيرفر.
/// الإعلان نفسه (`listing`) بنفس شكل الوكالة / الموزّع / المصنع بأقسامهم.
abstract final class BusinessAdModel {
  static BusinessAd fromJson(Map<String, dynamic> json) {
    final listing = json['listing'] is Map<String, dynamic> ? json['listing'] as Map<String, dynamic> : json;
    final status = BusinessAdStatus.fromApi(json['status'] as String?);
    final views = json['views'] as int? ?? 0;
    final chats = json['chats'] as int? ?? 0;
    final saves = json['saves'] as int? ?? 0;
    return switch (BusinessKind.fromApi(json['kind'] as String?)) {
      BusinessKind.agency => AgencyAd(
        agency: TradeModels.agency(listing),
        status: status,
        views: views,
        chats: chats,
        saves: saves,
      ),
      BusinessKind.distributor || BusinessKind.products => DistributorAd(
        distributor: TradeModels.distributor(listing),
        status: status,
        views: views,
        chats: chats,
        saves: saves,
      ),
      BusinessKind.factory => FactoryAd(
        factory: SaudiFactoryModel.fromJson(listing),
        status: status,
        views: views,
        chats: chats,
        saves: saves,
      ),
    };
  }

  static BusinessAd unwrap(Map<String, dynamic>? body) {
    final data = body?['data'];
    return fromJson(data is Map<String, dynamic> ? data : body ?? const {});
  }

  static BusinessAdsPage page(Map<String, dynamic> body) {
    final data = body['data'];
    final items = [
      if (data is List)
        for (final item in data)
          if (item is Map<String, dynamic>) fromJson(item),
    ];
    final counts = body['counts'];
    return (
      items: items,
      counts: {
        for (final status in BusinessAdStatus.values)
          status: counts is Map<String, dynamic> ? counts[status.apiValue] as int? ?? 0 : 0,
      },
    );
  }

  static Map<String, dynamic> toJson(BusinessAdDraft draft) => {
    'kind': draft.kind.apiValue,
    'name': draft.name.trim(),
    'company': draft.company.trim(),
    'description': draft.description.trim(),
    'country': draft.country.code,
    'city': draft.city,
    'category': draft.category?.apiValue,
    if (draft.kind == BusinessKind.agency) ...{
      'type': draft.agencyType.apiValue,
      'coverage': draft.coverage.trim(),
      'capital_from': draft.capital,
      'negotiable': draft.negotiable,
    },
    if (draft.kind == BusinessKind.distributor || draft.kind == BusinessKind.products) ...{
      'type': draft.distributionType?.apiValue,
      'coverage': draft.regions,
      'fleet': draft.fleet,
      'sales_points': draft.salesPoints,
      'founded_year': draft.foundedYear,
    },
    if (draft.kind == BusinessKind.factory) ...{
      'industry': draft.industry?.apiValue,
      'sells': draft.sells.trim(),
      'lead_time': draft.leadTime,
      'about': draft.description.trim(),
    },
  };

  static Future<FormData> toFormData(BusinessAdDraft draft) async {
    final form = FormData.fromMap(toJson(draft), ListFormat.multiCompatible);
    for (final path in draft.photos) {
      form.files.add(MapEntry('photos[]', await MultipartFile.fromFile(path)));
    }
    return form;
  }
}
